import SwiftUI

// MARK: - Measure

struct MeasureView: View {
    let level: Level
    let preview: Bool

    @StateObject private var measurer: Measurer
    @EnvironmentObject private var progress: Progress
    @Environment(\.dismiss) private var dismiss

    @State private var hintLevel = 0
    @State private var showArchive = false
    @State private var lastClosed: Double?

    init(level: Level, preview: Bool = false) {
        self.level = level
        self.preview = preview
        _measurer = StateObject(wrappedValue: Measurer(level: level))
    }

    var body: some View {
        ZStack {
            Ink.ground.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    epigraph
                    Rule()
                    display
                    statusBlock
                        .padding(.top, 18)
                    Spacer(minLength: 18)
                    controls
                }
                .padding(.horizontal, 24)
                .padding(.top, 8)
                .padding(.bottom, 24)
                .frame(maxWidth: 640, alignment: .leading)
            }
        }
        .navigationTitle(level.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Ink.ground, for: .navigationBar)
        .onAppear {
            if preview { measurer.preview() }
        }
        .onDisappear { measurer.stop() }
        .onChange(of: measurer.solved) { _, solved in
            guard solved, !preview else { return }
            let value = measurer.readings.last ?? 0
            lastClosed = value
            progress.close(level, value: value)
            showArchive = true
        }
        .fullScreenCover(isPresented: $showArchive) {
            ArchiveView(level: level, reading: lastClosed ?? measurer.readings.last ?? 0) {
                showArchive = false
                dismiss()
            }
        }
    }

    // MARK: Parts

    private var epigraph: some View {
        Text(Narrative.epigraph[level.id] ?? "")
            .font(Face.serif(16))
            .italic()
            .lineSpacing(4)
            .foregroundStyle(Ink.dim)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 18)
    }

    private var display: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Caption(text: measurer.fieldLabel)
                Spacer()
                Text(level.bug)
                    .font(Face.label(10))
                    .foregroundStyle(Ink.dim.opacity(0.7))
            }

            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text(measurer.valueText)
                    .font(Face.mono(measurer.readings.isEmpty ? 30 : 56, weight: .light))
                    .foregroundStyle(measurer.solved ? Ink.signal : .white)
                    .contentTransition(.numericText())
                    .animation(.easeOut(duration: 0.25), value: measurer.valueText)
                Text(measurer.unitText)
                    .font(Face.mono(15))
                    .foregroundStyle(Ink.dim)
            }

            Text(measurer.detail.isEmpty ? measurer.noteText : measurer.detail)
                .font(Face.label(11))
                .foregroundStyle(measurer.simulated ? Ink.accent.opacity(0.8) : Ink.dim)
                .lineSpacing(3)

            stepMarks
                .padding(.top, 8)
        }
        .padding(.vertical, 22)
    }

    private var stepMarks: some View {
        HStack(spacing: 6) {
            ForEach(0..<(level.needsBaseline ? 2 : 1), id: \.self) { index in
                Rectangle()
                    .fill(markOn(index) ? Ink.accent : Ink.rule)
                    .frame(width: 18, height: 2)
            }
            Rectangle()
                .fill(measurer.awaitingVerdict || measurer.solved ? Ink.accent : Ink.rule)
                .frame(width: 18, height: 2)
            Spacer()
            Text("\(String(format: "%.0f", level.minutes)) min")
                .font(Face.label(10))
                .foregroundStyle(Ink.dim.opacity(0.6))
        }
    }

    private func markOn(_ index: Int) -> Bool {
        if index == 0 {
            return level.needsBaseline ? measurer.zeroed : !measurer.readings.isEmpty
        }
        return !measurer.readings.isEmpty
    }

    private var statusBlock: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(measurer.status)
                .font(Face.serif(15))
                .lineSpacing(5)
                .foregroundStyle(Ink.body)
                .fixedSize(horizontal: false, vertical: true)

            if measurer.degraded {
                Text("This device has no barometer. The file has swapped its evidence: same room, same question, a magnetic reading instead of the air.")
                    .font(Face.label(10))
                    .foregroundStyle(Ink.accent.opacity(0.7))
                    .lineSpacing(3)
                    .fixedSize(horizontal: false, vertical: true)
            }

            if hintLevel > 1 {
                Text(level.hints[min(hintLevel, level.hints.count - 1)])
                    .font(Face.serif(14))
                    .lineSpacing(5)
                    .foregroundStyle(Ink.accent.opacity(0.9))
                    .fixedSize(horizontal: false, vertical: true)
            }

            if hintLevel < level.hints.count - 1 {
                Button {
                    withAnimation { hintLevel += 1 }
                } label: {
                    Text("Hint")
                        .font(Face.label(12))
                        .foregroundStyle(Ink.dim)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.plain)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var controls: some View {
        VStack(spacing: 10) {
            if measurer.awaitingVerdict && !measurer.solved {
                verdictList
            } else {
                InstrumentButton(title: measurer.actionTitle,
                                 enabled: !measurer.busy && !measurer.solved && !measurer.awaitingVerdict) {
                    Task { await measurer.act() }
                }
            }

            if !measurer.readings.isEmpty && !measurer.solved {
                QuietButton(title: "Start this file again") { measurer.reset() }
            }
        }
    }

    private var verdictList: some View {
        VStack(spacing: 8) {
            ForEach(Array(measurer.choices.enumerated()), id: \.offset) { index, choice in
                Button {
                    measurer.answer(index)
                } label: {
                    HStack(alignment: .top, spacing: 10) {
                        Text(letter(index))
                            .font(Face.mono(13, weight: .medium))
                            .foregroundStyle(Ink.accent)
                            .frame(width: 16, alignment: .leading)
                        Text(choice)
                            .font(Face.serif(15))
                            .lineSpacing(4)
                            .foregroundStyle(Ink.body)
                            .multilineTextAlignment(.leading)
                        Spacer(minLength: 0)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Ink.panel)
                    .overlay(Rectangle().stroke(Ink.rule, lineWidth: 1))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func letter(_ index: Int) -> String {
        let letters = ["A", "B", "C", "D"]
        return index < letters.count ? letters[index] : "·"
    }
}

// MARK: - Archive

struct ArchiveView: View {
    let level: Level
    let reading: Double
    let onClose: () -> Void

    var body: some View {
        ZStack {
            Ink.ground.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    header

                    Rule()

                    Text(Narrative.dossier[level.id] ?? "")
                        .font(Face.serif(16))
                        .lineSpacing(7)
                        .foregroundStyle(Ink.body)

                    Rule()

                    VStack(alignment: .leading, spacing: 8) {
                        Caption(text: level.fieldLabel)
                        HStack(alignment: .firstTextBaseline, spacing: 8) {
                            Text(formatted)
                                .font(Face.mono(30, weight: .light))
                                .foregroundStyle(Ink.accent)
                            Text(level.fieldUnit)
                                .font(Face.mono(13))
                                .foregroundStyle(Ink.dim)
                        }
                        Text(level.note)
                            .font(Face.label(10))
                            .foregroundStyle(Ink.dim)
                    }

                    Text(Narrative.mark)
                        .font(Face.mono(15))
                        .foregroundStyle(Ink.dim)
                        .padding(.top, 10)

                    InstrumentButton(title: "Back to the archive") { onClose() }
                        .padding(.top, 18)
                }
                .padding(26)
                .frame(maxWidth: 640, alignment: .leading)
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Caption(text: "File \(level.fileNumber) · closed")
            Text(level.bug)
                .font(Face.mono(22, weight: .medium))
                .foregroundStyle(.white)
            Text("\(level.place) · \(level.era)")
                .font(Face.mono(12))
                .foregroundStyle(Ink.dim)
        }
    }

    private var formatted: String {
        switch level.primitive {
        case .tilt, .spin: return String(format: "%.1f", abs(reading))
        case .field: return String(format: "%+.1f", reading)
        case .pressure: return String(format: "%.2f", reading)
        }
    }
}
