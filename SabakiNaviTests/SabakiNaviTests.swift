import XCTest
@testable import SabakiNavi

final class SabakiNaviTests: XCTestCase {

    // MARK: - 1. 多言語対応テスト
    func testLocalizedTextFallbackAndLanguages() {
        let sample = LocalizedText(ja: "アジ", en: "Aji", zhHans: "竹荚鱼", zhHant: "竹莢魚")
        XCTAssertEqual(sample.localized(for: Locale(identifier: "ja_JP")), "アジ")
        XCTAssertEqual(sample.localized(for: Locale(identifier: "en_US")), "Aji")
        XCTAssertEqual(sample.localized(for: Locale(identifier: "zh-Hans_CN")), "竹荚鱼")
        XCTAssertEqual(sample.localized(for: Locale(identifier: "zh-Hant_TW")), "竹莢魚")
        // 未対応言語（フランス語等）は英語フォールバック
        XCTAssertEqual(sample.localized(for: Locale(identifier: "fr_FR")), "Aji")
    }

    func testSpeechLocaleIdentifierMapping() {
        XCTAssertEqual(L10n.speechLocaleIdentifier(for: Locale(identifier: "ja_JP")), "ja-JP")
        XCTAssertEqual(L10n.speechLocaleIdentifier(for: Locale(identifier: "en_GB")), "en-US")
        XCTAssertEqual(L10n.speechLocaleIdentifier(for: Locale(identifier: "zh-Hans")), "zh-CN")
        XCTAssertEqual(L10n.speechLocaleIdentifier(for: Locale(identifier: "zh-Hant_TW")), "zh-TW")
    }

    // MARK: - 2. 音声コマンドパーサテスト（日本語・英語・中国語・異常系）
    func testVoiceCommandParserMultilingual() {
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "次へ"), .next)
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "戻って"), .previous)
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "一時停止"), .pause)
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "再生して"), .play)
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "もう一回"), .repeatStep)

        XCTAssertEqual(VoiceCommandParser.parse(transcript: "next step please"), .next)
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "go back"), .previous)
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "pause video"), .pause)
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "repeat"), .repeatStep)

        XCTAssertEqual(VoiceCommandParser.parse(transcript: "下一步"), .next)
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "返回"), .previous)
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "暂停"), .pause)
        XCTAssertEqual(VoiceCommandParser.parse(transcript: "重播"), .repeatStep)

        // 異常系・無関係な発話
        XCTAssertNil(VoiceCommandParser.parse(transcript: ""))
        XCTAssertNil(VoiceCommandParser.parse(transcript: "今日はいい天気ですね"))
    }

    // MARK: - 3. 魚種マスター・逆引き・旬カレンダーテスト
    func testFishCatalogIntegrityAndLookups() {
        XCTAssertGreaterThanOrEqual(FishCatalogData.allFish.count, 20)
        let uniqueIds = Set(FishCatalogData.allFish.map(\.id))
        XCTAssertEqual(uniqueIds.count, FishCatalogData.allFish.count, "魚種IDに重複があります")
        let fishingFish = FishCatalogData.allFish.filter { $0.resolvedAcquisitionSources.contains(.beginnerFishing) }
        XCTAssertGreaterThanOrEqual(fishingFish.count, 10, "釣り初心者向けの魚種が十分収録されていること")
        for fish in FishCatalogData.allFish {
            XCTAssertFalse(fish.routes.isEmpty, "\(fish.id) に手順ルートがありません")
            XCTAssertFalse(fish.recoveryRecipes.isEmpty, "\(fish.id) に救済レシピがありません")
            XCTAssertFalse(fish.seasonMonths.isEmpty, "\(fish.id) に旬の月がありません")
            XCTAssertFalse(fish.resolvedKnowledge.storageGuide.ja.isEmpty)
            XCTAssertNotNil(FishTriviaAndQuizData.kidsDescriptions[fish.id], "\(fish.id) に子ども向け説明文がありません")
            XCTAssertNotNil(FishTriviaAndQuizData.funFacts[fish.id], "\(fish.id) に固有の豆知識がありません")
            XCTAssertNotNil(FishTriviaAndQuizData.quizzes[fish.id], "\(fish.id) に固有のクイズがありません")
            for route in fish.routes {
                XCTAssertFalse(route.steps.isEmpty, "\(route.id) にステップがありません")
            }
        }
        XCTAssertEqual(KnowledgeWikiData.allArticles.count, 6)

        // アジは刺身・フライ・なめろうの3ルートを持つ
        let aji = FishCatalogData.fish(byId: "aji")
        XCTAssertNotNil(aji)
        XCTAssertEqual(aji?.routes.count, 3)

        // 逆引き（刺身）にアジが含まれる
        let sashimiRoutes = FishCatalogData.routes(for: .sashimi)
        XCTAssertTrue(sashimiRoutes.contains { $0.fish.id == "aji" })

        // 旬カレンダー（10月はサンマ・サバ・イワシ等がヒット）
        let octoberFish = FishCatalogData.seasonalFish(for: 10)
        XCTAssertTrue(octoberFish.contains { $0.id == "sanma" })

        // 工程途中の安全警告（アニサキス/トゲ/墨袋）とタイマー設定が正しく入っていること
        let sabaSaltingStep = FishCatalogData.saba.routes.first?.steps.first { $0.id == "saba-1" }
        XCTAssertNotNil(sabaSaltingStep?.safetyAlert)
        XCTAssertEqual(sabaSaltingStep?.timerSeconds, 600)

        let madaiStep1 = FishCatalogData.madai.routes.first?.steps.first
        XCTAssertNotNil(madaiStep1?.safetyAlert)
    }

    // MARK: - 4. 魚種判定スコアリングテスト
    func testFishImageAnalyzerScoring() {
        // 赤系・体高が高い特徴 → マダイが最上位候補
        let redCandidates = FishImageAnalyzer.scoreCandidates(
            catalog: FishCatalogData.allFish,
            averageRGB: [0.85, 0.45, 0.44],
            aspectRatio: 1.9,
            hintColor: .pinkRed,
            hintShape: .tallRound
        )
        XCTAssertEqual(redCandidates.first?.fish.id, "madai")

        // 白・筒状特徴 → スルメイカが最上位候補
        let squidCandidates = FishImageAnalyzer.scoreCandidates(
            catalog: FishCatalogData.allFish,
            averageRGB: [0.78, 0.72, 0.72],
            aspectRatio: 3.8,
            hintColor: .translucentWhite,
            hintShape: .squidTube
        )
        XCTAssertEqual(squidCandidates.first?.fish.id, "surumeika")
    }

    // MARK: - 5. さばき図鑑ストア永続化テスト
    @MainActor
    func testJournalStorePersistenceAndStamp() throws {
        let tempDir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: tempDir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: tempDir) }

        let store = JournalStore(directoryURL: tempDir)
        XCTAssertFalse(store.isMastered(fishId: "aji"))

        store.addRecord(
            fishId: "aji",
            dishTitle: "アジフライ",
            toolMode: .beginnerSantokuShears,
            rating: 5,
            memo: "背開き成功！",
            photo: nil
        )
        XCTAssertTrue(store.isMastered(fishId: "aji"))
        XCTAssertEqual(store.records.count, 1)

        // 別インスタンスで再読み込みしても永続化されていること
        let reloaded = JournalStore(directoryURL: tempDir)
        XCTAssertEqual(reloaded.records.count, 1)
        XCTAssertEqual(reloaded.records.first?.memo, "背開き成功！")
        XCTAssertTrue(reloaded.isMastered(fishId: "aji"))

        if let rec = reloaded.records.first {
            reloaded.deleteRecord(rec)
        }
        XCTAssertTrue(reloaded.records.isEmpty)
    }

    // MARK: - 6. Amazon アソシエイト URL ビルダーテスト
    func testAffiliateLinkBuilder() {
        let jpURL = AffiliateLinkBuilder.amazonSearchURL(
            japaneseKeyword: "キッチンバサミ 魚",
            globalKeyword: "kitchen shears fish",
            locale: Locale(identifier: "ja_JP")
        )
        XCTAssertNotNil(jpURL)
        XCTAssertEqual(jpURL?.host, "www.amazon.co.jp")
        XCTAssertTrue(jpURL?.absoluteString.contains("tag=shirokumacamp-22") == true)

        let usURL = AffiliateLinkBuilder.amazonSearchURL(
            japaneseKeyword: "キッチンバサミ 魚",
            globalKeyword: "kitchen shears fish",
            locale: Locale(identifier: "en_US")
        )
        XCTAssertNotNil(usURL)
        XCTAssertEqual(usURL?.host, "www.amazon.com")
        XCTAssertFalse(usURL?.absoluteString.contains("shirokumacamp-22") == true)
    }

    // MARK: - 7. 無料カメラ回数上限テスト
    @MainActor
    func testFreeCameraDailyQuota() {
        let suiteName = "test.sabakinavi.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defer { defaults.removePersistentDomain(forName: suiteName) }

        let manager = SubscriptionManager(defaults: defaults)
        XCTAssertEqual(manager.remainingFreeCameraScans, 3)
        XCTAssertTrue(manager.consumeCameraScanIfAllowed())
        XCTAssertTrue(manager.consumeCameraScanIfAllowed())
        XCTAssertTrue(manager.consumeCameraScanIfAllowed())
        XCTAssertEqual(manager.remainingFreeCameraScans, 0)
        // 4回目は拒否される
        XCTAssertFalse(manager.consumeCameraScanIfAllowed())
    }

    // MARK: - 8. 公式情報フィードのデコード・HTTPS検証テスト
    func testOfficialGuidanceFeedValidation() throws {
        let feed = OfficialGuidanceService.builtInOfficialFeed
        XCTAssertGreaterThanOrEqual(feed.sources.count, 4)
        for source in feed.sources {
            XCTAssertNotNil(source.validURL, "\(source.id) は有効な HTTPS 公式URLである必要があります")
        }

        let encoded = try JSONEncoder().encode(feed)
        let decoded = try OfficialGuidanceService.decodeFeed(from: encoded)
        XCTAssertEqual(decoded.sources.count, feed.sources.count)
        XCTAssertEqual(decoded.updatedAt, feed.updatedAt)
    }

    // MARK: - 9. 全料理カテゴリの逆引き網羅性＆音声マネージャ安全停止テスト
    @MainActor
    func testAllDishCategoriesHaveRoutesAndVoiceStopSafety() {
        for category in DishCategory.allCases {
            let routes = FishCatalogData.routes(for: category)
            XCTAssertFalse(routes.isEmpty, "\(category.rawValue) に対応する魚種ルートが空です")
        }

        let voice = VoiceCommandManager()
        voice.stopListening()
        XCTAssertFalse(voice.isListening)
    }

    // MARK: - 10. カメラ無料枠消費＆ボーナス付与テスト
    @MainActor
    func testCameraScanQuotaAndBonusScans() {
        let suiteName = "test.sabakinavi.quota.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defer { defaults.removePersistentDomain(forName: suiteName) }

        let manager = SubscriptionManager(defaults: defaults)
        _ = manager.consumeCameraScanIfAllowed()
        _ = manager.consumeCameraScanIfAllowed()
        _ = manager.consumeCameraScanIfAllowed()
        XCTAssertEqual(manager.remainingFreeCameraScans, 0)

        // ボーナス回数付与で +3 回追加されること
        manager.grantBonusCameraScans(3)
        XCTAssertEqual(manager.remainingFreeCameraScans, 3)
        XCTAssertTrue(manager.consumeCameraScanIfAllowed())
    }

    // MARK: - 11. ひらがな・カタカナ・別名・料理名の柔軟検索テスト
    func testFlexibleFishSearch() {
        XCTAssertTrue(FishCatalogData.search(query: "あじ").contains { $0.id == "aji" })
        XCTAssertTrue(FishCatalogData.search(query: "えび").contains { $0.id == "shrimp" })
        XCTAssertTrue(FishCatalogData.search(query: "たこ").contains { $0.id == "madako" })
        XCTAssertTrue(FishCatalogData.search(query: "たい").contains { $0.id == "madai" })
        XCTAssertTrue(FishCatalogData.search(query: "しゃけ").contains { $0.id == "salmon" })
        XCTAssertTrue(FishCatalogData.search(query: "てんぷら").contains { $0.id == "shirogisu" })
        // 入手シーンフィルタ選択中でも検索語入力時は全魚種からヒットすること
        XCTAssertTrue(FishCatalogData.search(query: "サーモン", sourceFilter: .beginnerFishing).contains { $0.id == "salmon" })
    }

    // MARK: - 12. 全魚種・全108工程の実写参考動画リンク検証テスト
    func testAjiSashimiStepReferenceVideos() {
        let allSteps = FishCatalogData.allFish.flatMap { $0.routes.flatMap { $0.steps } }
        XCTAssertEqual(allSteps.count, 173)
        XCTAssertEqual(Set(allSteps.map(\.id)).count, allSteps.count, "工程IDに重複があります")
        for route in FishCatalogData.allFish.flatMap(\.routes) {
            XCTAssertEqual(route.steps.map(\.stepNumber), Array(1...route.steps.count), "\(route.id) の stepNumber が連番になっていません")
        }

        for step in allSteps {
            let video = step.referenceVideo
            XCTAssertNotNil(video, "\(step.id) に参考動画が設定されていません")
            XCTAssertFalse(video?.channelName.isEmpty ?? true, "\(step.id) の出典チャンネル名が空です")
            XCTAssertEqual(video?.watchURL?.host, "www.youtube.com")
            XCTAssertTrue(video?.watchURL?.absoluteString.contains("t=\(video?.startSeconds ?? -1)s") == true)
        }
    }

    // MARK: - 13. 匿名改善要望リクエスト検証テスト（個人情報非送信）
    func testAnonymousFeedbackRequestExcludesSenderInfo() throws {
        let service = AnonymousFeedbackService()

        XCTAssertThrowsError(try service.buildRequest(category: .other, message: "   \n  "))

        let request = try service.buildRequest(
            category: .fishOrStepRequest,
            message: "アジ以外の小魚の工程も増やしてほしい",
            appVersion: "1.0 (1)"
        )
        XCTAssertEqual(request.httpMethod, "POST")
        XCTAssertEqual(request.value(forHTTPHeaderField: "Content-Type"), "application/json")
        XCTAssertEqual(request.value(forHTTPHeaderField: "Accept"), "application/json")

        let bodyData = try XCTUnwrap(request.httpBody)
        let jsonObject = try XCTUnwrap(try JSONSerialization.jsonObject(with: bodyData) as? [String: Any])
        XCTAssertEqual(jsonObject["message"] as? String, "アジ以外の小魚の工程も増やしてほしい")
        XCTAssertEqual(jsonObject["appVersion"] as? String, "1.0 (1)")
        XCTAssertNil(jsonObject["email"])
        XCTAssertNil(jsonObject["name"])
        XCTAssertNil(jsonObject["deviceId"])
        XCTAssertEqual(jsonObject["_honey"] as? String, "")
        XCTAssertNil(request.value(forHTTPHeaderField: "Origin"))
        XCTAssertNil(request.value(forHTTPHeaderField: "Referer"))
    }

    // MARK: - 14. 記録破損時のバックアップ退避テスト
    @MainActor
    func testJournalStoreBacksUpCorruptFile() throws {
        let tempDir = FileManager.default.temporaryDirectory.appendingPathComponent("JournalTest-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: tempDir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: tempDir) }

        let corruptURL = tempDir.appendingPathComponent("sabaki_records.json")
        try Data("{broken json".utf8).write(to: corruptURL)

        let store = JournalStore(directoryURL: tempDir)
        XCTAssertTrue(store.loadFailed)
        XCTAssertTrue(store.records.isEmpty)

        let files = try FileManager.default.contentsOfDirectory(atPath: tempDir.path)
        XCTAssertTrue(files.contains { $0.contains("corrupt-") })
    }

    // MARK: - 15. 未対応ロケールの英語フォールバックテスト
    func testLocalizedTextFallbackToEnglishForUnsupportedLocale() {
        let text = LocalizedText(ja: "アジ", en: "Horse Mackerel", zhHans: "竹荚鱼", zhHant: "竹莢魚")
        XCTAssertEqual(text.localized(for: Locale(identifier: "fr_FR")), "Horse Mackerel")
        XCTAssertEqual(text.localized(for: Locale(identifier: "ko_KR")), "Horse Mackerel")
    }

    // MARK: - 16. ディープリンク（sabakinavi://fish/<id>）解析テスト
    @MainActor
    func testDeepLinkRouterHandlesFishURL() {
        let router = DeepLinkRouter()
        router.handle(URL(string: "sabakinavi://fish/aji")!)
        XCTAssertEqual(router.pendingFish?.id, "aji")

        router.pendingFish = nil
        router.handle(URL(string: "sabakinavi://fish/nonexistent")!)
        XCTAssertNil(router.pendingFish)
    }

    // MARK: - 17. 釣り魚8種追加カタログ＆ディープリンク検証テスト
    @MainActor
    func testAnglerFishCatalogAndDeepLinks() {
        XCTAssertEqual(FishCatalogData.allFish.count, 28)

        let anglerFishIds = [
            "mebaru", "isaki", "hirame", "suzuki",
            "kurodai", "aoriika", "sayori", "ainame"
        ]
        let router = DeepLinkRouter()

        for fishId in anglerFishIds {
            router.pendingFish = nil
            router.handle(URL(string: "sabakinavi://fish/\(fishId)")!)
            let resolved = router.pendingFish
            XCTAssertNotNil(resolved, "\(fishId) がDeepLinkRouterで解決できません")
            XCTAssertFalse(resolved?.name.ja.isEmpty ?? true)
            XCTAssertFalse(resolved?.name.en.isEmpty ?? true)
            XCTAssertFalse(resolved?.name.zhHans.isEmpty ?? true)
            XCTAssertFalse(resolved?.name.zhHant.isEmpty ?? true)
            XCTAssertFalse(resolved?.routes.isEmpty ?? true)
        }
    }
}
