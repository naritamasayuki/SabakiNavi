import SwiftUI

/// キッチン特化・ハンズフリー手順ガイド画面
/// 画面常時点灯 / 音声コマンド / エアジェスチャー / 三徳・ハサミ切替 / 5秒ループ図解 / 救済レシピ導線
struct FilletingGuideView: View {
    let fish: FishSpecies
    let route: FilletingRoute

    @StateObject private var idleTimerManager = IdleTimerManager()
    @StateObject private var voiceManager = VoiceCommandManager()
    @StateObject private var airGestureManager = AirGestureManager()
    @StateObject private var narrator = SpeechNarrator()

    @AppStorage("isLeftHandedMode") private var isLeftHandedMode: Bool = false
    @AppStorage("familyChildNickname") private var childNickname: String = ""

    @State private var currentStepIndex: Int = 0
    @State private var toolMode: ToolMode = .beginnerSantokuShears
    @State private var isPlayingLoop: Bool = true
    @State private var replayToken: Int = 0
    @State private var showRecoverySheet: Bool = false
    @State private var showCertificateSheet: Bool = false
    @State private var showAddRecordSheet: Bool = false
    @State private var handsFreeFeedbackBanner: String?
    @State private var isPrepChecked: Bool = false
    @State private var remainingTimerSeconds: Int?
    @State private var stepTimer: Timer?

    private var displayChildName: String {
        let trimmed = childNickname.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? L10n.string("family.child_name.default") : trimmed
    }

    private var currentStep: FilletingStep {
        route.steps[min(max(currentStepIndex, 0), route.steps.count - 1)]
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // 0. おやこ安全やくそく＆手が汚れる前の準備チェック（ステップ1で表示、タップで完了折りたたみ）
                if currentStepIndex == 0 && !isPrepChecked {
                    Button {
                        withAnimation { isPrepChecked = true }
                    } label: {
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 8) {
                                Image(systemName: "figure.2.and.child.holdinghands")
                                    .font(.title3)
                                    .foregroundStyle(.orange)
                                Text(L10n.string("family.promise.title"))
                                    .font(.caption.bold())
                                    .foregroundStyle(.orange)
                                Spacer()
                                Image(systemName: "checkmark.circle")
                                    .foregroundStyle(Color.accentColor)
                            }
                            Text(L10n.string("family.promise.items"))
                                .font(.caption2.bold())
                                .foregroundStyle(.primary)
                                .multilineTextAlignment(.leading)
                            Text("\(L10n.string("guide.prep.title")): \(L10n.string("guide.prep.items"))")
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.leading)
                        }
                        .padding(12)
                        .background(Color.orange.opacity(0.10))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .buttonStyle(.plain)
                }

                // 1. 道具ルート切替（三徳包丁・ハサミ vs 出刃包丁）
                Picker("", selection: $toolMode) {
                    ForEach(ToolMode.allCases) { mode in
                        Label(L10n.string(mode.localizedTitleKey), systemImage: mode.iconName)
                            .tag(mode)
                    }
                }
                .pickerStyle(.segmented)

                // 2. タップ可能なステップ番号インジケーター（今どこにいるか＆あと何工程かが一目でわかる）
                VStack(spacing: 8) {
                    HStack {
                        Text(L10n.format("guide.step_progress", currentStepIndex + 1, route.steps.count))
                            .font(.subheadline.bold())
                            .foregroundStyle(Color.accentColor)
                        Spacer()
                        if let feedback = handsFreeFeedbackBanner {
                            Text(feedback)
                                .font(.caption.bold())
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(Color.green.opacity(0.18))
                                .foregroundStyle(.green)
                                .clipShape(Capsule())
                                .transition(.opacity)
                        }
                    }

                    HStack(spacing: 6) {
                        ForEach(Array(route.steps.enumerated()), id: \.offset) { idx, _ in
                            Button {
                                withAnimation(.spring(response: 0.3)) {
                                    currentStepIndex = idx
                                }
                            } label: {
                                HStack(spacing: 4) {
                                    if idx < currentStepIndex {
                                        Image(systemName: "checkmark")
                                            .font(.caption2.bold())
                                    } else {
                                        Text("\(idx + 1)")
                                            .font(.caption.bold())
                                    }
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 30)
                                .background(
                                    idx == currentStepIndex
                                        ? fish.themeColor
                                        : (idx < currentStepIndex ? Color.green.opacity(0.20) : Color(.secondarySystemBackground))
                                )
                                .foregroundStyle(
                                    idx == currentStepIndex
                                        ? .white
                                        : (idx < currentStepIndex ? .green : .secondary)
                                )
                                .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                // 3. わかりやすい手元アップ絵本図解（左右スワイプ＆左右クイック矢印でもページ送り可能）
                ZStack {
                    StepLoopPlayerView(
                        fishId: fish.id,
                        fishName: fish.name.text,
                        step: currentStep,
                        toolMode: toolMode,
                        fishColor: fish.themeColor,
                        isLeftHanded: isLeftHandedMode,
                        isPlaying: $isPlayingLoop,
                        replayToken: replayToken
                    )

                    // 図解エリアの左右クイックめくり矢印
                    HStack {
                        if currentStepIndex > 0 {
                            Button {
                                goToPreviousStep()
                            } label: {
                                Image(systemName: "chevron.left.circle.fill")
                                    .font(.title)
                                    .symbolRenderingMode(.palette)
                                    .foregroundStyle(.white, Color.black.opacity(0.45))
                            }
                        }
                        Spacer()
                        if currentStepIndex < route.steps.count - 1 {
                            Button {
                                goToNextStep()
                            } label: {
                                Image(systemName: "chevron.right.circle.fill")
                                    .font(.title)
                                    .symbolRenderingMode(.palette)
                                    .foregroundStyle(.white, Color.black.opacity(0.45))
                            }
                        }
                    }
                    .padding(.horizontal, 8)
                    .padding(.bottom, 44)
                }
                .gesture(
                    DragGesture(minimumDistance: 36)
                        .onEnded { value in
                            if value.translation.width < -40 {
                                goToNextStep()
                            } else if value.translation.width > 40 {
                                goToPreviousStep()
                            }
                        }
                )

                // 3.5. 工程ごとの危険・安全ポイント自動ハイライト（アニサキス・トゲ・墨袋等）
                if let alertText = currentStep.safetyAlert {
                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundStyle(.red)
                            .font(.title3)
                        VStack(alignment: .leading, spacing: 3) {
                            Text(L10n.string("guide.safety_alert.title"))
                                .font(.caption.bold())
                                .foregroundStyle(.red)
                            Text(alertText.text)
                                .font(.subheadline)
                                .foregroundStyle(.primary)
                        }
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.red.opacity(0.10))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.red.opacity(0.35), lineWidth: 1)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                // 3.6. 工程連動キッチンタイマー（塩締め・霜降り等）
                if let duration = currentStep.timerSeconds {
                    Button {
                        toggleStepTimer(defaultSeconds: duration)
                    } label: {
                        let displaySec = remainingTimerSeconds ?? duration
                        let timeString = String(format: "%02d:%02d", displaySec / 60, displaySec % 60)
                        HStack {
                            Image(systemName: remainingTimerSeconds == nil ? "timer" : "stop.circle.fill")
                                .font(.title3)
                            Text(
                                remainingTimerSeconds == nil
                                    ? L10n.format("guide.timer.start", timeString)
                                    : L10n.format("guide.timer.stop", timeString)
                            )
                            .font(.subheadline.bold().monospacedDigit())
                            Spacer()
                        }
                        .padding(12)
                        .background(remainingTimerSeconds == nil ? Color.teal.opacity(0.14) : Color.teal)
                        .foregroundStyle(remainingTimerSeconds == nil ? Color.teal : Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .buttonStyle(.plain)
                }

                // 4. 親子共同ミッションカード（おとなの役割 ＋ おこさまの専用ミッション）
                VStack(alignment: .leading, spacing: 10) {
                    let role = currentStep.parentChildRole
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 8) {
                            Image(systemName: role == .kidsCanTry ? "star.fill" : "figure.2.and.child.holdinghands")
                                .foregroundStyle(role == .kidsCanTry ? .green : .blue)
                            Text(role.badgeText.text)
                                .font(.caption.bold())
                                .foregroundStyle(role == .kidsCanTry ? .green : .blue)
                            Spacer()
                        }

                        // おこさま専用ミッション（声の隊長 or チャレンジ！）
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "face.smiling.inverse")
                                .foregroundStyle(.orange)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(L10n.format("family.mission.child_label", displayChildName))
                                    .font(.caption2.bold())
                                    .foregroundStyle(.orange)
                                Text(
                                    role == .kidsCanTry
                                        ? L10n.string("family.mission.child_hands")
                                        : L10n.string("family.mission.child_voice")
                                )
                                .font(.caption)
                                .foregroundStyle(.primary)
                            }
                        }
                        .padding(8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.orange.opacity(0.10))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background((role == .kidsCanTry ? Color.green : Color.blue).opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                    Text(currentStep.title.text)
                        .font(.title2.bold())

                    Text(currentStep.instruction(for: toolMode).text)
                        .font(.system(size: 18, weight: .regular))
                        .lineSpacing(7)
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .shadow(color: .black.opacity(0.04), radius: 3, y: 1)

                    // 失敗しないコツ
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: "lightbulb.fill")
                            .foregroundStyle(.yellow)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(L10n.string("guide.tip_title"))
                                .font(.caption.bold())
                                .foregroundStyle(.secondary)
                            Text(currentStep.tip.text)
                                .font(.subheadline)
                        }
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.yellow.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                // 5. ハンズフリー操作パネル
                handsFreePanel

                // 6. 身がボロボロになったときのSOS救済導線
                Button {
                    showRecoverySheet = true
                } label: {
                    HStack {
                        Image(systemName: "lifepreserver.fill")
                            .foregroundStyle(.orange)
                        Text(L10n.string("guide.recovery_sos"))
                            .font(.subheadline.bold())
                            .foregroundStyle(.orange)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundStyle(.orange)
                    }
                    .padding()
                    .background(Color.orange.opacity(0.10))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .safeAreaInset(edge: .bottom) {
            // 画面下部に常時固定される大型ページ送りバー（スクロール不要で1タップ操作）
            VStack(spacing: 0) {
                Divider()
                HStack(spacing: 12) {
                    Button {
                        goToPreviousStep()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                            Text(L10n.string("guide.prev"))
                        }
                        .font(.headline)
                        .frame(width: 108, height: 54)
                        .background(Color(.secondarySystemBackground))
                        .foregroundStyle(currentStepIndex == 0 ? .secondary : .primary)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .disabled(currentStepIndex == 0)

                    if currentStepIndex < route.steps.count - 1 {
                        let nextTitle = route.steps[currentStepIndex + 1].title.text
                        Button {
                            goToNextStep()
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 1) {
                                    Text(L10n.string("guide.next"))
                                        .font(.headline.bold())
                                    Text("\(currentStepIndex + 2). \(nextTitle)")
                                        .font(.caption2)
                                        .lineLimit(1)
                                        .opacity(0.9)
                                }
                                Spacer()
                                Image(systemName: "chevron.right.circle.fill")
                                    .font(.title2)
                            }
                            .padding(.horizontal, 16)
                            .frame(maxWidth: .infinity)
                            .frame(height: 54)
                            .background(Color.accentColor)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    } else {
                        Button {
                            showCertificateSheet = true
                        } label: {
                            Label(L10n.string("family.mission.highfive"), systemImage: "hands.clap.fill")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .frame(height: 54)
                                .background(Color.green)
                                .foregroundStyle(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(.ultraThinMaterial)
            }
        }
        .navigationTitle(route.routeTitle.text)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            // 調理中はデフォルトで画面常時点灯 ON
            idleTimerManager.setKeepAwake(true)
            setupHandsFreeCallbacks()
        }
        .onDisappear {
            idleTimerManager.reset()
            voiceManager.stopListening()
            airGestureManager.stop()
            narrator.stop()
            stopStepTimer()
        }
        .onChange(of: currentStepIndex) { _, _ in
            stopStepTimer()
            speakCurrentStepIfEnabled()
        }
        .alert(L10n.string("common.error"), isPresented: Binding(
            get: { voiceManager.errorMessage != nil },
            set: { if !$0 { voiceManager.errorMessage = nil } }
        )) {
            Button(L10n.string("common.ok"), role: .cancel) {}
        } message: {
            Text(voiceManager.errorMessage ?? "")
        }
        .sheet(isPresented: $showRecoverySheet) {
            RecoveryRecipesView(fish: fish)
        }
        .sheet(isPresented: $showCertificateSheet) {
            FamilyCertificateSheet(
                fish: fish,
                routeTitle: route.routeTitle.text,
                childName: displayChildName
            ) {
                showAddRecordSheet = true
            }
        }
        .sheet(isPresented: $showAddRecordSheet) {
            AddRecordSheet(
                initialFishId: fish.id,
                initialDishTitle: route.routeTitle.text,
                initialToolMode: toolMode
            )
        }
    }

    private var handsFreePanel: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(L10n.string("guide.handsfree.title"), systemImage: "hand.wave.fill")
                .font(.subheadline.bold())

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                handsFreeToggleButton(
                    title: L10n.string("guide.handsfree.keep_awake"),
                    icon: "sun.max.fill",
                    isOn: idleTimerManager.isKeepAwakeEnabled
                ) {
                    idleTimerManager.setKeepAwake(!idleTimerManager.isKeepAwakeEnabled)
                }

                handsFreeToggleButton(
                    title: L10n.string("guide.handsfree.voice"),
                    icon: voiceManager.isListening ? "mic.fill" : "mic.slash.fill",
                    isOn: voiceManager.isListening
                ) {
                    if voiceManager.isListening {
                        voiceManager.stopListening()
                    } else {
                        voiceManager.startListening()
                    }
                }

                handsFreeToggleButton(
                    title: L10n.string("guide.handsfree.air_gesture"),
                    icon: "hand.raised.fill",
                    isOn: airGestureManager.isEnabled
                ) {
                    if airGestureManager.isEnabled {
                        airGestureManager.stop()
                    } else {
                        airGestureManager.start()
                    }
                }

                handsFreeToggleButton(
                    title: L10n.string("guide.handsfree.narration"),
                    icon: narrator.isEnabled ? "speaker.wave.2.fill" : "speaker.slash.fill",
                    isOn: narrator.isEnabled
                ) {
                    narrator.isEnabled.toggle()
                    if narrator.isEnabled {
                        speakCurrentStepIfEnabled()
                    } else {
                        narrator.stop()
                    }
                }

                handsFreeToggleButton(
                    title: L10n.string("guide.handsfree.left_handed"),
                    icon: "arrow.left.and.right.righttriangle.left.righttriangle.right.fill",
                    isOn: isLeftHandedMode
                ) {
                    withAnimation { isLeftHandedMode.toggle() }
                    if isLeftHandedMode {
                        showFeedback(L10n.string("guide.handsfree.left_handed_badge"))
                    }
                }
            }

            if voiceManager.isListening {
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color.red)
                        .frame(width: 8, height: 8)
                    Text(L10n.string("guide.handsfree.voice_hint"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            if airGestureManager.isEnabled {
                HStack {
                    Text(L10n.string("guide.handsfree.air_hint"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Button(L10n.string("guide.handsfree.simulate_wave")) {
                        airGestureManager.simulateWave()
                    }
                    .font(.caption.bold())
                }
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private func handsFreeToggleButton(title: String, icon: String, isOn: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.subheadline)
                Text(title)
                    .font(.caption.bold())
                    .lineLimit(1)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 10)
            .background(isOn ? Color.accentColor : Color(.systemBackground))
            .foregroundStyle(isOn ? .white : .primary)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
    }

    private func setupHandsFreeCallbacks() {
        voiceManager.onCommand = { action in
            switch action {
            case .next:
                goToNextStep()
            case .previous:
                goToPreviousStep()
            case .pause:
                isPlayingLoop = false
            case .play:
                isPlayingLoop = true
            case .repeatStep:
                replayToken += 1
                speakCurrentStepIfEnabled()
            }
            showFeedback(L10n.format("guide.voice.last_command", action.displayLabel.text))
        }

        airGestureManager.onWaveNext = {
            goToNextStep()
            showFeedback(L10n.string("guide.handsfree.air_gesture"))
        }
    }

    private func goToNextStep() {
        if currentStepIndex < route.steps.count - 1 {
            withAnimation { currentStepIndex += 1 }
        }
    }

    private func goToPreviousStep() {
        if currentStepIndex > 0 {
            withAnimation { currentStepIndex -= 1 }
        }
    }

    private func speakCurrentStepIfEnabled() {
        guard narrator.isEnabled else { return }
        let text = "\(currentStep.title.text)。\(currentStep.instruction(for: toolMode).text)"
        narrator.speak(text)
    }

    private func showFeedback(_ message: String) {
        withAnimation { handsFreeFeedbackBanner = message }
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            withAnimation {
                if handsFreeFeedbackBanner == message {
                    handsFreeFeedbackBanner = nil
                }
            }
        }
    }

    private func toggleStepTimer(defaultSeconds: Int) {
        if remainingTimerSeconds != nil {
            stopStepTimer()
            return
        }
        remainingTimerSeconds = defaultSeconds
        stepTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            Task { @MainActor in
                guard let current = remainingTimerSeconds else { return }
                if current <= 1 {
                    stopStepTimer()
                    showFeedback(L10n.string("guide.timer.done"))
                    narrator.speak(L10n.string("guide.timer.done"))
                } else {
                    remainingTimerSeconds = current - 1
                }
            }
        }
    }

    private func stopStepTimer() {
        stepTimer?.invalidate()
        stepTimer = nil
        remainingTimerSeconds = nil
    }
}
