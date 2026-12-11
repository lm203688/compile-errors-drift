import Foundation

// MARK: - Narrative
//
// All of the English text in the game, in one file, so the writing can be
// reviewed without reading SwiftUI. Volume I only. The persona is the same as
// Field Notes: second person, past tense, no mechanism explained.

enum Narrative {

    static let prologue: [String] = [
        "The second instrument was not built. It was found, in the same drawer as the first, underneath it, and it had been measuring the whole time without being asked.",
        "The first instrument listened. This one does not listen to anything. It reads the room's posture: which way is down, where the metal is, how much air is above you, how far you have turned.",
        "Four numbers. None of them is a number you can look up. All of them are about this room, at this hour, with you standing in it.",
        "The rule is the same as before. You are not being asked to measure well. You are being asked to say what the measurement means.",
        "Every file in this volume is a room that broke a rule it had claimed for itself. The floor said level. The wall said north. The stair said one floor. One of those sentences was false, and one of them was false in a way that left a number behind.",
        "Take the phone out of your pocket. Let it settle. Then say where you are, and read."
    ]

    static let epigraph: [Int: String] = [
        1: "A floor is a promise about which way is down.",
        2: "The needle never lied. It was asked the wrong question.",
        3: "A storey is three metres. Nobody checks. Everybody climbs.",
        4: "A right angle is an agreement between two walls and a plan.",
        5: "Plumb is a word for a direction, and directions can be wrong in one place.",
        6: "A room is not empty just because you cannot see what is in it.",
        7: "Air is the only ruler that works behind a closed door.",
        8: "The floor knows how you walk. It does not know your name.",
        9: "Four instruments, one object, two places. Something has to give.",
        10: "The hand stopped first. The room kept moving.",
        11: "A field that repeats itself has a shape, and a shape has an author.",
        12: "Every room in this volume was measured from inside. That was the error."
    ]

    static let dossier: [Int: String] = [
        1: """
        I was sent to check a floor that a tenant said sloped. The building is from 1904 and the floors have been levelled twice, once badly and once by me.

        I zeroed the instrument on the corridor, which I had levelled myself, and then laid it on the kitchen floor.

        Two point four degrees. Not a slope you would feel in shoes. A slope you would feel in a glass of water on a table, over an hour.

        The kitchen floor was poured in 1971, after the corridor, by a firm that no longer exists. Nobody has ever measured it. It has been tilted for fifty years.

        I did not tell the tenant. I told her the corridor.
        """,

        2: """
        The hut had a compass on the wall and the compass had been wrong for eleven years, and every survey that left that hut had been corrected by hand to agree with it.

        I put the phone against the wall where the needle leaned, and the field came up thirty-eight microtesla above the room.

        That is not a seam in the bedrock. A seam would be broad. This was local, and it had edges: it fell off within a hand's width in both directions.

        There is a steel lintel over the window, forty centimetres behind the plaster, put there when the hut was re-roofed.

        The corrections had been correct. The compass had been reading the lintel. Both statements are true and only one of them was known.
        """,

        3: """
        The stairwell had been rebuilt in 1934 with a landing removed to make room for a lift that was never installed.

        I zeroed on the ground floor and climbed the way I have climbed it every day for six years, and the instrument said one and a half metres.

        A floor is three. A flight of thirteen risers at eleven centimetres is one and a half. The flight is thirteen risers. The building has been calling it a floor since before I was born.

        Thirteen risers is a stair. It is not a storey, and the door at the top opens onto the floor above the one it names.

        I have been arriving on the wrong floor for six years and correcting for it without knowing I was correcting.
        """,

        4: """
        The drawing office plan says the two walls meet at a right angle. The room is from 1923 and the plan is from 1923 and the walls were built by somebody who could not read the plan or did not care to.

        I zeroed facing the north wall and turned until I faced the east one and stopped, and held still, and the instrument said seventy-eight.

        Twelve degrees. Over four metres of wall, that is most of a metre of floor plan that does not exist.

        Draftsmen have worked in this room for a hundred years, and every drawing that crossed the corner had the error folded into it, and the error was small enough to look like the draftsman's hand.

        The corner is the only place in the building where two wrong things cancel and produce a right one.
        """,

        5: """
        The chapel corner has been described as a place where things roll uphill. I have read that in three books and none of them measured it.

        I zeroed in the nave and walked to the corner with the instrument flat against the stone.

        Six tenths of a degree. That is a slope you cannot see and cannot feel, and it is not what the books describe. The books describe something that rolls.

        I took the phone off the floor and held it still in my hand at the same spot. The reading did not change. A slope cannot do that. A slope only exists for something touching it.

        Gravity arrives from a slightly different direction in that corner, by six tenths of a degree, and the stone has been sitting in it since 1527.

        I did not write this in the margin of the book. I wrote it here.
        """,

        6: """
        The hotel room was clean. I have done this long enough to know that clean is a statement about surfaces.

        I zeroed at the door and swept the room at knee height, the way you sweep a room you do not trust, and the field rose twelve microtesla under the bed frame, in one place, the size of a fist.

        Twelve is small. A transformer would be eighty and it would fill the room. A speaker would be thirty and it would be where the speaker is.

        It was a key. A room key from another hotel, with a magnetic stripe, in a room that had been empty for a week.

        The guest before me had not lost it. He had put it there, which is a different act, and it is the reason I still have this job.
        """,

        7: """
        The lift is a freight lift with a plate that says it serves floors one to six. I zeroed in the lobby and rode to the fourth without touching the phone.

        Three metres. One floor. The plate says four, which should be nine.

        I rode again, to six. Six metres. Two floors. The plate says six, which should be fifteen.

        The shaft is eighteen metres and the car travels twelve, and the counterweight is wrong for a car that travels twelve, which is why the lift has always been slow.

        The building was designed with four floors and built with six, and the shaft was never lengthened, and nobody has ever counted.

        I went back down and told the porter the lift was fine. It is. It is just not going where it says.
        """,

        8: """
        The corridor is nineteen metres of poured concrete with no joints, and I was told it rings.

        I zeroed on the slab, laid the phone face down, stood still, and let the corridor be used.

        Four tenths of a degree, four times in ninety seconds, each spike a little under a second, each with a shape: rise, hold, fall, and a small second rise after it.

        That second rise is the other foot. A person carries their weight on one side and the slab answers twice per step, and the second answer is always smaller.

        The four passes were not four people. Two of them were the same person going and coming back, and the spikes matched to the tenth.

        The corridor has been recording every passer-by since 1979. Nobody has ever read it.
        """,

        9: """
        The calibration room holds a fixture: a steel block on a marble bench, measured by four instruments that disagree and are kept because they disagree.

        I zeroed on the fixture and then measured it from across the room. Nine tenths of a microtesla. The same object, two places, and the difference should be nothing at all.

        The fixture cannot move. The room cannot move. The marble bench was measured flat in 1969 and has not been touched.

        Three instruments agree. The magnetometer is the one that reads the same object differently depending on where the observer stands, which is not a property objects have.

        It has been on that bench for fifty-seven years, and every calibration that used it has been calibrated against a lie that is small enough to pass.
        """,

        10: """
        The darkroom has a magnetic door latch and a photographer who turns to it in the dark.

        I zeroed facing the door, turned a quarter turn slowly, and stopped dead. The phone said the turn took one point four seconds. The field said the latch opened at one point nine.

        Half a second. The hand had stopped, and the room had kept going, and the instrument recorded both without being asked which was true.

        The photographer had been turning for thirty years and had never once arrived when he thought he had.

        Nothing in that room was wrong. A hand is not a clock, and nobody had ever compared the two.
        """,

        11: """
        The laboratory's field should be flat: earth's field, seventy kilometres from anything that generates.

        I zeroed at the centre of the room and read the four corners in order.

        Twenty-seven microtesla at all four corners, and nothing at the centre. A flat field cannot do that. A flat field is the same everywhere.

        Four corners, same height, same magnitude, and the magnitude repeated to the second decimal in all four, which noise never does.

        Somebody has put four coils in this room and driven them to make a shape. The shape is a bowl. It has been here long enough that the pigeons avoid the middle.

        They were not trying to hide the field. They were trying to make a room where the field was zero, and they succeeded at the centre and failed everywhere else.
        """,

        12: """
        I have read the eleven files as one document. The floor that sloped, the wall that was steel, the stair that was half a floor, the corner that held everything down, the key under the bed, the shaft eighteen metres deep, the corridor that remembers feet, the magnetometer that lies, the hand that stopped late, the bowl of field in the laboratory.

        Every one of them is a room where the readings were right and the room was wrong.

        I zeroed on the bench and laid the phone down one last time.

        Zero. Flat. No slope, no drift, no field above the room, no weight of air.

        There is no gravity in this archive. There never was. The bench is a bench in a room that has been measured from the inside eleven times, and every one of those measurements was taken by something falling towards a floor that is not there.

        The error was not in the rooms. It was in the assumption that I was standing in one.
        """
    ]

    /// The mark the instrument leaves at the bottom of every file. It is never
    /// explained and never tappable.
    static let mark = "——0—"
}
