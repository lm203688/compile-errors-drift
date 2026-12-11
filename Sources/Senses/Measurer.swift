import Foundation
import SwiftUI

// MARK: - Measurer
//
// One instance per file attempt. It owns the two-step sequence every level
// shares — zero somewhere trusted, then read somewhere suspect — and then hands
// the number to the player and asks for a conclusion. Judging never looks at the
// number. That is the whole difference between this volume and the last one.
//
// If the device has no barometer (most iPads on Wi-Fi), files 03 and 07 swap
// their evidence for a magnetic reading of the same room, and say so.

@MainActor
final class Measurer: ObservableObject {

    @Published private(set) var readings: [Double] = []
    @Published private(set) var status: String = ""
    @Published private(set) var detail: String = ""
    @Published private(set) var busy: Bool = false
    @Published private(set) var solved: Bool = false
    @Published private(set) var stage: Int = 0
    @Published private(set) var awaitingVerdict: Bool = false
    @Published private(set) var simulated: Bool = false
    @Published private(set) var zeroed: Bool = false

    let level: Level
    private let sense = Sense.shared
    private let fallback: Fallback?

    init(level: Level) {
        self.level = level
        if !Sense.shared.hasAltitude, let alt = level.fallback {
            self.fallback = alt
        } else {
            self.fallback = nil
        }
        self.status = level.needsBaseline
            ? "Find somewhere you trust in this room. \(primitive.zeroStep)."
            : "\(primitive.readStep)."
    }

    // MARK: Effective evidence

    /// The primitive actually being read. Differs from the file's primitive only
    /// when the device has no barometer and the file carries a magnetic variant.
    var primitive: Primitive { fallback?.primitive ?? level.primitive }

    var degraded: Bool { fallback != nil }

    var choices: [String] { fallback?.choices ?? level.choices }

    var fieldLabel: String { fallback?.fieldLabel ?? level.fieldLabel }

    var unitText: String { fallback?.fieldUnit ?? level.fieldUnit }

    var noteText: String { fallback?.note ?? level.note }

    private var correctAnswer: Int { fallback?.answer ?? level.answer }

    private var expectedValue: Double { fallback?.expected ?? level.expected }

    // MARK: Labels

    var actionTitle: String {
        if solved { return "Filed" }
        if awaitingVerdict { return "Pick a conclusion" }
        if stage == 0 && level.needsBaseline { return primitive.zeroStep }
        return primitive.readStep
    }

    var valueText: String {
        guard let last = readings.last else { return "—" }
        switch primitive {
        case .tilt, .spin: return String(format: "%.1f", abs(last))
        case .field: return String(format: "%+.1f", last)
        case .pressure: return String(format: "%.2f", last)
        }
    }

    // MARK: Act

    func act() async {
        guard !busy, !solved, !awaitingVerdict else { return }
        busy = true
        defer { busy = false }

        if stage == 0 && level.needsBaseline {
            await zero()
            return
        }
        await measure()
    }

    private func zero() async {
        let ok = await sense.zero(primitive)
        if ok {
            zeroed = true
            stage = 1
            status = "Zeroed. \(primitive.readStep), and hold still."
        } else {
            // No sensors on this machine. The trace stands in for the room, and
            // the instrument says so rather than pretending.
            simulated = true
            zeroed = true
            stage = 1
            status = "No \(primitive.title.lowercased()) on this device. Running the archived trace instead of the room."
        }
    }

    private func measure() async {
        var value: Double?
        if sense.liveCapable && !simulated {
            value = await sense.read(primitive, seconds: primitive.window)
        }

        if value == nil {
            simulated = true
            value = replayValue()
        }

        guard let reading = value else { return }

        readings = [reading]
        stage = 1
        awaitingVerdict = true
        detail = simulated
            ? "archived trace · not this room"
            : String(format: "live · %@", primitive.title.lowercased())
        status = "There is the number. It is evidence, not an answer. What does it mean?"
    }

    /// The archived trace: what the room in the file is supposed to read, so the
    /// simulator and the screenshots have something to show. Never presented as
    /// a live measurement.
    private func replayValue() -> Double {
        let base = expectedValue
        if base == 0 { return 0 }
        return base * 1.03
    }

    // MARK: Verdict

    func answer(_ index: Int) {
        guard awaitingVerdict, !solved else { return }
        if Judge.satisfied(answer: correctAnswer, chosen: index) {
            solved = true
            awaitingVerdict = false
            status = "File closed."
        } else {
            status = "That is not what the number says. Read the reading again and choose."
        }
    }

    // MARK: Preview

    /// Screenshot state for CI: the sequence already run to the point where the
    /// number is on the glass and the player is being asked what it means.
    func preview() {
        zeroed = level.needsBaseline
        simulated = true
        stage = 1
        readings = [expectedValue == 0 ? 0.0 : expectedValue * 1.03]
        awaitingVerdict = true
        detail = "archived trace · not this room"
        status = "There is the number. It is evidence, not an answer. What does it mean?"
    }

    // MARK: Reset

    func reset() {
        readings = []
        solved = false
        awaitingVerdict = false
        busy = false
        simulated = false
        zeroed = false
        stage = 0
        detail = ""
        status = level.needsBaseline
            ? "Find somewhere you trust in this room. \(primitive.zeroStep)."
            : "\(primitive.readStep)."
    }

    func stop() {
        sense.stop()
    }
}
