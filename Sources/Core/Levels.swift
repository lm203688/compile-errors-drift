import Foundation

// MARK: - The twelve files of Volume I

enum Levels {

    static let all: [Level] = [
        Level(
            id: 1,
            name: "The Level",
            primitive: .tilt,
            bug: "BUG#0301",
            place: "A flat in Trieste",
            era: "March, 1978",
            minutes: 2.0,
            fieldLabel: "Floor against the reference",
            fieldUnit: "°",
            note: "Zero on the floor you trust, then lay the phone on the floor you do not.",
            needsBaseline: true,
            choices: [
                "The surface is level. The error is in the reference.",
                "The floor is tilted by about two degrees, and it should not be.",
                "The phone slipped while it was settling."
            ],
            answer: 1,
            expected: 2.4,
            hints: [
                "Two floors, one building. Only one of them is wrong.",
                "Zero on the floor you walk on every day. Then move the phone, not your hand.",
                "If the number climbs slowly and then holds, it is the room. If it falls back to zero, it was your wrist."
            ]
        ),
        Level(
            id: 2,
            name: "North",
            primitive: .field,
            bug: "BUG#0307",
            place: "A surveyor's hut, Oslo",
            era: "November, 1919",
            minutes: 3.0,
            fieldLabel: "Field against the reference",
            fieldUnit: "µT",
            note: "Zero in open air, then bring the phone to the wall that the needle likes.",
            needsBaseline: true,
            choices: [
                "The compass is broken.",
                "There is steel in the wall, and the needle has been reading it.",
                "The building sits on an iron seam."
            ],
            answer: 1,
            expected: 38.0,
            hints: [
                "A compass does not point north. It points at the strongest thing nearby.",
                "Zero in the middle of the room first. Then walk the wall, slowly, at the same height.",
                "The number should rise in one place and fall away in both directions. A seam would not be that local."
            ]
        ),
        Level(
            id: 3,
            name: "One Floor",
            primitive: .pressure,
            bug: "BUG#0312",
            place: "A stairwell, Prague",
            era: "February, 1934",
            minutes: 3.0,
            fieldLabel: "Height gained",
            fieldUnit: "m",
            note: "Zero at the bottom, then climb the flight you have climbed a thousand times.",
            needsBaseline: true,
            choices: [
                "One floor is about three metres. The instrument agrees.",
                "The flight is only about half a floor. There is a landing missing.",
                "The air pressure changed because the weather changed."
            ],
            answer: 1,
            expected: 1.5,
            hints: [
                "Air gets lighter as you go up. It is the only ruler in the phone that works indoors.",
                "Zero before you take the first step. Then climb normally, without stopping to read.",
                "Weather moves the number by centimetres an hour. It cannot move it by a metre in twenty seconds."
            ],

            fallback: Fallback(
                primitive: .field,
                fieldLabel: "Field against the stair",
                fieldUnit: "µT",
                note: "No barometer on this device. Zero at the bottom step and read the landing instead.",
                choices: [
                    "The field is the same at both ends of the flight, so the flight is one floor.",
                    "The field breaks halfway up, which a stair cannot do unless there is steel in it.",
                    "The instrument is reading the lift motor through the wall."
                ],
                answer: 1,
                expected: 21.0
            )
        ),
        Level(
            id: 4,
            name: "Quarter Turn",
            primitive: .spin,
            bug: "BUG#0318",
            place: "A drawing office, Weimar",
            era: "April, 1923",
            minutes: 2.5,
            fieldLabel: "Angle turned",
            fieldUnit: "°",
            note: "Face one wall, zero, then turn until you face the next one and stop dead.",
            needsBaseline: true,
            choices: [
                "A quarter turn is ninety degrees. The instrument agrees.",
                "The turn came out short, so one of the walls is not where the plan says.",
                "The instrument drifted while you were turning."
            ],
            answer: 1,
            expected: 78.0,
            hints: [
                "The phone counts rotation by adding up speed. It does not know where the walls are.",
                "Zero facing the first wall. Turn at a normal pace. Stop and hold still for two seconds.",
                "Drift is small and steady. A twelve degree gap in one turn is not drift, it is geometry."
            ]
        ),
        Level(
            id: 5,
            name: "Plumb",
            primitive: .tilt,
            bug: "BUG#0325",
            place: "A chapel, Orvieto",
            era: "June, 1527",
            minutes: 4.0,
            fieldLabel: "Gravity against the reference",
            fieldUnit: "°",
            note: "Zero in the nave, then stand in the corner where the floor feels wrong.",
            needsBaseline: true,
            choices: [
                "The floor in the corner is uneven.",
                "Gravity itself reads differently here, which no floor can explain.",
                "The phone's gyroscope needs recalibration."
            ],
            answer: 1,
            expected: 0.6,
            hints: [
                "This is the same instrument as File 01. It is pointed at the same thing.",
                "Zero in the middle of the room. Then walk to the corner without lifting the phone off the floor.",
                "A slope tilts the phone. It does not change the direction gravity arrives from."
            ]
        ),
        Level(
            id: 6,
            name: "Interference",
            primitive: .field,
            bug: "BUG#0331",
            place: "A hotel room, Lisbon",
            era: "October, 1968",
            minutes: 3.5,
            fieldLabel: "Field against the room",
            fieldUnit: "µT",
            note: "Zero at the door, then sweep the room at knee height.",
            needsBaseline: true,
            choices: [
                "The room is close to a transformer."
                ,
                "Something small and magnetic is hidden in this room.",
                "The instrument is picking up the speakers in the wall."
            ],
            answer: 1,
            expected: 12.0,
            hints: [
                "A transformer fills a room evenly. A hidden object does not.",
                "Zero at the doorway. Then sweep, and watch for one place that is louder than its neighbours.",
                "Furniture is what you sweep under, not what you sweep at. Knees, not eyes."
            ]
        ),
        Level(
            id: 7,
            name: "Weather Inside",
            primitive: .pressure,
            bug: "BUG#0337",
            place: "A lift shaft, Rotterdam",
            era: "January, 1953",
            minutes: 4.0,
            fieldLabel: "Height against the shaft",
            fieldUnit: "m",
            note: "Zero at the lobby, then go up to the floor you were told is the fourth.",
            needsBaseline: true,
            choices: [
                "The lift stopped one floor short.",
                "The pressure reading belongs to a different building.",
                "The air in the shaft is warmer than the air outside."
            ],
            answer: 0,
            expected: 3.0,
            hints: [
                "Three metres is a floor. Six metres is two. The instrument only counts metres.",
                "Zero in the lobby, before the doors close. Then ride without touching the phone.",
                "Warm air changes the reading by a hand's width. It cannot add a whole storey."
            ],

            fallback: Fallback(
                primitive: .field,
                fieldLabel: "Field against the shaft",
                fieldUnit: "µT",
                note: "No barometer on this device. Zero in the lobby and read the shaft wall at the top.",
                choices: [
                    "The shaft wall reads the same top and bottom, so the car stopped where it said.",
                    "The shaft wall reads differently at the top, and the difference is one storey's worth of steel.",
                    "The readings are noise from the lift machinery."
                ],
                answer: 0,
                expected: 14.0
            )
        ),
        Level(
            id: 8,
            name: "Gait",
            primitive: .tilt,
            bug: "BUG#0344",
            place: "A corridor, Sverdlovsk",
            era: "May, 1979",
            minutes: 4.0,
            fieldLabel: "Floor movement",
            fieldUnit: "°",
            note: "Zero on the floorboards, then leave the phone down and let the corridor walk past it.",
            needsBaseline: true,
            choices: [
                "Somebody walked past, and they were heavy on one side.",
                "The building is settling.",
                "The instrument picked up the lift two floors down."
            ],
            answer: 0,
            expected: 0.4,
            hints: [
                "A floor is a membrane. It answers every step, and it answers unevenly.",
                "Lay the phone flat and do not touch it. Stand still yourself, or you are the measurement.",
                "Settling is slow and one-way. A footfall is a spike with a shape, and it repeats."
            ]
        ),
        Level(
            id: 9,
            name: "Three Lies",
            primitive: .field,
            bug: "BUG#0352",
            place: "A calibration room, Huntsville",
            era: "July, 1969",
            minutes: 5.0,
            fieldLabel: "Field against the fixture",
            fieldUnit: "µT",
            note: "Zero on the fixture, then read the same fixture from the other side of the room.",
            needsBaseline: true,
            choices: [
                "The fixture is not the same fixture.",
                "One of the four sensors is lying, and it is the magnetometer.",
                "All four agree, and the room agrees with them."
            ],
            answer: 1,
            expected: 0.9,
            hints: [
                "Same object, two places, one instrument. The object cannot move.",
                "Zero on the fixture itself. Then measure it from across the room, and subtract.",
                "A magnetometer that reads the same object differently in two places is not measuring the object."
            ]
        ),
        Level(
            id: 10,
            name: "Skew",
            primitive: .spin,
            bug: "BUG#0360",
            place: "A darkroom, Budapest",
            era: "December, 1956",
            minutes: 4.5,
            fieldLabel: "Turn against the reading",
            fieldUnit: "°",
            note: "Zero facing the door, turn a quarter, and compare the two clocks.",
            needsBaseline: true,
            choices: [
                "The turn and the field change happen at the same moment.",
                "The field changed half a second before the phone finished turning.",
                "The field changed because you were moving."
            ],
            answer: 1,
            expected: 42.0,
            hints: [
                "Two instruments, one event. Only their timing is being checked.",
                "Turn slowly and stop dead. The last few degrees are where hands lie.",
                "The phone knows when it stopped. It does not know when the room did."
            ]
        ),
        Level(
            id: 11,
            name: "Field Map",
            primitive: .field,
            bug: "BUG#0368",
            place: "A laboratory, Bell Labs",
            era: "May, 1964",
            minutes: 5.0,
            fieldLabel: "Field across the room",
            fieldUnit: "µT",
            note: "Zero at the centre, then read the four corners in order.",
            needsBaseline: true,
            choices: [
                "The field is the earth's field, disturbed by the room's own fittings.",
                "The field has been reshaped: it is stronger at the corners than the centre.",
                "The readings are noise and mean nothing."
            ],
            answer: 1,
            expected: 27.0,
            hints: [
                "A room's field should be flat. Walk the perimeter and see whether it is.",
                "Zero at the centre point. Then the four corners, same height, same order.",
                "Noise does not repeat in four places. Shape does."
            ]
        ),
        Level(
            id: 12,
            name: "Reset",
            primitive: .tilt,
            bug: "BUG#0377",
            place: "The archive",
            era: "1994",
            minutes: 6.0,
            fieldLabel: "Gravity, final reading",
            fieldUnit: "°",
            note: "Zero on the bench, then lay the phone down one last time.",
            needsBaseline: true,
            choices: [
                "Gravity is where it has always been. The archive is a room like any other.",
                "There is no gravity here, and there never was. The last twelve files were measured in a place that has none.",
                "The instrument has failed and every number should be discarded."
            ],
            answer: 1,
            expected: 0.0,
            hints: [
                "Go back and read the twelve files as one document.",
                "Every one of them was a room that broke a rule it had claimed for itself.",
                "Zero, then lay it down. Whatever the instrument says, write it in the margin."
            ]
        )
    ]

    static func level(_ id: Int) -> Level? {
        all.first { $0.id == id }
    }
}
