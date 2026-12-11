import Foundation

// MARK: - Primitives

/// The four measurement primitives Volume I is built on. Field Notes measured a
/// room with sound. This instrument measures it with the way the phone sits in
/// the world: the direction of gravity, the shape of the magnetic field, the
/// weight of the air, and how far it has turned.
enum Primitive: String, CaseIterable {
    case tilt
    case field
    case pressure
    case spin

    var title: String {
        switch self {
        case .tilt: return "Gravity"
        case .field: return "Magnetic field"
        case .pressure: return "Air pressure"
        case .spin: return "Rotation"
        }
    }

    var unit: String {
        switch self {
        case .tilt: return "°"
        case .field: return "µT"
        case .pressure: return "m"
        case .spin: return "°"
        }
    }

    /// What the zero step is called, in the instrument's own voice.
    var zeroStep: String {
        switch self {
        case .tilt: return "Zero on the floor"
        case .field: return "Zero where you stand"
        case .pressure: return "Zero at this floor"
        case .spin: return "Face the wall"
        }
    }

    /// What the measuring step is called.
    var readStep: String {
        switch self {
        case .tilt: return "Lay it on the surface"
        case .field: return "Walk the wall"
        case .pressure: return "Take the stairs"
        case .spin: return "Turn, then stop"
        }
    }

    /// Seconds the instrument needs to settle before it will answer.
    var window: Double {
        switch self {
        case .tilt: return 0.9
        case .field: return 1.6
        case .pressure: return 4.0
        case .spin: return 2.4
        }
    }
}

// MARK: - Level

/// One file. The numbers are evidence; the file is closed by a conclusion, not
/// by a number, which is why every level carries a short list of verdicts and
/// exactly one of them is true.
struct Level: Identifiable, Equatable {
    let id: Int
    let name: String
    let primitive: Primitive
    let bug: String
    let place: String
    let era: String
    let minutes: Double

    let fieldLabel: String
    let fieldUnit: String
    let note: String

    /// Whether the level starts by zeroing the instrument in a place the player
    /// is told to trust. Relative readings are the only kind this instrument
    /// can honestly produce.
    let needsBaseline: Bool

    /// Offered conclusions. `answer` is the index of the true one.
    let choices: [String]
    let answer: Int

    /// The value a correct measurement would land near, used by the replay
    /// source so the simulator has something to show.
    let expected: Double

    let hints: [String]

    /// A second version of the same file for devices without a barometer. Same
    /// narrative position, same conclusion, different evidence: the wall's field
    /// instead of the air's weight.
    var fallback: Fallback? = nil

    var fileNumber: String { String(format: "%02d", id) }
}

/// Evidence swap for devices that cannot measure air pressure. Most iPads on
/// Wi-Fi have no barometer, and the file has to still be closable.
struct Fallback: Equatable {
    let primitive: Primitive
    let fieldLabel: String
    let fieldUnit: String
    let note: String
    let choices: [String]
    let answer: Int
    let expected: Double
}

// MARK: - Judging

enum Judge {
    /// A verdict is right or it is wrong. Nothing in between, and nothing to
    /// round: the number was never the question.
    static func satisfied(answer: Int, chosen: Int) -> Bool {
        answer == chosen
    }

    /// How far the reading sits from the value the file expects, 0...1, used
    /// only to colour the display. It never decides whether the file closes.
    static func proximity(_ level: Level, reading: Double) -> Double {
        guard level.expected != 0 else { return 0 }
        let span = abs(level.expected) * 0.6
        guard span > 0 else { return 0 }
        return max(0, 1 - abs(reading - level.expected) / span)
    }
}
