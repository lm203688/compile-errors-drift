import Foundation
import CoreMotion

// MARK: - Sense
//
// The only place in the app that touches CoreMotion. Everything above it works
// in numbers and degrees, so the judging code does not care whether the reading
// came from a phone on a stair or from the replay trace the simulator uses.
//
// Every primitive is measured as a difference against a zero taken in a place
// the player has been told to trust. This instrument cannot honestly report an
// absolute tilt or an absolute altitude, and the fiction does not pretend it can.

@MainActor
final class Sense {

    static let shared = Sense()

    private let motion = CMMotionManager()
    private let altimeter = CMAltimeter()
    private let altimeterQueue = OperationQueue()

    private var referenceGravity: (x: Double, y: Double, z: Double)?
    private var referenceField: Double?
    private var referenceAltitude: Double?
    private var latestAltitude: Double?
    private var altimeterRunning = false

    private init() {
        altimeterQueue.qualityOfService = .userInitiated
    }

    // MARK: Capability

    var hasMotion: Bool { motion.isDeviceMotionAvailable }
    var hasGyro: Bool { motion.isGyroAvailable }
    var hasAltitude: Bool { CMAltimeter.isRelativeAltitudeAvailable() }

    /// True when the phone can actually measure something. The simulator cannot,
    /// and neither can a device with the sensors switched off, so the instrument
    /// says so instead of inventing a number.
    var liveCapable: Bool { hasMotion || hasAltitude }

    // MARK: Zero

    /// Takes the reference the level will be judged against. Returns nil when
    /// the primitive cannot be zeroed on this device.
    func zero(_ primitive: Primitive) async -> Bool {
        switch primitive {
        case .tilt:
            guard let g = await gravityVector(seconds: 0.8) else { return false }
            referenceGravity = g
            return true

        case .field:
            guard let m = await fieldMagnitude(seconds: 1.0) else { return false }
            referenceField = m
            return true

        case .pressure:
            guard hasAltitude else { return false }
            startAltimeter()
            try? await Task.sleep(nanoseconds: 1_200_000_000)
            guard let a = latestAltitude else { return false }
            referenceAltitude = a
            return true

        case .spin:
            referenceGravity = nil
            return hasGyro
        }
    }

    // MARK: Read

    /// A relative reading, in the primitive's own unit. Nil when the phone
    /// cannot produce one.
    func read(_ primitive: Primitive, seconds: Double) async -> Double? {
        switch primitive {
        case .tilt:
            guard let g = await gravityVector(seconds: seconds) else { return nil }
            guard let ref = referenceGravity else { return 0 }
            return angle(from: ref, to: g)

        case .field:
            guard let m = await fieldMagnitude(seconds: seconds) else { return nil }
            guard let ref = referenceField else { return 0 }
            return m - ref

        case .pressure:
            guard hasAltitude else { return nil }
            startAltimeter()
            try? await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
            guard let ref = referenceAltitude, let now = latestAltitude else { return nil }
            return now - ref

        case .spin:
            return await spinDegrees(seconds: seconds)
        }
    }

    func stop() {
        motion.stopDeviceMotionUpdates()
        motion.stopGyroUpdates()
        if altimeterRunning {
            altimeter.stopRelativeAltitudeUpdates()
            altimeterRunning = false
        }
    }

    // MARK: Raw

    private func gravityVector(seconds: Double) async -> (x: Double, y: Double, z: Double)? {
        guard motion.isDeviceMotionAvailable else { return nil }
        motion.deviceMotionUpdateInterval = 0.02
        motion.startDeviceMotionUpdates()
        defer { motion.stopDeviceMotionUpdates() }
        try? await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
        guard let g = motion.deviceMotion?.gravity else { return nil }
        return (g.x, g.y, g.z)
    }

    private func fieldMagnitude(seconds: Double) async -> Double? {
        guard motion.isDeviceMotionAvailable else { return nil }
        motion.deviceMotionUpdateInterval = 0.02
        motion.startDeviceMotionUpdates()
        defer { motion.stopDeviceMotionUpdates() }
        var samples: [Double] = []
        let end = Date().addingTimeInterval(seconds)
        while Date() < end {
            if let f = motion.deviceMotion?.magneticField.field {
                let magnitude = sqrt(f.x * f.x + f.y * f.y + f.z * f.z)
                // A device without a calibrated magnetometer reports zeros.
                if magnitude > 1 { samples.append(magnitude) }
            }
            try? await Task.sleep(nanoseconds: 40_000_000)
        }
        guard !samples.isEmpty else { return nil }
        return samples.reduce(0, +) / Double(samples.count)
    }

    private func spinDegrees(seconds: Double) async -> Double? {
        guard motion.isGyroAvailable else { return nil }
        motion.gyroUpdateInterval = 0.02
        motion.startGyroUpdates()
        defer { motion.stopGyroUpdates() }
        var turned = 0.0
        var last = Date()
        let end = Date().addingTimeInterval(seconds)
        while Date() < end {
            try? await Task.sleep(nanoseconds: 20_000_000)
            let now = Date()
            let dt = now.timeIntervalSince(last)
            last = now
            if let g = motion.gyroData {
                turned += g.rotationRate.z * dt
            }
        }
        return turned * 180.0 / Double.pi
    }

    private func startAltimeter() {
        guard CMAltimeter.isRelativeAltitudeAvailable(), !altimeterRunning else { return }
        altimeterRunning = true
        altimeter.startRelativeAltitudeUpdates(to: altimeterQueue) { [weak self] data, _ in
            guard let data else { return }
            let value = data.relativeAltitude.doubleValue
            Task { @MainActor in
                self?.latestAltitude = value
            }
        }
    }

    private func angle(from a: (x: Double, y: Double, z: Double),
                       to b: (x: Double, y: Double, z: Double)) -> Double {
        let dot = a.x * b.x + a.y * b.y + a.z * b.z
        let na = sqrt(a.x * a.x + a.y * a.y + a.z * a.z)
        let nb = sqrt(b.x * b.x + b.y * b.y + b.z * b.z)
        guard na > 0, nb > 0 else { return 0 }
        let cosine = min(1, max(-1, dot / (na * nb)))
        return acos(cosine) * 180.0 / Double.pi
    }
}
