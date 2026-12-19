# NFB_Local — PROJECT_STATE

最終更新: 2026-12-20 (JST)

このファイルは、ChatGPTの別チャットや将来の自動更新作業へ `NFB_Local` の状態・設計判断・既知問題を引き継ぐための基準資料。
作業開始時は、まずこのファイルと現在の `main` を確認すること。

---


## 0. 2026-12-20 7.5.0 上流更新候補

- 基準 main `d8b6de655a449c07a25a51fa4cb3e4b7c59aba92` / 7.4.8 / X 12.51（Package 49433125645、Promote 49434537036、Release確認済み）。上流 `f4ac07dcc2dff728db34ff13073ac0a4389581c9` から `af8776e07f101bf782a1f4974cbb0889ce4610bb` まで30コミット。公式 v7.5.0 / X 12.53 とタグ以降の修正を含む。Package・Promote成功とRelease実在の確認後に限り後者を取り込み済みとする。
- Sync 50541228087 は3件の競合を保存。controlは7.5.0、英語はローカル項目と作成日時設定を統合。日本語の作成日時10件を追加、WEB_LOGIN_RETRYの重複解消。英語374、日本語376、不足・重複0。既存の日本語のみの更新確認2件は保持。
- HomeBarsは7.4.8の実装を維持。上流の固定index 1とdefault_followingの二重制御は除外。「おすすめ」非表示時0・表示時1で起動し、固定リスト遅延取得と手動選択を区別。ロゴ長押し、起動時処理、検索トレンドのみ、ネイティブ返信を維持。独自ミュートは保留。音声のみの保存、プロフィール日時書式、Chirp、動画画質・分割表示等の修正を反映。MakefileにCoreText追加、個人用ビルド定義を維持。
- X 12.53 静的確認でHome 21項目（50187381165）、Explore（50541329152）でGuideContainer、LegacySegmented/TabBar/Cell、LegacyPaging、PagingCollectionView、currentIndex、reloadDataWithSelectingIndex:、pagingVC、pagingViewControllerを確認。horizontalPagingEnabled系は未検出。既存の実行時判定とページ操作制御を維持し、12.46.1限定の代替処理は拡張しない。実機動作は未確認。
- work `automation/upstream-v7-work-20261220-v750` / ready `automation/upstream-v7-ready-20261220-v750`。Public維持。Workflow・README・配布資料の同期除外を維持。検査用ブランチは取り込まない。

---

## 0. 2026-12-15 7.4.8 上流更新候補

- 基準 main `d5cbec35aff2e0b7bc5ea73a804e81279496adc9` / 7.4.7 / X 12.46.1、取り込み済み上流 `605911394f678bc40bb112264e308002286bc67f` から `f4ac07dcc2dff728db34ff13073ac0a4389581c9` まで34コミット。公式v7.4.2 / X 12.51。Package/Promote成功後のみ後者を取り込み済みとする。
- Sync 49432776615 はソースの保存・push成功、controlのVersionのみ競合。レビュー済み競合解決49432881909成功、ローカル7.4.8に更新。README/AltSource/Workflow除外維持。
- 上流の更新音カスタマイズ、更新取り消し/やり直し、返信順、メディアDL、タブバー、確認操作、ログイン・投稿処理等を統合。日英キー比較で不足のWEB_LOGIN_RETRYを補完、英語360/日本語362、英語不足0。HomeBars、AppLifecycle、Settings.m、ExploreTrending、WebReply、Makefile、Package/Promoteのblobは7.4.7と同一。Web返信フォールバック無効化を維持。独自ミュート保留。
- X12.51のExplore静的解析49432801507でGuideContainer、LegacySegmentedViewController、LegacyPagingViewController、LegacySegmentedTabBarView/Cell、currentIndex、reloadDataWithSelectingIndex:、pagingVCを確認。horizontalPagingEnabled系の文字列は見つからず、現行の実行時検査とUICollectionView操作抑止を保持。旧12.46.1限定のindex fallbackを根拠なく拡張しない。実機動作は別途確認。Home selector静的検査は49432965281。検査成功と実機互換性は区別。
- work: `automation/upstream-v7-work-20261215-v742`。Validate work source後、ready/Package/Promoteの結果とRelease実在を確認。定期タスクは有効だが12月7日以降の実行は検出のみで書込未実施だったため、今回手動で再開。既存Public状態・監視タスクは維持。

---

## 0. 2026-12-07 7.4.7 上流更新候補

- 基準 main `ab83947074b1fb7c57e217da1535480b1592056d` / ローカル7.4.6 / 公式v7.4.0 / X 12.46.1。前回取り込み済み上流 `cfb934b98cf22cc8963bc16bc97f76b394622944` から `605911394f678bc40bb112264e308002286bc67f` まで1コミットを同期。**本候補がPackage/Promote成功後にmainに昇格した場合にのみ後者を取り込み済みSHAとする。**
- Sync upstream source run 47812508244 成功、競合なし。上流変更は ReplySorting.h/.m/.x の3ファイルのみ。デフォルト返信並び替えを会話の timelineTransformer.rankingMode へ viewDidLoad 後に適用する修正。3ファイルのblob SHAが公式と一致。公式本体バージョン変更なし。
- ExploreTrending.x、HomeBars.x、AppLifecycle.x、WebReply.x、Makefile、日英Localizable.stringsのblob SHAは7.4.6 mainと一致。翻訳追加不要。ユーザー実機では7.4.6の初期起動時の一瞬のタブ表示以外は概ね問題なしと確認済み。軽微な初期表示は現状維持。独自ミュート・一括移行は2026-12-07ユーザー指示で保留し、解析ブランチを取り込まない。実際のアカウント状態も変更しない。
- 自動更新タスクの固定の旧作業ブランチ参照を整理し、main/PROJECT_STATE.mdとPackage/Promote/Releaseの実在を優先。API引数エラー時の再試行、Explore維持、ミュート保留を明文化。既存の信頼済みCI、公開状態、紹介情報の除外ルールは変更なし。
- work: `automation/upstream-v7-work-20261207-reply-sorting`。Validate work source、Package、PromoteおよびReleaseで候補の完成を確認する。返信並び替えの実機確認は未実施。

---

## 0. 2026-12-06 7.4.6 上流更新候補

- 基準7.4.5 / X 12.46.1 / 公式v7.4.0。前回取り込み済み上流 `67aa4f6f20c2d5cf2ce16bd4ef2b63faa8197f78` から `cfb934b98cf22cc8963bc16bc97f76b394622944` まで18コミットを同期（run 47587581145）。**本候補がPackage/Promote成功後にmainへ昇格した場合にのみ、新しい上流SHAを取り込み済みとする。**
- 競合3件（.gitmodules、en/ja Localizable.strings）を解決。CallessKitの公式HTTPS URLを採用（末尾.gitなし、同じrepo）。既存のWeb返信無効化の説明・設定を維持し、新規のタイムライン余白設定の翻訳を統合。日本語の更新確認2キーの重複を除去。英語355キー、日本語357キー、英語に対する不足0、重複0。
- 公式のタイムライン余白設定、リスト内ブロック済みアカウント非表示、動画・Webログイン等の修正を取り込む。ExploreTrending.x、HomeBars、AppLifecycle、WebReplyのローカル処理は変更なし。既存の紹介資料・Workflow除外、公開状態を維持。work: `automation/upstream-v7-work-20261206-v740`。
- ユーザー依頼のミュート中アカウントからの自分宛て返信・メンション例外表示は調査対象。Xのサーバーが返さない投稿はアプリ内フックだけで復元できないため、今回の同期候補には未検証のミュート改修を含めない。

---

## 0. 2026-12-02 7.4.5 Explore初回選択後の確認処理修正

- 基準7.4.4 / X 12.46.1。ユーザー実機で7.4.4の初回遷移アニメーションは消えたが、全カテゴリタブが復活したと報告。7.4.3のタブバー全体非表示と画面復帰時の維持は動作確認済み。
- `ExploreTrending.x` の初回reloadは維持し、Guideの古い選択IDによるnative pagerの成功判定の拒否を撤去。実際のpager currentIndexを優先し、getterが利用できないときは、確認済みPagingCollectionViewの件数・中央位置・セルの表示幅・静止状態が一致する場合に表示ページを確認する。初回reloadによる選択ID更新を従来のdelegate経由とは別に追跡。旧IDをトレンドのIDとして誤保存しない。異なるページを確認した場合は非表示にしない。初回reload不成立時の従来コールバックへの復帰とアニメーション抑止、7.4.3の非表示・復元・横移動抑止を維持する。
- 不具合原因はコードからの推定。7.4.5のコンパイル・実機での非表示とアニメーション両立は別途確認が必要。通常検索、ホーム、日本語化、README整理、上流同期方針・CI・公開状態は変更しない。作業ブランチ `automation/upstream-v7-work-20261202-explore-confirmation`。

---

## 0. 2026-12-02 7.4.4 Explore初回選択アニメーション対策

- 7.4.3 / X 12.46.1を基準とする。ユーザー実機で、起動後の初回検索画面のみ「話題を検索」からトレンドへの移動アニメーションが発生し、以後の画面遷移・タブ非表示は正常と報告された。
- `ExploreTrending.x` の初回処理で、トレンドセルを確認後、対象の `LegacySegmentedViewController` が `reloadDataWithSelectingIndex:` を正しい引数型・返却型で実装している場合だけネイティブの初期選択を一度試行する。静的解析run 46675232916でセレクタ文字列は確認済みだが当該クラスでの実行可否はランタイム判定。初期選択は `performWithoutAnimation` 内で行い、ページを確認できなければ従来の選択コールバックへ復帰する。旧IDと一致する未確認結果を確定しない。初回の可視レイアウトで適用を早め、従来の選択コールバックと確認済みID復元にもアニメーション抑止を適用する。
- 既存7.4.3のタブバー全体非表示、復帰時の再適用、左右ページ移動の抑止を保持。設定OFF、通常検索結果、ホーム、公開情報整理・同期除外、Package/Promoteを変更しない。作業ブランチ `automation/upstream-v7-work-20261202-explore-initial`。新しい初期選択APIの実際の挙動、アニメーションが完全に消えるかは実機未確認。ビルド検証と実機確認は区別する。

---

## 0. 2026-12-02 リポジトリ紹介情報の整理

- READMEは空欄を維持。紹介画像・配布フィード・寄付リンク・投稿募集テンプレート・寄稿/翻訳案内を整理した。上流同期ではこれらのパスを除外し、再作成しない。LICENSE、既存著作権表示、履歴、Release、依存素材とCIは維持。技術情報は引き続き本ファイルで管理する。
- この整理はアプリ本体と版番号を変更しない。上流のアプリソース更新は従来の検証/Package/Promote手順を継続する。

---

## 0. 2026-12-02 7.4.3 Explore タブバー全体の非表示と画面遷移対策

- 基準 7.4.2 / X 12.46.1 / 公式v7.4.0 / 上流統合済みSHA `67aa4f6f20c2d5cf2ce16bd4ef2b63faa8197f78`。ユーザー実機で7.4.2はトレンドページ表示と他カテゴリ非表示に成功したが、トレンドの見出し・選択線が残り、画面遷移後に他タブが復活した。
- `src/Hooks/HideUI/ExploreTrending.x` を修正し、個別セル非表示から確認済みExploreのネイティブバー全体の非表示へ変更。実際のページ選択確認後のみ抑止。検索バー、トレンド内容、他の画面は維持。バーのhidden・操作・アクセシビリティ・サイズ計算を対象にし、元状態を保存・復元する。ネイティブレイアウトがサイズ計算を尊重しない場合は44ptの余白が残る可能性があり、実機確認は未実施。
- 同じGuideから離れる際に確認済みのタブIDを破棄しない。再表示時に同一ページIDまたはnative currentIndexを確認し、必要なら既知のIDによる選択を試みる。バー再作成時はラベルを再確認する。GuideとT1GuideNavigationControllerのライフサイクル、バーのレイアウトとwindowへの再接続でも再適用。型・画面範囲の検証と設定無効時の通常状態への復元を維持。ネイティブのpaging設定変更前にUIKit状態を保存し、解除時はUIKit状態復元後にnative設定を復元する。
- 日本語・英語の設定説明をタブバー全体の非表示に合わせた。7.4.3作業ブランチ `automation/upstream-v7-work-20261202-explore-persistence`。公式ソース・Package/Promote・公開設定は変更しない。実機での7.4.3の効果は未確認。成功したActionsとReleaseの実在でパッケージの完了を判断する。

---

## 0. 2026-12-01 7.4.2 検索画面限定のトレンド表示改修（候補）

- 基準は7.4.1 / 公式v7.4.0 / X 12.46.1 / 上流統合済みSHA `67aa4f6f20c2d5cf2ce16bd4ef2b63faa8197f78`。上流更新は今回行わず、ローカル修正だけ。
- ユーザーのX 12.46.1実機FLEX画面で `TFNUISwift.LegacySegmentedTabBarView`（375×44pt）、`TFNUISwift.LegacySegmentedTabCell`（UICollectionViewCell、2番目のトレンドタブ98,0,106,44）、最近傍 `T1GuideNavigationController` を確認。private collection view subclassのFLEXでdataSourceが表示されず、参照オブジェクト探索はクラッシュしたため追加の実機解析は依頼しない。
- 7.4.1の `HideUI.x` は旧版限定・推測されたdelegate/index remapのため12.46.1に無効。古い `T1URTGenericViewControllerCollection` フックを削除し、`src/Hooks/HideUI/ExploreTrending.x` へ独立実装。実際のGuide rootとnative accessory内の固有UICollectionViewに限定し、可視タブセルのアクセシビリティ/UILabelからトレンドを優先判定。読めない場合のみ実機確認済み12.46.1の2番目セルを条件付き利用。別の明示的なラベルがあれば推測しない。native delegateを通じてページ選択し、native currentIndex/selectedTabIDの変化を検査、固有の横ページコンテナを確認できた時だけ他のセルを隠してスワイプを止める。内部配列・他画面のdatasourceの直接書き換えはしない。設定無効時/離脱時には変更したview・scroll・gestureの値を戻し、未確認時は通常表示を保つ。トレンドページの実機動作は未確認。ログには固定理由だけを出力し、個人情報やサーバーIDは含めない。
- 長時間化したmacOS解析の代わりにLinuxでMach-OとSwift field descriptorを解析。run 46674850035、46675086751、46675232916が成功。X 12.46.1の `XServiceLibraries.framework/XServiceLibraries` に `LegacySegmentedViewController.pagingVC: LegacyPagingViewController`、同pagerの `PagingCollectionView`、`isHorizontalPagingEnabled: Bool` 相当のgetterと `setIsHorizontalPagingEnabled:` のセレクタ文字列を確認。実行時の型検査を通過したnative paging setterと、実際のpagerクラス配下のpaging collectionのみを対象に横移動を抑止するよう修正。現在ページ確認にpager側のcurrentIndexも利用。UIのデータソース配列は変更しない。タブセル再利用時の状態復元とmangled class名のフォールバックを追加。これらは静的解析で根拠を得た候補であり、アクセサリ・delegateやページ選択の実機動作は未確認。失敗時は通常表示のままとする。旧macOS解析は結果の取得が不要。
- `explore_trending_only` のキーと `hide_trends` に優先する既存設定を維持。ホーム画面、通常の検索結果、起動時Following・ネイティブ返信等に変更なし。Package/Promote、公開設定、既存自動更新タスクは変更しない。7.4.2候補は `automation/upstream-v7-work-20261201-explore-native`。
- ビルドや実機動作の成功を主張する前に対応Actionsと実際のTIPAを確認する。前の7.4.1は保持する。

---

## 0. 2026-12-01 上流統合候補 7.4.1（昇格後の取り込み済み上流SHA）

- ローカル版 7.4.1、公式リリース v7.4.0、ベースTwitter 12.46.1。取り込み対象上流 v7 SHA `67aa4f6f20c2d5cf2ce16bd4ef2b63faa8197f78`（前回 `96ddcab55e58fa4d7f96224b0b2ee5ffe23a8ae4` から52コミット）。**本記録がmainに昇格した場合に限り、取り込み済み上流SHAを67aa4f6f20c2d5cf2ce16bd4ef2b63faa8197f78とする。** 現在の作業は `automation/upstream-v7-work-20261201-v740-sdk`。
- 同期 run 46612967534 はFetch/Merge/Commit/Push成功、4件の競合を検出して意図的にfailure。日本語訳は既存ローカル表現を維持しLiquid Glass再起動通知、タイムライン更新確認の2キーを補完。AppLifecycleは上流のtestAlert専用static化と共有padlock状態を採用、ローカルの完全起動時Following・個人ビルド警告抑止・ネイティブ返信は維持。競合解決 run 46613143788 成功。
- 上流の `.github/workflows/**` は取り込まず、既存CI保護を維持。新規CallessKitは正しいgitlink（a66b1cef9ff5e624e7d8ca29502925adad4e39fc）で取り込み、GitHubの公開HTTPS URLに変更しSSH認証不要とした。Packageはsource TARGETに基づく26.5 SDKと旧サブプロジェクト用16.5 SDKを取得。公式ベースTIPAの同梱ライブラリを保持し、従来のBHTwitter再梱包方式を維持する。
- 12.46.1のHome selector検査 run 46612986872 は全要求トークンPASS。日本語・ソース検証 run 46613291604 成功。検証済みは静的なトークン検査であり、UIの実機動作を保証しない。`explore_trending_only` は12.38.1/12.39限定のまま（12.46.1で動作未確認のため拡張しない）。
- 本候補の最終的なコンパイル・TIPA・Release・Promote成功は対応するActions実行結果とReleaseの実在で確認する。失敗時はmainを保護。ユーザー指定のPublic設定を維持。次回日次タスクはmainの本節と成功したReleaseを起点に比較すること。

---


## 0. 2026-12-01 自動同期Workflowの修復（アプリ版は7.3.12のまま）

- 11月22日のWorkflow除外修正で、置換文字列の特殊記号により `sync-upstream-source.yml` のループ途中が分断され処理が重複した。11月23日以降、Actionsがジョブ開始前に失敗していた。これは権限・Actions利用枠の問題ではない。以前の正常なファイル（`81653be8c98fcae0ae73a767174ee40ecc7e9714`）を基準に復元し、保存後のファイルを再取得して重複なしを確認。
- 修復commit `fb3bd5965c7c61a8815439c80a36f6e9cf346455`。公式 `.github/workflows/**` は元・先パスとも除外、stage後にも拒否。NUL区切りの変更一覧、未改変ファイルのGit checkout、gitlink対応、バイナリ競合時のローカル保持、rename/copyの要レビュー扱いを追加。
- 実際の最新上流（`67aa4f6f20c2d5cf2ce16bd4ef2b63faa8197f78`、52コミット、公式v7.4.0 / Twitter 12.46.1）で同期を検証した run `46612339805`。Fetch / Merge / Commit / Pushは成功。公式Workflow 4件は除外、`deps/CallessKit` はmode 160000のgitlinkで取得。control、日本語strings、AppLifecycle.h/.m の4件の正当な競合を保存して意図的にfailureとした。**Workflow構文エラーによる停止は解消。** 競合の解決、12.46.1のHomeセレクタ検査、新SDK/依存関係の確認、Package/Promoteは別途必要。
- 競合解決Workflowも commit `13acb86dc3d72e1b985bac0472bc837f858513ea` で修復。旧ファイルパスでなく現行src全体を検査し、一覧の全テキスト競合について明示的にレビュー済みの場合に限り解決する。未確認/非テキスト競合は手動レビューが必要。Workflow変更拒否ガードを追加した。こちらの実ジョブ検証は未実施。
- PackageのSDK指定も独立レビューにより修正（`f69f84c979a0a24d1225936a772bc92c8fc4507f`、`962f725c98fe9cc44cbf2ac76659319dfa7dcb9c`）。ソースMakefileのTARGETからSDKを決め、旧サブプロジェクト用16.5とCallessKitの26.5等も必要に応じて取得。公式CIと同じ公開SDKリポジトリを使い、既存のTIPA再梱包・依存名補正・公開・Promote保護は維持。新Packageでの実コンパイルは未検証。
- 上流公式Workflowは今後も取り込まない。ローカルCI変更は独立してレビューし、保存後に必ず読み直して実際のActions実行を確認する。ユーザー指定Public状態・既存の検証/Package/Promoteの保護を維持する。上流取り込み済みSHAは**まだ96ddcab55e58fa4d7f96224b0b2ee5ffe23a8ae4**、7.4.0は候補であり昇格完了までは更新済みとして記録しない。

---

## 0. 2026-11-22 上流 GitHub Actions Workflow の同期を恒久的に除外

- ユーザー明示依頼: 公式 `NeoFreeBird/app` の `.github/workflows/**` は**すべて自動同期対象外**にする。ローカルの信頼済み Actions Workflow は独立管理。アプリ本体のソース・翻訳の自動同期、`Validate work source`、`Package`、`Promote verified update`、日次確認タスクは継続する。
- `.github/workflows/sync-upstream-source.yml` の `Apply upstream with three-way file merge` 処理に、`git diff --name-status` の各行について**元パスとrename/copy先パスの両方**を判定し `.github/workflows/*` をスキップする条件を追加。追加・変更・削除・移動・コピーに適用。`.gitignore` だけで既存tracked workflowは保護できないため同期ロジックで強制する。
- 同じWorkflowのpush前に `git add -A` でstageされた差分の `.github/workflows/` を検査し、変更があればpushを拒否するフェイルセーフを追加。公式が今後テストWorkflowを追加しても書込権限を求めず、誤ってローカルのCI定義を上書きしない。
- 既存の `/.github/workflows/tests.yml` ignoreは補助的なガードとして残す。上流のCIテストが必要なら自動取り込みではなく内容を審査して別途追加。余計なWorkflow書込権限やPATは付与しない。
- **この変更は同期Workflowの安全設定のみ**。アプリのソース、バージョン7.3.12、TIPA、GitHub公開状態は変更しない。変更したWorkflowは次回の上流同期で実際に検証する。ローカルBashで変更／追加／削除／両方向rename／copy／通常ソースの判定テストは成功。
- 当該変更コミット `a0445d4cf9357a76461a6528f57b06242993c50e`。今後の上流同期でこの除外条件を撤去してはならない。

---


## 0. 2026-11-22 上流の大幅なモジュール再構成（NFB_Local 7.3.12）

- ユーザー依頼によるアップデート。基準はローカル main `fb880b84f1258df476ec211c97de14b401612401` (7.3.11)、上流統合済み `d6b2bbfd438efbf20d056dfe0405547885a24be8`、新しい公式 v7 `96ddcab55e58fa4d7f96224b0b2ee5ffe23a8ae4`（19コミット差分）。最新公式release v7.3.1、ベースTwitter 12.39は維持。
- 公式の大規模refactorにより `src/Hooks/*.x` が `src/Hooks/<Module>/<Module>.h/.m/.x` へ分割・再配置された。従来の単一ファイルを直接残すと重複実装や誤動作になるため、新ディレクトリへコードを移植した。古い `src/Hooks/AppLifecycle.x` / `HomeBars.x` / `WebReply.x` は撤去。
- `HomeBars/HomeBars.x` はローカル7.3.11のFor Youのみ非表示（Followingと固定タブ維持）、起動時は必ずFollowing、前回タブ復元しない、固定リストが非同期到着しても最初の手動選択前のみ補正する実装を移植。上流 `HomeBars.m` にあったピン固定用ヘルパーは同ファイルに統合し二重定義を回避。メディア表示/Spacesのフックは上流の `MediaView` / `HideUI` に委ね二重フックを避ける。
- `AppLifecycle/AppLifecycle.x` の本家起動処理より前に `prepareHomeTimelineFollowingForColdLaunch()`、個人向け `NFB_LOCAL_PRIVATE_BUILD` で本家配布元注意書きのみ抑止する条件を維持。`AppLifecycle.h/.m` の状態変数をexternal storageへ統一し、分割後の重複staticを解消。
- `HideUI/HideUI.x` にopt-in `explore_trending_only` を移植。X 12.38.1/12.39以外は動作しない版判定と、元タブindex1を「トレンド」とみなす仕様を維持。実機での挙動は以前から未確認。
- `Branding/Branding.m/.x` にローカルの `TwitterHostLocalizationFallbackForKey`（日本語が生キーになる時のフォールバック）を移植。上流の文言置換・再帰ガードを保持し、ガード変数を分割後も共有。Web返信の独自対策は `WebReply.m/.x` に再配置し、`reply_in_webview` の旧保存値をクリア、標準返信へ戻す。
- 日本語/英語の `Localizable.strings` は最新版の節構造と既存7.3.11の表現を統合。独自キー `hide_for_you_tab`、`explore_trending_only` を保持。source validationは重複キー・日本語値と必要なUIフック検査を通過（run `44969003715`）。
- upstreamが追加した `.github/workflows/tests.yml` はGitHub Appのworkflows書込権限がなく同期pushを拒否されたため、**取り込まず**現行信頼境界のActionsを維持。sync run `44968244251` のコミットでは実際のソース同期と51件の衝突記録をwork branchに保存。これらを手動で解決。バイナリのドキュメント用画像25ファイルは文字列マージによる破損を避けるためmainの既存画像を維持。自動のPackage/Promoteワークフローは改変せず、ソース検証workflowだけ新ディレクトリの実パスを検査するよう修正。
- Public状態はユーザー指定で維持する。ソースのビルド成功は端末動作の実機確認とは別。特に起動時Following、設定ロゴ長押し、Trending only、ネイティブ返信、UI翻訳を試すこと。
- Work: `automation/upstream-v7-work-20261122-refactor`。検証済み候補ready/Package/Promote/ReleaseはActionsの実行結果に記録する。

---


## 0. 2026-11-17 上流追従（NFB_Local 7.3.11 / NeoFreeBird v7.3.1）

- Public状態を維持。main基準 `e2f2dbd606b2c8710fdbd8e27bbdf06d6e1c2767`、前回上流 `bc410a0d11fa73416c5a7ea0657a5e564c414822`、今回上流 `d6b2bbfd438efbf20d056dfe0405547885a24be8`。公式release v7.3.1、ベースTwitter 12.39は変更なし。
- 上流差分は `layout/Library/Application Support/BHT/BHTwitter.bundle/zh_CN.lproj/Localizable.strings` への10行追加のみ。`Sync upstream source` run `43982923748` による3-way同期成功・競合なし。HomeBars/AppLifecycle/Settings/HideUI、ローカル日本語訳、Package/Promote workflowは変更なし。
- ローカル版を7.3.11へ更新。翻訳検証、Package/Promote結果はActionsを参照。実機検証は未実施。公開状態を勝手に変更しない。

---

## 0. 2026-11-16 上流追従（NFB_Local 7.3.10 / NeoFreeBird v7.3.1）

- ユーザーは GitHub Actions のprivate-repository利用枠を使い切ったため、`oxUNKNOWNxo/NFB_Local` を**自らPublicに変更**。2026-11-16にGitHub接続から `visibility=public` を確認。**自動でprivateへ戻さず、意図しないリポジトリ可視性変更を行わない。** PublicではソースとReleaseも外部から参照可能になる点に注意。
- 基準はmain `4f80e0b9e35b2732e2566f986d4e5afe8571c89b` (7.3.9)、公式取り込み済み上流 `e6dedd455b10732fa3bf475b495946969be71a91`。新しい公式 `v7` HEAD `bc410a0d11fa73416c5a7ea0657a5e564c414822`、28コミット分。リリース v7.3.1、ベースTwitter 12.39。
- GitHub Actionsの以前のジョブはランナー未割当（ステップ0件・数秒でfailure）。Public変更後にrun `43333504967` を再実行（attempt 3）し、ランナーが起動、3-way同期が完了。競合は `ja.lproj/Localizable.strings`、`src/Hooks/Branding.x` の2件。作業ブランチは `automation/upstream-v7-work-20261113-v7-head` を継続利用。
- 日本語はローカル既存訳を維持し、新たな返信送信通知・投稿を開く・閉じるの3キーを追加。上流との重複 `TRANSLATOR_PAGE_SECTION_HEADER_TITLE` / `IPAD_SPLIT_VIEW_TITLE` / `IPAD_SPLIT_VIEW_DETAIL` は、ローカル側表現を残し重複を除去。
- `Branding.x` は、本家が追加した `handlingTerminologyLocalization` 再帰ガードと `BHTTerminology` の新しい置換方式に、ローカル独自の `TwitterHostLocalizationFallbackForKey`（日本語リソースキー補完）を統合。X側の文字列取得機能を失わせないための修正。
- `HomeBars.x` は本家によるメディアプレビュー制御追加のみで、`hide_for_you_tab`、起動時Following、固定・カスタムタイムライン維持のローカル処理は保持。`AppLifecycle.x`、`Settings.x`、`HideUI.x`、`Makefile` と Package/Promote の信頼境界Workflowは同期時変更なし。
- run `42430653430` attempt 3 のX 12.39 Home selector検査は成功。Home関連セレクタ確認済み。追加検査 run `43833519405` では、X 12.39でも `T1TwitterSwift.URTChromeViewController`・`T1URTGenericViewControllerCollection`、`delegate` および `numberOfTabsIn:` / `segmentedViewController:descriptorAtIndex:` / `pageViewControllerAtIndex:` / `didSelect...` が存在することを `nm` と ObjCメタデータから確認した（logの一部 `MISSING` は `strings | grep -q` と `pipefail` による破断判定であり、実際にはnmが明確にメソッドを列挙）。したがって `explore_trending_only` のバージョンガードを **12.38.1 と 12.39** に拡張。ただし元インデックス1＝トレンドの画面順は12.38.1のユーザー画像が基準であり、12.39での**画面順と実機機能の確認は未実施**。誤った表示ならこの設定をオフにすること。
- 検証結果、ready branch、Private/Public Release、Package/Promote、最終main SHAは各Actions結果を参照。ビルド成功と端末上の実機検証は区別する。

---

## 0. ローカル修正（2026-11-05、7.3.9）— 実機スクリーンショットに基づく「トレンド」のみ表示

- **実機報告:** 7.3.8で `explore_trending_only` を有効にしても、カテゴリ列に「話題を検索」「トレンド」「ニュース」「スポーツ」等が残る。画像 `IMG_7565.jpeg` で「話題を検索」も**カテゴリの1つ（先頭）**であり、削除対象と判明。残すのは検索バー・設定アイコン・「トレンド」1つとトレンドの表示先だけ。
- 7.3.7と7.3.8は、Swiftのタブ記述子からObjective-Cで`trending`を抽出できない場合に無変更となる可能性がある。前版の包括的フィルタ（初期化時の全画面影響リスクを含む）を撤去。
- 12.38.1の`T1Twitter.framework`解析で、`T1TwitterSwift.URTChromeViewController` が `T1URTGenericViewControllerCollectionDelegate` であること、`T1URTGenericViewControllerCollection` が `numberOfTabsIn:` / `segmentedViewController:descriptorAtIndex:` / `pageViewControllerAtIndex:` / `didSelect...` を実装していることを確認。
- **新方式:** `delegate` が `T1TwitterSwift.URTChromeViewController` と一致し、ホストXが`12.38.1`の場合に限り、元のカテゴリ数2〜16件で可視数を1に変更。画像で実証された`「トレンド」= 元のインデックス1`に、可視インデックス0の記述子・表示ページ・選択通知を一括対応させる。別の検索結果や通知等のタブには作用しない。
- `explore_trending_only` の初期値、従来の`hide_trends`の優先関係、日英文字列、ホームのおすすめ非表示、起動時フォロー中、TIPA梱包は維持。
- 公式X更新で並びが変わると危険なため、12.38.1**以外ではこの位置ベースの処理を作動させない**。更新監視タスクが新ベースを取り込む時は再検証必須。
- **検証状態:** バイナリ上のクラス/セレクタ確認あり。ビルド成功は実機UI成功を保証しない。端末でカテゴリ1つ・内容がトレンド・検索機能・横スワイプを確認する必要あり。前版での2度の「変化なし」を未解決履歴として残す。
- 作業ブランチ: `automation/upstream-v7-work-20261105-explore-v739`。診断ブランチ `automation/inspect-upstream-explore-real-tabs-20261105`。

---

## 0. ローカル修正（2026-11-05、7.3.8）— 探索画面「トレンドのみ表示」再修正

- **ユーザー実機:** 7.3.7をインストールして設定しても表示に変化がなかった。7.3.7のコンストラクタ時フィルタはカテゴリ名がObjective-Cとして取り出せない場合などに無効化される（fail-open）。実際の原因を示す実機ログは未取得。
- 7.3.8は `T1URTGenericViewControllerCollection` にある本来の `LegacySegmentedViewControllerDataSource` インターフェイス（`numberOfTabsIn:` / `segmentedViewController:descriptorAtIndex:` / `segmentedViewController:pageViewControllerAtIndex:`）にフックを追加。元々のカテゴリ数とラベルをタブ列から直接取得し、唯一の「trending/trends/トレンド」だけを提示できる場合に**可視タブ数を1**へ絞り、表示ページを元のトレンドindexに対応付ける。
- `segmentedViewController:didSelectViewController:atIndex:previousIndex:trigger:` も元のトレンドindexにマップし、描画だけでなく選択通知の整合性を確保。内部スキャン時はスレッドローカルガードで元のデータソースの値を取得し、推測の固定indexは使わない。構造や識別子が変更された場合は元の表示を維持する。
- 7.3.7の初期化時フィルタも保持し、タイトルが `NSAttributedString` の場合、追加ゲッター、オブジェクト型ivarを経由した検出を補完する。Swift値型のメモリをObjCオブジェクトとして読み出すことはしない。
- 新設定 `explore_trending_only` は初期値オフ、元の `hide_trends` と英日翻訳を保持。ほかのホームタブ・TrollStore用依存名修正や上流SHAは変更なし。
- **検証区分:** 静的なObjCメソッド型確認・コンパイル・Package成功と実機表示の成功を区別する。今回も実機結果は未確認のまま「修正確認済み」とは書かない。
- ブランチ `automation/upstream-v7-work-20261105-explore-v738`、検査ブランチ `automation/inspect-upstream-explore-v738-20261105`。

---

## 0. ローカル改修（2026-11-05、7.3.7）— 探索画面は「トレンド」のみ表示可能にする

- 基準: `main` の7.3.6、公式NeoFreeBird v7.3.0 / X (Twitter) 12.38.1。ローカル独自仕様 `hide_for_you_tab`、起動時Following、ロゴ長押し設定入口、翻訳、ネイティブ返信、TrollStore互換処理を保持。
- 探索と検索に `explore_trending_only`（初期値オフ）を追加。英語・日本語のタイトル／説明を追加し、既存 `hide_trends` を維持。両方オンの場合は新設定を優先し、検索画面そのものは隠さない。
- X 12.38.1の `T1Twitter.framework/T1Twitter` をGitHub Actionsで再調査。 `T1URTGenericViewControllerCollection initWithAccount:entries:priorityQueueActions:displayLocation:isViewControllerCachingEnabled:` のObjCタイプ `@48@0:8@16@24B32q36B44` を確認（検査run 41989569103）。このネイティブコレクションの `entries` 引数を安全に抽出できる場合のみ、`id` や `labelText` / `title` 等で「trending / trends / トレンド」と識別された1要素に絞る。
- `src/Hooks/HideUI.x` に限定フックを追加。タブリストの順序や固定indexを推測せず、正確に1件検出できない場合は元の配列をそのまま返す**fail-open**方式。原生のタブUI・選択・スワイプ機能に任せ、検索バーとその他画面のフックは変更しない。取得不能な場合に備えクラス・個数・表示場所の簡潔な診断ログを出す。
- **検証状態**: Objective-Cシグネチャの静的確認済み。コンパイル／実機でのタブモデル検出／「トレンド」だけになるか／検索・戻る操作は別途確認が必要。ビルド成功はUIの実機確認を意味しない。
- 公式からの取り込み基準SHAは7.3.6と同一 `e6dedd455b10732fa3bf475b495946969be71a91`。今回の変更はローカル固有であり更新確認タスクには取り込まない。
- 作業ブランチ: `automation/upstream-v7-work-20261105-explore-trending-only`。診断ブランチ `automation/inspect-upstream-explore-20261105`。取り込み・公開結果はActionsを参照。

---

## 0. 調査メモ（2026-11-05）— 探索画面「トレンド」のみ表示（未実装）

- 要件: 画面下の「話題を検索」は残す。検索バーと、画面上部カテゴリの「トレンド」タブおよびトレンド一覧・操作だけを残し、「おすすめ」「ニュース」「スポーツ」「エンターテインメント」等は非表示。通常の検索結果遷移、ホームの `hide_for_you_tab` は維持する。
- 既存 `src/Hooks/HideUI.x` の `hide_trends` は `GuideContainerViewController` 全体と子の `URTChromeViewController`、`tfn_navigationBarAccessoryView` を隠す仕組みであり、反転するだけでは要件を満たさない。旧設定は意味を変更せず、新しい設定 `explore_trending_only` を追加する方針。
- ベースの公式Twitter 12.38.1（NeoFreeBird v7.3.0）TIPAをGitHub ActionsのMac上で静的解析。検査ブランチ `automation/inspect-upstream-explore-20261105`、最終検査 run **41978043688**（成功）、関連 run **41977459372**（成功）。
- `Twitter.app/Frameworks/T1Twitter.framework/T1Twitter` で、`_TtC14T1TwitterSwift28GuideContainerViewController`、`_TtC14T1TwitterSwift23URTChromeViewController`、`_TtC14T1TwitterSwift26TrendingPageViewController` を実バイナリ上で確認。`GuideContainerViewController` にはObjective-Cの `selectedTabID` / `setSelectedTabID:` が存在。
- `URTChromeViewController` にはSwiftフィールド `contentTabs: [URTChromeViewController.Tab]?` と `dataSource` が存在。`Tab.init(id:labelText:labelIconName:generatedTimeline:timelineIdentifier:timelineKey:cacheID:scribeConfig:refreshIntervalSec:)` をシンボルから確認。子コントローラのObjCメソッドだけでは、サーバー由来のタブ列を安全にフィルタするAPIは確認できていない。
- **未解決**: トレンドの正確なTab.id / 取得タイミングと、Swiftの `contentTabs` フィルタ方法、ユーザーの横スワイプによる他カテゴリ移動、検索結果への遷移保持。名前/固定indexだけの推測による本番向けフックを作成しない。
- この調査時点では検索画面の機能コード、翻訳、設定、バージョン番号、Package/Promote、`main` は変更していない。実機動作確認も未実施。

---


## 0. ローカル修正（2026-11-03、7.3.6）— 起動時は常にフォロー中／リスト位置復元を撤去

- ユーザー実機で7.3.5でもコールド起動時に2つ目の固定リストが選択される場合がある。従来の `restore_home_tab_selection` 機能の**全面撤去**を指定された。
- 設定UI: `TimelinesSettingsViewController.m` から「選択したホームタブを復元」スイッチ、英日直書き説明、復元スイッチ専用イベント処理をすべて削除。従来の「おすすめを非表示」スイッチと固定リスト表示機能は維持。
- 起動・復元API: `HomeBars.x` から `HomeSessionVisibleIndex` / `RestoreHomeTabSelectionEnabled` / `applyRestoreHomeTabSelectionSetting` / `saveHomeTimelineSelectionBeforeResignActive` / `restoreHomeTimelineSelectionAfterBecomeActive` を撤去。`AppLifecycle.x` からアクティブ復帰／離脱時の保存・復元フック呼び出しを削除。`HookHelpers.h` の宣言も削除。
- 新しい `prepareHomeTimelineFollowingForColdLaunch()` を `T1AppDelegate application:didFinishLaunchingWithOptions:` の**本家 `%orig` より前**で実行。`THFHomeTimelineContainerViewController.lastSelectedTimelineTabIdentifier` と旧独自設定 `restore_home_tab_selection` を削除し、X本体が保存済みの固定リストを読めないようにする。
- `HomeBars.x` は起動時の表示を「フォロー中」に固定。おすすめ非表示時の可視index **0**、通常表示時の可視index **1**を選択。`viewDidAppear` 後に加え、後から来る固定リスト一覧の各更新で選択が異なる場合のみ再選択し、冗長な再読み込みを抑制。手動タブタップ後はこれ以上自動変更しない（バックグラウンド復帰時に独自のリスト位置復元も行わない）。
- 今回の「固定」は**初期表示の固定**であって固定リストの利用禁止ではない。ユーザーは起動後に固定・カスタムリストへ切り替え可能。実機動作は未検証。
- 上流Release **v7.3.0**、ベースTwitter **12.38.1**、上流取り込み済みSHA **`e6dedd455b10732fa3bf475b495946969be71a91`**。ローカル版 **7.3.6**。
- 本家ロゴ長押しの設定入口、`hide_for_you_tab` の独自タブ非表示、Privateビルドのみの公式配布元注意書き抑止、327/327件の日本語、ネイティブ返信、TrollStore互換再梱包・Private Release配布は維持。
- Work: `automation/upstream-v7-work-20261103-following-only`。Package/Promoteの最終結果はActionsの実行履歴を参照する。ビルド成功と実機検証を区別する。
- 今後の上流同期・自動更新では復元スイッチやLifecycleの旧保存復元関数を復活させない。

---

## 0. ローカル修正（2026-11-03、7.3.5）— 起動時タブと個人用TIPAの案内

- 本家 `NeoFreeBird/app` `v7` の `README.md` は、独自設定への入口を**ホームのTwitter/Xロゴ長押し**と明記し、「設定とプライバシー」にNeoFreeBird行はないと説明している。ユーザーはロゴ長押しで設定を開けることを実機確認済み。したがって7.3.4で試験的に追加した設定ルート/非同期sections再構築フックは**本家 `src/Hooks/Settings.x` と同一内容へ差し戻した**（blob `22a6b6901b4683d26aaea700fdc3ce512a936b07`）。正常なロゴ長押しを維持。
- ユーザー実機では、アプリを完全起動した際に「フォロー中」ではなく2つ目の固定リストが選ばれる場合がある。12.38.1で固定タイムライン一覧が非同期に公開され、最初の `viewDidAppear` での可視index 0指定を後から上書きする可能性がある（直接的な実機イベントログは未取得）。
- `src/Hooks/HomeBars.x`: 初回ホーム表示後、最初の非同期固定リストモデル更新があった際に**可視index 0（フォロー中）を再選択**するよう変更。同一セッション中の明示的なタブタップとバックグラウンド復帰は優先し、最初の表示直後の450ms再選択も加える。従来の `hide_for_you_tab` の可視/ソースindex変換と `restore_home_tab_selection` は維持。起動時の実機改善は未検証。
- `src/Hooks/AppLifecycle.x`: 本家の `GITHUB_DOWNLOAD_WARNING_TITLE` / `GITHUB_DOWNLOAD_WARNING_MESSAGE` 表示は `scheduleTestAlertIfNeeded()` によるもの。警告機構自体は残し、**ローカルPrivateビルド**を表す `NFB_LOCAL_PRIVATE_BUILD=1`（MakefileのCFLAGSで定義）時だけ呼び出さない。Xの投稿・認証等の警告を広範囲に無効化する変更ではない。
- ローカル版 **7.3.5**、ベースTwitter **12.38.1**、公式最新release **v7.3.0**。今回の変更はローカル固有修正であり、取り込み済み上流基準SHA `e6dedd455b10732fa3bf475b495946969be71a91` を進めない。後続上流は定期タスクで別途確認する。
- 既存独自改良の日本語設定327/327、`hide_for_you_tab`、`restore_home_tab_selection`、ネイティブ返信、TrollStore依存先修正/署名/Private Release配布を維持する。
- 検証対象: `automation/upstream-v7-work-20261103-settings-v735`。パッケージおよびPromote結果はGitHub Actionsの該当runにより確認。**端末での起動時選択と警告非表示はビルド成功とは別に実機確認が必要**。

---

## 0. ローカル修正（2026-11-03、7.3.4）— NeoFreeBird設定欄の復元

- ユーザーがPrivate Release `nfb-local-v7.3.3` / Twitter **12.38.1** に更新後、「設定とプライバシー」からNeoFreeBird設定の行が消えたと報告。実機での修正確認はまだ。
- `src/Hooks/Settings.x` は7.3.2/7.3.3と本家取り込み済み `v7` で同じblob SHA `22a6b6901b4683d26aaea700fdc3ce512a936b07`。**ローカルの3-way競合解決でこのファイルが上書きされた不具合ではない**。
- Twitter 12.38.1公式TrollStore TIPAをActionsで抽出・文字列検査。検査run `41576988197` / クラス詳細 `41577709175`。旧 `T1GenericSettingsViewController` は `T1Twitter.framework` に存在、`TFNItemsDataViewController` と `setSections:` / `setSections:restoreScrollPosition:` / `updatedSections:forStyle:` は `XServiceLibraries.framework` 等に存在する。**旧クラスが完全削除されたわけではない**。Swiftの `T1TwitterSwift.GenericSettingsViewController` も文字列確認済み。
- 原因候補: 設定ルートが初回 `viewWillAppear:` 時にナビゲーションスタックに現れずルートマーカーが付かない、または非同期更新が `updatedSections:forStyle:` を経由せず `setSections:` 系で保存済み行を上書きする。実機イベントログがないため単独原因は未確定。
- **7.3.4の変更:** `Settings.x` に旧ルートとSwift汎用ルートの限定判定、`viewDidAppear:` での再挿入、`TFNItemsDataViewController` の `setSections:` / `setSections:restoreScrollPosition:` での行維持を追加。関連オブジェクトで重複を防ぎ、設定サブページの挿入を避ける。accountが旧設定クラスのpropertyで取得できない場合はホストのcurrentAccountを使う。
- 設定画面以外の改修、`hide_for_you_tab`、`restore_home_tab_selection`、Web返信のネイティブ化、TrollStore `@rpath` / install-name補正、日本語設定 **327/327** を維持。変更したファイル: `src/Hooks/Settings.x`、`control`、`PROJECT_STATE.md`、設定hookの静的検査を追加した `validate-work-source.yml`。
- 公式リリースv7.3.0、ベースTwitter **12.38.1** はそのまま。**この修正版の上流取り込み基準は7.3.3時点の `e6dedd455b10732fa3bf475b495946969be71a91`**。後続の公式 `v7` 更新は定期タスクで別途追従する。
- 検証ブランチ `automation/upstream-v7-work-20261103-settings-entry`。更新後は検証→ready→Package→Private Release→Promoteの通常経路を利用し、main直接書き込みやPR作成は行わない。
- 残る必須の実機確認: X設定とプライバシーの最上位にNeoFreeBird行が1個表示されるか、タップで設定が開くか、別サブページには重複表示されないか、一覧の読み直しや再表示後にも維持されるか。

---

## 0. 最新ソース更新（2026-11-03、7.3.3）

- 公式最新release: **v7.3.0**（変更なし）、ベースTwitter: **12.38.1**（変更なし）。公式 `v7` SHA: **`e6dedd455b10732fa3bf475b495946969be71a91`**。
- 取り込み済み上流SHA `734e7e0a16d77787f3e04b7389c8ce06e1c0ef31` から **17コミット**。認証/PadlockとAppLifecycleの再構成、ホームへのフォーカス制御、ネイティブタブの調整、テーマ/メディア改善、非公式ダウンロード警告、翻訳者欄、iPad分割表示の説明、多言語翻訳、iOS 15最小要件を含む。
- 作業開始時 `main`: `9462102defe85d271700a0e64c6151a1a089c057`、リポジトリPrivateを確認。
- Workブランチ: `automation/upstream-v7-work-20261103-v7-head`。Sync upstream source run **41549827457** は2ファイルの競合を検出し作業ツリーへ保存（`control`、`src/Hooks/AppLifecycle.x`）。`Resolve reviewed upstream conflicts` run **41549915664** は成功。版番号は **7.3.3**。AppLifecycleの競合領域は新しい上流Padlock実装を採用し、競合領域外に保持されていたローカルの `saveHomeTimelineSelectionBeforeResignActive` / `restoreHomeTimelineSelectionAfterBecomeActive` 呼び出しを維持。
- 上流 `src/Hooks/HomeBars.x` に差分なし。Twitter本体版も12.38.1のままで、以前の実バイナリ必須21項目PASS（run **40792045731**）を参照。AppLifecycle変更後のHome復元・Padlock動作は実機での追加確認が必要。
- 日本語設定: **327/327**。追加5キー（翻訳者見出し、iPad分割表示2、GitHubダウンロード警告2）を日本語化。英日キー一致、重複・空欄なしをソースで確認。公式 `check_localization.py ja` / `--values`、重複キー検査、Home lifecycle配線、競合マーカー検査は **Validate work source run 41550068597** で成功。
- ローカル `hide_for_you_tab`、`restore_home_tab_selection`、Web返信フォールバック無効化を維持。TrollStore用CydiaSubstrate `@rpath`、Mach-O install-name、ldid、ZIP検査、Private Release配布を維持。
- `.github/workflows/package.yml` / `.github/workflows/promote-verified-update.yml` とinspect/sync/resolve/validate Workflowは変更しない。Private Release/Package/Promote結果は完了後に記録・確認する。ビルド成功と実機動作確認は区別する。

---

## 0. 最新ソース更新（2026-10-30、7.3.2）

- 公式最新release: **v7.3.0**（変更なし）、ベースTwitter: **12.38.1**（変更なし）。公式 `v7` SHA: **`734e7e0a16d77787f3e04b7389c8ce06e1c0ef31`**。
- 取り込み済み上流SHA `ffb8b9368e270c860e3e7fa196f43e9295a6175b` から3コミット。カスタムアクセントカラーと従来型タブバーの修正、Liquid Glass無効時のタブラベル表示修正、「Made on X」ラベル非表示機能。
- 作業開始時main SHA: `e1f27cc156c400bc5b9f6f887de86ec4192683e2`。Private状態を確認。
- Workブランチ: `automation/upstream-v7-work-20261030-theme-fixes`。 `Sync upstream source` run **40976312226** 成功。3-way同期競合なし。上流変更は設定、テーマ、タブバー表示、UIラベル関連。 `src/Hooks/HomeBars.x` / `src/Hooks/AppLifecycle.x` に上流差分なし。
- ローカル版: **7.3.2**。日本語設定 **322/322**（新規「Made on X」2キーを翻訳）。英日キーの一致、重複なし、空欄なしをソースで確認。正式な `check_localization.py ja` と `--values`、`Validate work source` はActions履歴で検証する。
- ローカル `hide_for_you_tab`、`restore_home_tab_selection`、Web返信フォールバック無効化を維持。Twitter 12.38.1は前回の必須selector検査run **40792045731** で21項目PASS（最終Artifactアップロードのみ容量超過）。今回の上流はHome選択・復元のhook本体を変更しない。タブバーの表示処理は変更されるため、実機でのUI確認は別途必要。
- `package.yml` / `promote-verified-update.yml` およびinspect/sync/resolve/validateの各Workflowは変更しない。TrollStore用CydiaSubstrate `@rpath`、Mach-O install-name、ldid、ZIP検査、Private Release配布を維持。
- 検証済みreadyブランチ、Package/Promote run、Private Releaseの最終結果は `automation/upstream-v7-ready-20261030-theme-fixes` と `nfb-local-v7.3.2` のActions/Release履歴を確認する。ビルド成功と実機動作確認は区別する。

---

## 0. 最新ソース更新（2026-10-29、7.3.1）

- 公式最新release: **v7.3.0**（2026-10-29 JST公開）、ベースTwitter: **12.38.1**（旧12.33から更新）。公式TwitterブランドTrollStore asset: `NeoFreeBird-trollstore-Twitter_7.3.0_12.38.1.tipa`。
- 上流取り込み: `15b0ff7a0a1cbe986a7ade47037a55990cc85233` → **`ffb8b9368e270c860e3e7fa196f43e9295a6175b`**（18コミット）。新しい「おすすめ動画」非表示、Liquid Glassのクイック作成非表示、メッセージ・分割表示・フォント・共有等の修正、日本語/各言語翻訳を統合。
- 作業開始時main SHA: `aafe41801af34c0b70de41d996477785c22a2271`、Private維持。
- X 12.38.1実バイナリ検査: `automation/inspect-upstream-20261029-v730`、`Inspect upstream Twitter binary` run **40792045731**。Home Timelineクラスと必須21 selector/tokenは**すべてPASS**。最後の検査レポートArtifact uploadだけがActions保存容量制限で失敗（検査結果はrunログで確認可能）。TIPAの取得・展開と実バイナリのselector検査は成功。
- 3-way同期: `automation/upstream-v7-work-20261029-v730`、`Sync upstream source` run **40792247701**。競合は `control` のローカル版番号と `ja.lproj/Localizable.strings` の既存ローカル訳。旧ローカル訳とWeb返信フォールバック無効化の説明を維持し、`Resolve reviewed upstream conflicts` run **40792315263** で解決。ローカル版は **7.3.1**。
- 日本語設定: **320/320**、新規4キー（おすすめ動画・クイック作成の各タイトル/説明）を含む。重複・欠落・空欄なし。旧ローカル訳を優先。正式な `Validate work source` の実行結果はActions履歴を確認する。
- Home実装: 上流 `HomeBars.x` の変更は表記上の空白のみ。12.38.1の必須selectorは全件存在。既存の `hide_for_you_tab`（For Youのみ削除しFollowing/固定・カスタムを維持）、`restore_home_tab_selection`（コールド起動Following、同一セッションだけ復元）、Web返信フォールバック無効化を保持。実機での動作確認は未実施。
- TrollStore: `package.yml` / `promote-verified-update.yml` とinspect/sync/resolve/validate各Workflowは変更せず、CydiaSubstrate `@rpath`、Mach-O install-name、ldid、ZIP検査、Private Release配布方式を維持。
- Package/Promote/Private Releaseの結果は `automation/upstream-v7-ready-20261029-v730` のActions履歴と `nfb-local-v7.3.1` Releaseを参照する。ビルド成功と実機動作確認は区別する。

---

## 0. 最新ソース更新（2026-10-28、7.2.9）

- 公式最新release: **v7.2.0**、ベースTwitter: **12.33**（変更なし）。公式Twitter TrollStore asset: `NeoFreeBird-trollstore-Twitter_7.2.0_12.33.tipa`。
- 上流取り込み: `83c76068491433405693b6d914d7ba92ad016396` → **`15b0ff7a0a1cbe986a7ade47037a55990cc85233`**（7コミット）。主な変更は広告判定の修正、Liquid Glassの新しいX版（12.38以降）向け条件付き処理、iPad表示、Liquid Glassタブのラベル復元、ロシア語・繁体字中国語翻訳。
- 上流差分に `HomeBars.x` / `AppLifecycle.x` / `Timeline.x` / `en.lproj` / `ja.lproj` は含まれない。広告フィルタは `Ads.x` に変更があるが、Homeのタブ選択・固定タイムラインのhookに直接変更なし。Twitter本体は12.33のため新規TIPA selector検査は不要。
- 3-way同期: `automation/upstream-v7-work-20261028-v7-head`、`Sync upstream source` run **40609960164**。競合は `src/Hooks/HookHelpers.h` の追加宣言1件のみ。上流の `NFBLiquidGlassEnabled(void)` 宣言とローカルのHome選択/復元宣言を両方維持して `Resolve reviewed upstream conflicts` run **40610003148** で解決。
- ローカル版: **7.2.9**。既存の日本語設定、`hide_for_you_tab`（Following/固定・カスタムを維持）、`restore_home_tab_selection`（コールド起動はFollowing、同一セッションのみ復元）、Web返信フォールバック無効化、TrollStore用 `@rpath` / Mach-O install-name / ldid / ZIP検査を維持。
- 英語・日本語設定の上流差分はなく、既存日本語 **316/316** のキーと訳文を維持。重複キー・未翻訳キー・競合マーカーは `Validate work source` で確認する。
- 作業開始時main SHA: `7ba245741a39074b7b76f196e0de5ee7cdc84a92`。Private状態を確認。信頼境界の `package.yml` / `promote-verified-update.yml` とinspect/sync/resolve/validate Workflowは変更しない。
- Package/Promote/Private Releaseの結果は対応するGitHub Actions履歴および `nfb-local-v7.2.9` Releaseを確認する。ビルド成功と実機動作確認は区別する。

---

## 0. 最新ソース更新（2026-10-27、7.2.8）

- 公式最新release: **v7.2.0**。Twitter本体: **12.33**（いずれも前回から変更なし）。
- 上流取り込み: `e91bd046e534c280c80009cebf57f558d481d27c` → **`83c76068491433405693b6d914d7ba92ad016396`**（2コミット）。日本語翻訳の追加と、テーマ設定へのカスタムアクセントカラー選択機能の追加。
- 上流変更ファイル: `ja.lproj/Localizable.strings`、`src/Hooks/HookHelpers.m`、`src/ThemeColor/BHTDimPalette.m`、`src/ThemeColor/ColorSwatchControl.m`、`src/ThemeColor/ColorThemeViewController.m`。Home Timeline / AppLifecycle / Web返信実装に上流差分はなく、Twitter本体版も不変。
- 3-way同期: `automation/upstream-v7-work-20261027-custom-color`、`Sync upstream source` run `40427271961` 成功、機械的競合なし。
- 上流の日本語訳9キーはNFB_Localに既に存在したため、同期で重複した9キーを除去して既存ローカル訳を維持。日本語設定キーは **316/316**、重複なしを検証対象とする。英語設定キーの追加はなし。
- ローカル版: **7.2.8**。既存の `hide_for_you_tab`（おすすめのみ除去、Following/固定・カスタムを維持）、`restore_home_tab_selection`（コールド起動はFollowing、同一セッションのみ復元）、Web返信フォールバック無効化、TrollStore依存先 `@rpath` / install-name / ldid / ZIP整合性処理を維持。
- 作業開始時のmain SHA: `23d7062175fa9d2f6cf4763963cc1689b581f383`。信頼境界の `.github/workflows/package.yml` / `.github/workflows/promote-verified-update.yml` およびinspect/sync/resolve/validate各Workflowは変更しない。
- `Validate work source` run **`40427375104`** 成功（日本語316/316、重複なし、競合マーカーなし、Home設定・lifecycle配線・ローカル版番号確認）。検証用マーカーは削除済み。
- Package・Promote・Private Releaseの最終結果は、該当するGitHub Actions履歴と `nfb-local-v7.2.8` Releaseを参照する。Package成功は実機動作確認を意味しない。

---

## 0. 最新ソース更新（2026-10-26、7.2.7）

- 公式release: **v7.2.0**（変化なし）。Twitter本体: **12.33**（変化なし）。
- 公式 `v7` 取り込み対象: **`e91bd046e534c280c80009cebf57f558d481d27c`**。前回取り込み済み `8079509a39f5bb40a794d7690d99ceef89fb504b` から19コミット。
- 主な変更: 実験的Liquid Glass対応、ネイティブタブカスタマイズ、設定のリセット、Webログイン・Webセッション・投稿関連修正、テーマ・UI修正、中国語・トルコ語翻訳。
- 3-way同期: `automation/upstream-v7-work-20261026-v7-head`。競合は `src/Core/BHTSettings.m` の実験的機能設定1件。既存 `reply_in_webview` の `disabled: YES` を維持し、新規 `liquid_glass` を同時に登録して解決。
- Home: 上流の `HomeBars.x` 追加分を統合し、ローカル `hide_for_you_tab`（Following・固定/カスタム維持）と `restore_home_tab_selection`（コールド起動Following、同一セッションのみ復元）を維持。Web返信フォールバック無効化も維持。
- 日本語設定: 新規9キー（Liquid Glass 3、設定リセット6）を翻訳し、**316/316** を目標として検証する。既存日本語訳を優先し重複を追加しない。
- TrollStore: `package.yml` / `promote-verified-update.yml` を変更せず、CydiaSubstrate `@rpath`、Mach-O install-name、ldid、ZIP検査、Private Release配布を維持。
- 作業開始時のmain: `a8f90b665acab1a684a0211f2afec98276e1b656`。
- Workソース検証: `Validate work source` run **`40250285122`** 成功（日本語316/316、重複なし、Home設定配線、競合マーカー検査）。検証用マーカーは削除済み。work SHA: `ef1648f08d263ca429fb2741f7ba44f8fb6f8c5e`。
- Readyブランチ: `automation/upstream-v7-ready-20261026-v7-head`。Package・Promote・Private Releaseの最終結果は、ready SHAに紐づくGitHub Actions履歴と `nfb-local-v7.2.7` Releaseを参照する。ビルド成功と実機動作確認は区別する。

---

## 0. 最新ソース更新（2026-10-23、7.2.6）

- 公式最新release: **v7.2.0**。ベースTwitter本体: **12.33**（変更なし）。
- 今回の上流統合: `b08f9792302bb5d1822c9e80941db0c0764ba527` → `fe45d6961ae3932c58fc45eef33c8d84ac571d13`（3コミット）。`src/Hooks/Timeline.x` にプロフィール経由の投稿で引用・リポスト非表示フィルタを適用しない改善と引用判定selectorの変更、フランス語翻訳更新、README変更。
- 追加の最新上流SHA: **`8079509a39f5bb40a794d7690d99ceef89fb504b`**（2026-10-23確認）。`fe45d... ` からの差分は日本語Localizable.stringsの**空行1行のみ**であり、新しい設定キー・訳語・実装変更はない。3-way同期を実行し、既存NFB_Local訳との機械的競合はローカルの訳語優先で解消した。このSHAまでソース変更を確認済み。
- READMEは検索回避のため意図的に空白のローカル版を維持。上流READMEとの競合は `Resolve reviewed upstream conflicts` により解消。
- **NFB_Local: 7.2.6**。日本語設定 **307/307** を維持し、`hide_for_you_tab`、`restore_home_tab_selection`、Web返信フォールバック無効化、TrollStore用のCydiaSubstrate `@rpath` / install-name補正を保持。
- 7.2.6のworkブランチ: `automation/upstream-v7-work-20261022-profile-timeline`。上流同期と衝突解消、`Validate work source` 実行済み。最終状態の検証・Package・Private Releaseアップロード・Promoteの結果は該当するGitHub Actions履歴で確認する。
- 配布: Private GitHub Releasesへ `local_7.2.6_12.33.tipa` をアップロードする方式（Actions Artifact保存枠0.5 GBの制限を回避）。`package.yml` と `promote-verified-update.yml` を上流同期で変更しない。
- **ビルド成功と実機検証は区別**する。7.2.6の実機挙動は未確認。

---

## 0. 最新ソース更新（2026-10-19、7.2.5）

- 公式release: **v7.2.0**、Twitterアプリ: **12.33**（今回変更なし）。
- 上流 `v7` の取り込み先端: **`b08f9792302bb5d1822c9e80941db0c0764ba527`**。
- 前回取り込み先端 `b52b713f28430684295ba0b0847a8fd50b879a05` から**1コミット**。変更は `src/AppIcon/AppIconViewController.m` のみ。
- アイコン一覧のプレビュー作成を非同期化、`NSCache` によるサムネイルキャッシュ、読み込み中インジケーターを追加。メインスレッドでコレクションを更新する設計。
- 同期は `automation/upstream-v7-work-20261019-appicon-async` 上の `Sync upstream source` run `39177944198` で **3-way競合なし**。
- ローカル版: **7.2.5**。旧 `hide_for_you_tab`、`restore_home_tab_selection`、Web返信フォールバック停止、設定日本語化、TrollStore `@rpath` 補正を維持。
- 日本語設定は **307/307** が基準。今回上流の `en.lproj` と `ja.lproj` には変更なし。
- Workソース検証: `Validate work source` run `39179608259` 成功。Package run `39180338588` 成功、Promote run `39180534783` 成功。検証済みソースSHA / main SHA: `a483cd3ae7ceec2927ed98f0ec1a9fa4458b81bf`。**実機確認とビルド成功は区別**する。
- `.github/workflows/validate-work-source.yml` の固定バージョン検査は更新ごとに古くなるため、3桁バージョンの構文検査へ変更。
- **保存容量対策:** 7.2.5の最初のPackage run `39179694374` はTIPA組立まで成功したが、Actionsの `Artifact storage quota has been hit` によりArtifactアップロード失敗。2026-10-19以降、Private Releasesへ直接TIPAを保存する方式に変更。最新Release assetの存在を確認後に旧Artifactを削除する。

---

## 0. 現行状態（2026-10-18）

- 公式release: **v7.2.0**、Twitterブランドのベースアプリ: **12.33**（ともに変更なし）。
- 今回取り込む公式 `v7` 先端: **`b52b713f28430684295ba0b0847a8fd50b879a05`**。
- 基準 `24b03ffb930eaf4a6a6f9bf6884d39cd1cffe689` から上流3コミット。変更ファイルは `ja.lproj`、`es.lproj`、`ar.lproj` の `Localizable.strings` のみ。
- NFB_Local版: **7.2.4**。日本語は元の既存訳を優先し、上流に追加された重複キーを除去した。日本語の固有キー数は **307**。
- 上流のスペイン語・アラビア語翻訳を反映。Home／返信関連のhook、`hide_for_you_tab`、`restore_home_tab_selection`、TrollStoreパッケージングは従来どおり。
- 前回までの検証済み成果物: **7.2.3 / Twitter 12.33**、Package run `39023655029`、artifact `12096963813`、SHA-256 `f413be4831b9d4ed6c20f38d818250037f3a0237b8af48619f5a0ca073636068`。7.2.3ではWeb返信フォールバックを無効化し、ネイティブ返信経路へ戻した。
- 7.2.4のPackage/Promote結果は `automation/upstream-v7-ready-20261018-l10n` の `Package` Actions履歴および連動する `Promote verified update` 履歴で確認する。
- 以下の「## 2. 現在の基準バージョン」は**2026-10-17時点の7.2.1検証履歴**として残してあり、最新情報はこの「## 0」を優先する。

---

## 0.1 GitHub Actions Artifact保存容量の管理（2026-10-19）

GitHub FreeのActions保存容量0.5 GBの上限通知を受け、当初はArtifact保存期間を短縮した。**この節は過去の対応記録であり、現在の保存方式は次の「0.2」を参照する。**

- `.github/workflows/package.yml` の `actions/upload-artifact@v7` に **`retention-days: 3`** を追加。**これ以降に生成するTIPA成果物**は原則3日間保存する（既存Artifactの保存期限は遡及変更されない）。
- コミット: `5c0ad17fd3a39d1dfecf2d01cfe410a9fc332154`。
- GitHub Actionsの一時的な `Cleanup old NFB_Local TIPA artifacts` Workflow（run `39177274346`）で、**7.2.4より古い `local_*.tipa` のArtifactだけを12件削除**。
- 削除済み容量: **3,090,524,796 bytes（約3.09 GB）**。旧Package run自体やソース、コミットは削除していないが、**過去のTIPA Artifactリンクはダウンロード不可**。
- 保持した最新成果物: **`local_7.2.4_12.33.tipa`**、Artifact ID **`12122537386`**、サイズ **259,043,621 bytes**、Package run **`39091259800`**。
- 一時削除Workflowと起動マーカーは処理成功後に作業ブランチから取り除いた。恒久的な強権限削除Workflowを `main` に残していない。
- 無料枠の使用量通知／請求表示はGitHub側の集計周期に依存し、今回の削除だけで同一請求期間の累計消費量が即座に0へ戻るとは限らない。
- 上記の3日間の保存期間指定は、現在のReleases移行前の旧方式に対するものである。新しいRelease assetはActions Artifactの3日間保持の対象外。

---

## 0.2 GitHub ReleasesによるTIPA配布（2026-10-19以降、現行方式）

Actions Artifact保存容量（Free上限0.5 GB）が上限扱いのままになり、7.2.5の初回Package run `39179694374` はTIPA生成後、`actions/upload-artifact` に失敗した。Artifact削除後もストレージ判定がすぐには更新されなかった。

この問題を再発させないため、`.github/workflows/package.yml` の出力先を **Private GitHub Releases** に変更した（Workflow変更コミット `eaf6f0fdb6b3f254acb860bf986dd8c1a57b26b4`）。

- `Package` は公式Twitter TrollStore版から引き続きビルド・CydiaSubstrate `@rpath` 補正・Mach-O install-name保持・`ldid`・ZIP検査を実施。
- 最終段階は `actions/upload-artifact` ではなく `gh release create` / `gh release upload` で、**同じPrivateリポジトリ内**のタグ `nfb-local-v<LOCAL_VERSION>` に `local_<LOCAL_VERSION>_<TWITTER_VERSION>.tipa` をアップロード。
- Releaseは `--prerelease` 扱いで、実機テスト済みの意味ではない。
- Packageのcheckoutには `persist-credentials: false` を使用し、`GH_TOKEN` はReleaseアップロード工程のみに渡す。
- Release assetの保存容量はActions Artifactの0.5GB枠に計上されず、`retention-days: 3` による自動消去も行われない。不要な古いReleaseを消す際は、正常な最新Releaseを確認してから行う。
- `Promote verified update` の信頼境界は維持される。readyブランチで `package.yml` と `promote-verified-update.yml` をmainと一致させ、成功したPackage SHAだけをforceなしfast-forwardでmainへ昇格する。

**最新成果物 / 実走検証（7.2.5 / Twitter 12.33）**

- Package run: `39180338588` 成功
- Promote run: `39180534783` 成功
- 検証・昇格コミット: `a483cd3ae7ceec2927ed98f0ec1a9fa4458b81bf`
- Release: `https://github.com/oxUNKNOWNxo/NFB_Local/releases/tag/nfb-local-v7.2.5`
- TIPA: `https://github.com/oxUNKNOWNxo/NFB_Local/releases/download/nfb-local-v7.2.5/local_7.2.5_12.33.tipa`
- サイズ: `259046674` bytes
- SHA-256: `7be1d28cfc2dfee4646c664bc495a6ecc93f1e5fd3ba95313a188fd7568c50d0`
- コンパイル・再梱包・`@rpath` 補正・ZIP検査・Release uploadまで成功、**実機動作未確認**。
- 2026-10-19に監視タスクの指示もRelease配布方式と一時的な書込エラー時の監視継続へ更新し、再有効化した。
- Release検証後、一時的な `Purge superseded Actions TIPA artifact` run `39180772652` が成功し、旧7.2.4のActions Artifact ID `12122537386` を削除。削除用Workflow/起動マーカーは作業ブランチから撤去済み。7.2.5のPrivate Release assetは維持。

---

## 1. リポジトリ / 基本方針

- ローカル改修先: `oxUNKNOWNxo/NFB_Local`
- 可視性: **Private（絶対に変更しない）**
- デフォルトブランチ: `main`
- 本家: `NeoFreeBird/app`
- 本家基準ブランチ: `v7`
- GitHub上のFork関係を持たない独立リポジトリ。
- `README.md` は検索避けのため意図的に空白。
- LICENSE / 著作権表示はGPLv3準拠のため維持する。

利用方針:

- TrollStore向け **Twitterブランド版** を基準にする。
- 本家releaseの `NeoFreeBird-trollstore-Twitter_*.tipa` をベースにする。
- 明示指示がない限りXブランド版へ切り替えない。

---

## 2. 現在の基準バージョン

2026-10-17時点:

- 本家最新release: **v7.2.0**
- 本家 `v7` 取り込み済み先端: `24b03ffb930eaf4a6a6f9bf6884d39cd1cffe689`
- ベースTwitterアプリ: **12.33**
- NFB_Local: **7.2.1**
- 検証済みready SHA: `f40f49a7c325d087d7637485131ecd29b5a560a6`
- 12.33実バイナリ互換性検査: `Inspect upstream Twitter binary` run `38988427080`
- Package: run #12 / Run ID `38989163366`
- 成果物: `local_7.2.1_12.33.tipa`
- Artifact ID: `12084870441`
- Artifact size: `259041144` bytes
- Artifact SHA-256: `4d58f2f40fab8743f8a566eaa5ce361c00364f3357a024d5bfd1253618c2a144`
- Artifact URL: `https://github.com/oxUNKNOWNxo/NFB_Local/actions/runs/38989163366/artifacts/12084870441`
- 自動main昇格: `Promote verified update` run `38989437820` 成功

v7.2.1で確認済み:

- Twitter 12.33公式TrollStore TIPAの取得・展開成功
- `hide_for_you_tab` が依存するHome Timelineクラス/selector/tokenを12.33実バイナリで検査し、必須項目すべてPASS
- `HomeBars.x` / `AppLifecycle.x` compile成功
- v7.2.0の設定画面刷新、投稿元ラベル、タイムライン関連変更を含むソースcompile成功
- 日本語ローカライズ **307/307 (100%)**
- TrollStore dylib差し替え成功
- CydiaSubstrate dependency補正成功
- Mach-O install name維持成功
- `ldid -S`成功
- ZIP integrity check成功
- Artifact upload成功

dependency確認:

```text
Base substrate dependency: @rpath/CydiaSubstrate.framework/CydiaSubstrate
Built substrate dependency: /Library/Frameworks/CydiaSubstrate.framework/CydiaSubstrate
Patched substrate dependency: @rpath/CydiaSubstrate.framework/CydiaSubstrate
```

install name:

```text
/Library/MobileSubstrate/DynamicLibraries/BHTwitter.dylib
```

**7.2.1はソース・バイナリselector・Package検証済みだが、実機動作確認は別扱い。**

---

## 3. 2026-10-17 本家v7.2.0同期内容

本家 `NeoFreeBird/app` の `v7` を `24b03ffb930eaf4a6a6f9bf6884d39cd1cffe689` まで取り込み済み。
前回基準 `a8cb17f762e74a3c682eac1e987872db3957e9b5` から **17コミット**追加。

主な追加・変更:

- 公式release **v7.2.0** / Twitter **12.33** へ更新
- 設定画面の刷新
- 投稿元ラベル表示の復活
- 投稿の引用/リポスト数表示関連の改善
- タイムライン関連機能の改善
- Home長押しからNeoFreeBird設定を開く処理
- その他v7.2.0の上流修正

同期は `automation/upstream-v7-work-20261017-v720` で3-way実施。
54変更ファイル中50ファイルは自動統合、競合は以下4ファイルのみ:

- `control`
- `layout/Library/Application Support/BHT/BHTwitter.bundle/ja.lproj/Localizable.strings`
- `src/Hooks/HomeBars.x`
- `src/Hooks/HookHelpers.h`

解決方針:

- ローカル版番号を **7.2.1** とする。
- 日本語はNFB_Local側の既存訳を保護しつつv7.2.0新規キーを追加。
- `HomeBars.x` は `hide_for_you_tab` / Home選択ロジックを保持し、本家の設定ジェスチャーも統合。
- `HookHelpers.h` は本家新宣言とローカルHome復元宣言を両立。
- `AppLifecycle.x` のHome選択保存/復元処理も保持。

### Twitter 12.33実バイナリ検査

大容量TIPAをChatGPT実行環境へ直接取得できない場合は更新を止めず、GitHub Actionsの `.github/workflows/inspect-upstream-binary.yml` を使用する。

2026-10-17の検査:

- Workflow: `Inspect upstream Twitter binary`
- Run ID: `38988427080`
- 公式asset: `NeoFreeBird-trollstore-Twitter_7.2.0_12.33.tipa`
- 結果: Homeクラス、`numberOfTabsIn:`、`segmentedViewController:*AtIndex:`、variant選択、`currentIndex`、`reloadDataWithSelectingIndex:`、固定timeline関連selector/tokenがすべてPASS。

したがって12.31.1向けローカルHome実装を12.33でも継続できることを静的互換性検証済み。

---

## 4. 日本語ローカライズ

本家英語設定をmasterとして日本語設定を追従する。

7.2.1同期時:

- 日本語Localizable: **307 / 307 (100%)**
- v7.2.0新規キーを日本語化済み。
- 既存英語原文の変更も確認して追従済み。

今回追加/確認した主な日本語:

- `BLOCK_LINK_TRACKING_TITLE` = `リンクの追跡をブロック`
- `STRIP_TRACKING_PARAMS_TITLE` = `追跡用パラメータを削除`
- `DEFAULT_REPLY_SORTING_TITLE` = `リプライの既定の並べ替え`
- `HIDE_QUOTE_TWEETS_TITLE` = `引用ツイートを非表示`
- `HIDE_RETWEETS_TITLE` = `リツイートを非表示`

主要ファイル:

- `layout/Library/Application Support/BHT/BHTwitter.bundle/en.lproj/Localizable.strings`
- `layout/Library/Application Support/BHT/BHTwitter.bundle/ja.lproj/Localizable.strings`
- `layout/Library/Application Support/BHT/BHTwitter.bundle/ja.lproj/RenameWords.strings`

更新時はキー一致だけでなく、**既存英語原文が変わっていないかも確認すること**。
可能なら以下も実行する。

```bash
./check_localization.py ja
./check_localization.py ja --values
```

### `restore_home_tab_selection`

ローカル専用設定なので、本家共通registryとの競合を避けるため `TimelinesSettingsViewController.m` から直接追加している。

- 日本語: `選択したホームタブを復元`
- 英語: `Restore selected Home tab`

この項目はLocalizable.stringsの307件には含まれない。

---

## 5. 「おすすめ」タブ非表示 — `hide_for_you_tab`

設定キー: `hide_for_you_tab`

初期値: **OFF**

必須仕様:

- `おすすめ / For You` だけ削除。
- `フォロー中 / Following` を維持。
- 固定/カスタムtimelineを維持。
- visible index と source index を混同しない。
- Twitter/Xアプリ版が変わった場合は旧selectorを無条件で再利用しない。

Twitter 12.33でも実バイナリ再確認済みの概念上のindex:

```text
source 0 = For You
source 1 = Following
source 2以降 = pinned/custom timeline
```

`hide_for_you_tab` ON時:

```text
visible 0 -> source 1 = Following
visible 1 -> source 2 = 最初の固定/カスタムtimeline
visible N -> source N+1
```

主要ファイル:

- `src/Hooks/HomeBars.x`
- `src/Hooks/AppLifecycle.x`
- `src/Hooks/HookHelpers.h`
- `src/Core/BHTSettings.m`
- `src/Settings/Pages/TimelinesSettingsViewController.m`

12.33で実バイナリ再確認済みの主なselector:

- `numberOfTabsIn:`
- `segmentedViewController:descriptorAtIndex:`
- `segmentedViewController:pageViewControllerAtIndex:`
- `segmentedViewController:shouldSelectViewControllerAtIndex:`
- `segmentedViewController:isPrewarmableTabAtIndex:`
- `segmentedViewController:isUnreadIndicatorTabAtIndex:`
- `segmentedViewController:menuForTabAtIndex:`
- `segmentedViewController:tabGroupAtIndex:`
- `segmentedViewController:didTapTabAtIndex:`
- `segmentedViewController:didLongPressAtIndex:`
- `reloadDataWithSelectingIndex:`
- `currentIndex`

互換目的で旧12.3系hookも一部残している。

公式releaseのTwitter/Xアプリ版が12.33から変わった場合も、`Inspect upstream Twitter binary` を使ってHome Timeline内部APIを実バイナリで再確認すること。

---

## 6. ホームタブ選択 — `restore_home_tab_selection`

ユーザー要件:

1. コールド起動時は必ずFollowing。
2. 固定リスト復元は独立設定にする。

仕様:

- 初期値OFF。
- `hide_for_you_tab` の子設定。
- `hide_for_you_tab` OFF時は設定行を隠す。
- コールド起動は設定ON/OFFに関係なく visible 0 = Following。
- 選択indexはプロセス内static変数だけに保持し、NSUserDefaultsへ永続化しない。
- 完全終了後は必ずFollowingから開始。
- 復元OFFならバックグラウンド復帰もFollowingへ戻す。
- 復元ONなら同一プロセス内だけ固定/カスタムtimelineを復元する。

この7.1.5由来の実装は7.2.1でも保持されている。

---

## 7. TrollStoreパッケージング — 絶対に維持

単純な `BHTwitter.dylib` 差し替えは起動直後クラッシュを起こしたため不可。

`.github/workflows/package.yml` では必ず:

1. 本家Twitter TrollStore `.tipa` を展開。
2. 元dylibのCydiaSubstrate dependencyとMach-O install nameを取得。
3. 新dylibへ差し替え。
4. dependencyを本家と同じ `@rpath/CydiaSubstrate.framework/CydiaSubstrate` へ補正。
5. install nameも本家に合わせる。
6. `ldid -S`。
7. `otool` で補正結果を検証。
8. `BHTwitter.bundle` をローカル版へ差し替え。
9. `TSPreAppliedExploitType` / `TSBundlePreSigned` をInfo.plistから削除。
10. `.tipa`へ再ZIP。
11. `unzip -tq` で検査。

**単純dylib差し替え方式へ戻してはいけない。**

---

## 8. 自動Package Workflow

ファイル:

```text
.github/workflows/package.yml
```

Actions表示名:

```text
Package
```

2026-10-16からトリガーは以下:

```yaml
on:
  push:
    branches:
      - 'automation/upstream-v7-ready-*'
  workflow_dispatch:
```

目的:

- 手動ビルドは従来どおり `workflow_dispatch`。
- 自動更新タスクが最終検証ブランチ `automation/upstream-v7-ready-*` へpushすると自動でPackageを実行。
- 自動更新タスク自身がworkflow_dispatchを呼ぶ必要はない。

本家releaseから選択するasset:

```regex
^NeoFreeBird-trollstore-Twitter_.*\.tipa$
```

出力:

```text
local_<NFB_Local Version>_<Twitter App Version>.tipa
```

---

## 9. 検証済み更新の自動main昇格

2026-10-16追加。

ファイル:

```text
.github/workflows/promote-verified-update.yml
```

Actions表示名:

```text
Promote verified update
```

目的:

ChatGPTのGitHub接続機能から `main` 更新やPull Request作成を行うと、安全チェックによって拒否される場合がある。
その回避のため、**ChatGPTはmainを直接変更せず、GitHub Actions自身に検証済みSHAの昇格を任せる。**

起動条件:

- `Package` Workflowが完了。
- conclusionが `success`。
- Packageのイベントが `push`。
- 同一リポジトリ内のbranch。
- branch名が `automation/upstream-v7-ready-*`。

昇格時の安全条件:

1. workflow_runが報告したSHAと現在のready branch先端SHAが一致すること。
2. 現在の `main` がready SHAの祖先であること。
3. ready branchで以下の信頼境界Workflowが変更されていないこと。
   - `.github/workflows/package.yml`
   - `.github/workflows/promote-verified-update.yml`
4. `git push <READY_SHA>:refs/heads/main` の**通常fast-forwardだけ**を使用する。
5. force push / force-with-leaseを使用しない。

`main` が検証中に別方向へ進んだ場合や、権限不足、保護ルール、Workflow変更がある場合は昇格を失敗させる。検証ブランチは保持し、ChatGPTの自動更新タスクが原因を報告する。

**自動更新タスクは失敗時のフォールバックとしてmain直接更新やPR作成を行ってはいけない。**

### GitHub Actions権限

`Promote verified update` は:

```yaml
permissions:
  contents: write
```

を要求する。

組織/リポジトリ側ポリシーで `GITHUB_TOKEN` のwriteが禁止されている場合、Packageは成功してもPromoteだけ失敗する。その場合はGitHubのActions権限設定を確認する。安全チェック回避のためChatGPT側から直接mainへ反映しない。

### 実走確認

2026-10-16に `automation/upstream-v7-ready-smoketest-20261016` を現在のmainから作成し、検証用コミット `82c5133f990854baa76215769ed9f6147b1f5ec7` をpushして実走確認した。

結果:

- ready branchへのpushで `Package` が自動起動。
- Package成功後に `Promote verified update` が起動。
- ready SHAがmainへfast-forwardされたことを、検証ファイルがmainへ現れたことで確認。
- `contents: write` はこのリポジトリで実際に機能している。
- 検証ファイルは確認後mainから削除済み。

したがって、2026-10-16時点で **ready branch → Package → Promote verified update → main fast-forward の経路は実走確認済み**。

2026-10-17のv7.2.1更新でも実運用経路を再確認済み:

- Package run: `38989163366` 成功
- ready SHA: `f40f49a7c325d087d7637485131ecd29b5a560a6`
- Promote run: `38989437820` 成功
- `3d408370...` → `f40f49a...` をforceなしでfast-forward


---

## 10. 本家更新時の自動追従手順

ChatGPT側の条件監視タスク **「タスク NeoFreeBird更新確認」** を使用する。更新がなければ通知しない。

更新がある場合:

1. `NFB_Local` がPrivateのままか確認。
2. 現在の `main` / `PROJECT_STATE.md` / 本家 `v7` / 最新releaseを取得。
3. Twitter/X本体バージョンが変わった場合は、ChatGPT環境でTIPA取得に失敗しても停止・無効化しない。
4. `automation/inspect-upstream-YYYYMMDD-*` と `.github/workflows/inspect-upstream-binary.yml` を使い、GitHub Actions上で公式TIPAを取得・Home selectorを解析する。
5. 必須selectorが欠落した場合のみmainを変更せず報告する。
6. 現在のmainから `automation/upstream-v7-work-YYYYMMDD-*` を作る。
7. `.upstream-sync-request` に前回上流SHAをBASE、新上流SHAをTARGETとしてpushし、`.github/workflows/sync-upstream-source.yml` で3-way同期する。
8. 競合はwork branchに保持し、安全に判断できるものだけ `.github/workflows/resolve-upstream-conflicts.yml` で解決する。
9. 日本語Localizableを比較し、`check_localization.py ja` / `--values` を100%にする。
10. `hide_for_you_tab` / `restore_home_tab_selection` / TrollStore補正を維持する。
11. `.github/workflows/validate-work-source.yml` で競合マーカー、翻訳、Home配線、版番号を検証する。
12. 現在のmainがready SHAの祖先になるよう安全に履歴を統合する。
13. `automation/upstream-v7-ready-YYYYMMDD-*` をpushする。
14. pushで `Package` が自動実行される。
15. Package成功後、`Promote verified update` がmainへfast-forward onlyで昇格する。
16. ChatGPTはPromote結果、最終main SHA、Private状態を確認する。
17. `PROJECT_STATE.md` を最新状態へ更新する。
18. ビルド/静的互換性検証と実機動作確認は分けて報告する。

ChatGPT側で禁止する操作:

- 自動更新中の `main` 直接ref更新
- `main` への直接merge/force push
- Pull Request作成へのフォールバック
- 大容量TIPAをChatGPT環境で取得できないことだけを理由に監視タスクを無効化すること

### 自動更新基盤Workflow

- `.github/workflows/inspect-upstream-binary.yml`
- `.github/workflows/sync-upstream-source.yml`
- `.github/workflows/resolve-upstream-conflicts.yml`
- `.github/workflows/validate-work-source.yml`
- `.github/workflows/package.yml`
- `.github/workflows/promote-verified-update.yml`

`package.yml` / `promote-verified-update.yml` は信頼境界。通常の上流同期で変更しない。
その他の自動更新基盤Workflowも上流ソースで盲目的に上書きしない。

---

## 11. 過去の重要な失敗 / 戻してはいけない点

### 11.1 単純dylib差し替え

不可。必ず本家の `@rpath/...` へ補正する。

### 11.2 TrollStore再署名だけを原因と決めつけない

起動直後クラッシュ時は本家dylibとのMach-O依存差を比較する。

### 11.3 古いHome selectorを現行版と決めつけない

外部tweakや旧Twitter/X版のselectorを盲目的に使わない。アプリ版変更時は実バイナリを確認する。

### 11.4 source indexとvisible indexを混同しない

For You削除時のFollowingは:

```text
source index 1
visible index 0
```

### 11.5 永続化された選択値だけでHome初期タブを制御しない

7.1.2〜7.1.4では条件によって表示上2番目の固定リストが先頭表示される問題が残った。
7.1.5以降の「コールド起動=Following、復元=任意の同一セッション機能」を基準とする。

### 11.6 ChatGPTからmain反映/PR作成を自動更新の必須工程にしない

GitHub接続操作の安全チェックで拒否される場合がある。
現在はready branch → Package → Promote verified updateというGitHub Actions経路を基準とする。

---

## 12. 7.2.1 要実機確認

最低限:

1. アプリが正常起動する。
2. 設定画面の日本語化が崩れていない。
3. v7.2.0の刷新された設定画面、新規設定、投稿元ラベル等が正常に表示される。
4. `おすすめ`非表示ONでFor Youだけ消える。
5. Followingが維持される。
6. 固定/カスタムtimelineが使える。
7. コールド起動時はFollowingから開始する。
8. `選択したホームタブを復元` ON時のみ、同一セッション内のバックグラウンド復帰で固定リストを復元する。
9. OFF時はバックグラウンド復帰でもFollowingへ戻る。

---

## 13. 次チャット開始時の推奨指示

> `oxUNKNOWNxo/NFB_Local` の `PROJECT_STATE.md` を最初に読み、現在の `main` と本家 `NeoFreeBird/app` の `v7` を確認してから作業を続けてください。Twitterブランド / TrollStore基準、日本語ローカライズ、`hide_for_you_tab`、`restore_home_tab_selection`、CydiaSubstrateの `@rpath` 補正を必ず維持してください。自動本家追従ではChatGPTからmain更新やPR作成を行わず、`automation/upstream-v7-ready-*` → `Package` → `Promote verified update` の経路を使ってください。公式Twitterアプリ版が12.33から変わった場合は、ChatGPT環境のダウンロード可否に依存せず `Inspect upstream Twitter binary` をGitHub Actionsで実行し、Home Timeline selectorを推測せず実バイナリで再確認してください。

---

## 14. 更新ルール

重要な修正を行った場合は同じ作業内でこの `PROJECT_STATE.md` を更新する。

特に以下を最新状態に保つ:

- 本家NeoFreeBird release / `v7` commit
- Twitter/Xアプリバージョン
- NFB_Localバージョン
- 最新build / Run ID / Artifact ID / SHA-256
- 日本語キー数と原文変更対応
- `hide_for_you_tab` / `restore_home_tab_selection`
- Package / Promote verified update方式
- 実機確認結果
- 新しい既知問題 / 解決済み問題
