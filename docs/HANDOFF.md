# 引き継ぎ(会話をクリアしたあと、ここから再開する)

*最終更新: 2026-11-22 / このファイルは「今どこまで進んだか」と「次に何をするか」と「手順」。**判断の理由は `docs/spec.md`**、**何をどの順で入れるかは `docs/plan.md`**(今は §10)。日付ごとの過去の状態は `docs/history/handoff-log.md`。*

---

## 現在地(2026-12-05)

| 項目 | 状態 |
| --- | --- |
| 公開中 | **1.0.5(ビルド40)。**2026-11-27 に提出、12-05 に配信中を確認。ウィジェットでチェックしたらその日の通知を止める直し |
| ストア(年始) | 推薦は提出済み(12/26〜1/10)。**App 内イベント「1月1日から、66日」は承認済み(12/05 に確認)→ ASC の画面で推薦に添付する。**カスタムページ(新年・朝、英日)は **12/06 に承認を確認**。1/1 に新年のページのプロモーションテキストを差し替える |
| main | 1.0.5 と年始のストアの作業まで入っている(PR #19・#20 を 2026-11-27 にマージ) |
| 目標 | 2週間使い続ける人を30人(plan §10)。**12/08 に ASC で確認(11/7〜12/6 の30日):**初回ダウンロード15・再ダウンロード2・ストアの表示1,370・プロダクトページの閲覧60・コンバージョン率1.44%。日ごとの内訳と流入元は、数が少なすぎて Apple が伏せている(見えたのは 11/13 と 11/21 の各1件だけ)。リテンションは「十分なデータがありません」。カスタムページと App 内イベントの数字はまだ出ていない(12/06 承認、データは2日遅れ)。TikTok からの流入は見分けられない |
| 次の山 | **発信してダウンロードしてもらう(TikTok に絞る。Instagram は見送り)。**写真の投稿は届かず、動画は約90人に届いた。絵のアニメ(`tools/video/anim/`)が一番反応がいい。11/22 に ep. 2(休みの日)を出した。経緯と数字は `docs/marketing/tiktok.md` |
| 次にやること | ⓪ ウィジェットの通知の直しは 1.0.5 として 11/27 に審査に出した。通ったら公開を確かめる。新しい TikTok「POV: my habit app told me to delete it.」(手描き・印刷風、`tools/video/anim/grad-riso.html`)を 11/28 15時ごろにその場で出す(予約しない)。① **ep. 3 の数字を見る**(11/24 10:00 JST に予約投稿。アメリカの夜に合わせた初めての投稿。地域の割合を ep. 2 の日本 85.5% と比べる)② 12/4 締め切りの「おすすめ」への推薦の文(`app/scripts/asc/nomination.js`)③ サブスク3商品の説明の変更が審査に回っているか ASC の画面で確かめる(API では提出準備中のまま)。※開発者本人用に tier1 の「1年無料」オファーコード(`developer-own-use`、日本のみ)を ASC に作った。コードはリポジトリに書かない③ 1.0.4 は公開済み(11/23)。行き渡ったら GitHub のリポジトリを非公開にする(本人判断)。サブスク3商品の説明(「言葉を4つ以上持てます」)は審査を通った(11/27 に確認) |
| EAS | 11月はビルド38・39 まで使用(残りは expo.dev で確かめる)。この Mac でシミュレーター向けにビルドできるので、確認はそちらで(手順の節) |

### 1.0.3 で入ったもの(plan §10)

炭の見た目と太いゴシック / オンボーディング5画面(入口 → やること → 言葉 → 封 → 通知)/「もう要らない」ボタンをやめて「卒業証書を見る」「サブスクを解約する」/ 言葉は3つまで無料で日替わり / 名前・時刻の変更では数え直さない / チェックの手応え(振動。`app/modules/katsu-haptics`)と日数の動き / ウィジェット(チェックもできる)/ 通知の「やった」「10分後にもう一度」/ アイコン長押し / 1日目を先にできる / 英語の Your KATSU に喝の説明

### 発信の状態(2026-11-17 夜)

- **方針は `docs/marketing/tiktok.md` §1「1本目の失敗から決め直したこと」が最新**
- **TikTok は英語の `@katsuhabit` 1つ。**公開中の投稿は3本(すべて写真2枚、曲「Imagine in the Forrest」、宣伝の表示「あなたのブランド」)
  - 11/16 21:37 見本1(比較: よくある通知 vs 自分の言葉)
  - 11/17 20:35 見本2(仕組み: 書いた言葉 → サボると届く)
  - 11/17 21:28 R1(靴の写真「i'll run tomorrow」→ 比較)
  - 最初の2本(伝わらなかった版)は「自分のみ」
- **11/19 に R2 を動画(mp4・6秒)で投稿**して、「パソコンからの写真モード」が原因かを切り分け中。投稿の前に TikTok の「コンテンツの簡易チェック」(おすすめに載る対象か)をオンにした → **違反なし**。中身は原因ではなさそう
- **再生はまだほぼ0(11/19 時点で、写真の3本は2〜3日たっても0)。**違反の通知も「おすすめの対象外」の表示も無い(パソコン版で確認)。アカウントの状態のページはスマホのアプリにしか無く、見つからなかった。**11/18 夜に3本の数字を見る。**それでも0なら TikTok Studio の「フィードバック」から問い合わせる
  - ⚠ 自分で開いた分は再生数に入らず再生時間にだけ入ることがある。再生時間だけで「見られた」と判断しない
- 投稿の素材: 見本は `~/katsu-video/mock/`(HTML を Chrome で 1080×1920 に描く。`base.css`)。未投稿: R2(靴・仕組み)、H2(ノート・1枚目の文だけ変えた比較)
- 投稿はパソコンの TikTok Studio(写真タブ)から出せる。宣伝の表示を付けた投稿は、パソコンからは消せない・変えられない
- 自己紹介: いまは「The voice that brings you back. iPhone app: search "KATSU habit"」。LP の住所も入れた文(`... Search "KATSU habit" · katsu-habit.pages.dev`)にしたいが、続けて保存すると受け付けられなかった。時間をあけて入れ直す
- プロフィールのリンクは、フォロワー1,000人を超えてから
- **LP は公開中: https://katsu-habit.pages.dev/**(英語のブラウザでは `/en/` に送る)。上げ直しは Cloudflare の katsu-habit →「Create deployment」に `lp/` の zip

### 1.0.4 の状態(2026-11-17)

- ビルド 38 を EAS で作り、TestFlight への送信を予約した(11月の EAS は残り11回)
- **本人が TestFlight で確かめる5つ:** 課金画面の特商法のリンク(日本語のみ)/ プライバシーポリシーが `katsu-habit.pages.dev` で開く / ロック中の言葉のシート / 通知オフの Today の言葉が日替わり / ふだんの使い方
- 確認が済んだら: ASC に 1.0.4 を作る → 文面を流し込む → **プライバシーポリシー URL を新しい住所に** → 日本語のマーケティング URL を特商法のページに → 検索結果とヘッダの画像 → 審査に出す。ASC のスクリプトには Issuer ID が要る(本人に聞く)
- **TestFlight で見つかったこと:** アイコン長押しの項目の絵が「?」になる(組み込みの絵 'task' が iOS 26 で出ない)。`symbol:checkmark.circle` に直してこのブランチにコミット済み(50a5288)。**ビルド 38 には入っていない。**本人の確認がひととおり済んだら、ほかの直しとまとめて main にマージ → 1回だけビルドし直す(ビルド 39)
- main には 1.0.4 のコードまで入っている。このブランチの後半(docs と上の修正)は未マージ

### 次の版(1.0.4)でやること

急がない。**発信の反応を見て直す所が出たら、まとめて出す**(本人判断 2026-11-15)。

1. (済み)`app/app.json` の版を 1.0.4 に上げた
2. (済み)課金画面に「特定商取引法に基づく表記」のリンク(日本語のときだけ)は main に入っている。まだどのビルドにも入っていない
3. (済み 2026-11-15)`bash tools/sim/build.sh` で入れて、課金画面のリンクを確かめた(日本語で出る・英語で出ない)
4. EAS でビルド → TestFlight → 本人が実機で確認
5. ASC に 1.0.4 を作る → **日本語ページの「マーケティング URL」に https://katsu-habit.pages.dev/tokushoho/**
   - あわせて **ASC の「プライバシーポリシー URL」を https://katsu-habit.pages.dev/privacy/ に変える**(英日とも。アプリの `PRIVACY_URL` と同じにする)
   - 法務の2ページは 2026-11-16 に Cloudflare(`lp/privacy/`・`lp/tokushoho/`)へ移した。**1.0.4 が公開されて行き渡ったら、GitHub のリポジトリを非公開にする**(本人判断)。それまでは旧ページ `docs/privacy/`・`docs/tokushoho/` も残し、内容を変えるときは両方直す
6. **サブスクの商品の説明**を「言葉を4つ以上持てます」に(`docs/asc-listing.md`。1.0.3 では入れなかった)
7. **検索結果とヘッダの画像**を一緒に出す(`~/Desktop/katsu-search/`、作り方は `tools/compose-search-result.swift` / `tools/compose-header.swift`。本人OK済み)。ASC のプレビューで見え方を確かめてから
8. 新機能の欄を書く(⚠「✓」は使えない。下書きは `docs/asc-listing.md` の 1.0.4 の節。直したものが増えたら足す)→ 審査に出す

### 版と関係なくやること

- **2027年4月までに Xcode 27(iOS 27 SDK)でビルドする。**ビルド39 の提出で Apple から ITMS-90725 の警告が来た(2026-11-22。iOS 26.5 SDK でビルドされている)。今は警告だけで提出できる。EAS のビルド環境と Expo SDK が Xcode 27 に対応したら、その版でビルドし直す。**本番のビルドは EAS のクラウドなので、この Mac の Xcode は関係ない。**Expo SDK を上げる必要が出るかもしれない(2027年1〜2月に着手すれば余裕)。⚠ この Mac(MacBook Pro 13インチ 2018、Intel)はおそらく macOS 26 に上げられず、Xcode 27 も入らない見込み。シミュレーターの作業(`tools/sim/build.sh`・スクショ)は Xcode 26 のまま続けられる

- **カスタムページ(朝・新年)を ASC に作った(2026-11-27、審査は未提出)。**`node app/scripts/asc/custom-pages.js` で、`newyear-2027` と `morning-routine` を英日で作り、スクショ3枚(1枚目は本体の通知の画面)とキーワードを付けた。**審査の提出(`de65b84b…`)に2ページとも入れてあるが、まだ送れていない。**同時に審査に出せるのは iOS で2つまで(1.0.5 と App 内イベントが審査中)。どちらかが終わったら、その提出を `submitted: true` にする(PATCH /v1/reviewSubmissions/{id})。⚠ 新年のページのプロモーションテキストは1月1日に「1月以降」の文へ差し替える(`docs/aso/custom-product-pages.md` §3-F)
- ~~推薦の説明を新しい文に差し替える~~ → **2026-11-27 に提出した**(「KATSU — Start a habit on January 1」、載せてほしい時期 12/26〜1/10)。App 内イベントが承認されたら、ASC の画面で推薦に添付する
- ~~App 内イベント「1月1日から、66日」を審査に出す~~ → **2026-11-27 に出した**(ストアに予告が出るのは 12/19 から)。承認されたら、ASC の画面で推薦に添付する
- EU のトレーダー(事業者)の設定が済んでいるか確かめる(デジタルサービス法。未確認)

### 既知の問題(直していない)

- **ウィジェットでチェックしても、アプリを開くまで、その日のその項目の通知が鳴る。**→ **1.0.5 で直した(2026-11-27、実機で未確認)。**`app/plugins/with-widget-cancels-notifications.js` が prebuild の前に expo-widgets の `AppIntent.swift` へ書き足し、ボタンの処理の最後で、押した項目の表示の日の通知(予約中・「もう一度」・届いている分)を消す。⚠ ウィジェット側のプロセスからアプリの通知の予約を消せるかは実機で確かめる(TestFlight)。⚠ expo-widgets を上げたら書き足す場所が変わっていないか確かめる(見つからなければ prebuild が止まる)
- 時差のある場所へ移動した直後は、アプリを開くまで元の時間帯の時刻で鳴る(予約が絶対時刻のため)
- **振動の強さと起動の時間は、実機で数字としては確かめていない**(本人は「完了で良さそう」)。シミュレーターでは起動に約10秒かかった
- **実データでの卒業は誰も見ていない。**見た目は撮影用の状態で確認済み
- lint は既存の2件が残る(`paywall.tsx` の effect と、テンプレート由来の `use-color-scheme.web.ts:11`)

### 手元にある素材(リポジトリの外)

| 場所 | 中身 |
| --- | --- |
| `~/Desktop/katsu-shots-1.0.3/{en,ja}/` | ストアのスクショ 01〜05(ASC に上げたもの。`_一覧.jpg` で全部見られる) |
| `~/Desktop/katsu-cpp-1.0.3/` | カスタムページ(朝・新年)× 英日 × 02・03 |
| `~/Desktop/katsu-search/` | 検索結果(3:2)とヘッダ(21:9)の画像、英日 |
| `~/Desktop/katsu-sumi/` | 炭の見た目を決めたときの見本とアイコン案 |
| `~/katsu-demo/` | Devpost 用のデモ動画の素材と編集スクリプト(9月) |

---

## 手順

### 作業の場所

`main` を直接触らない。機能ごとにブランチを切ってマージする(CLAUDE.md)。リポジトリは公開なので、push の前に秘密の情報(ASC の鍵の ID、`.p8`、`sk_` など)が混ざっていないかを確かめる。

### 確認(ビルド前に必ず)

```sh
cd app
npx tsc --noEmit          # 0件であること
npm run test:graduation   # 卒業判定 42件。TZ=America/New_York でも回す
npm run test:storage      # 保存レイヤ 32件(同時書き込み・分母・言葉の関門・ウィジェットの押した日)。TZ=America/New_York でも回す
npm run lint:safe         # 既知の2件だけであること
```

### ビルドと TestFlight

```sh
cd app
npx eas-cli build -p ios --profile production --auto-submit --non-interactive --no-wait
node scripts/asc-builds.js 20   # 処理状況。VALID になれば TestFlight に出る
```

⚠ `app.json` の `version` を上げてからビルドする(ビルド番号は EAS 側で自動で増える)。

### この Mac でシミュレーター向けにビルドする(EAS の回数を使わない)

2026-11-03 からできるようになった。**確認と撮影はこちらで済ませ、EAS は提出用だけに使う。**

```sh
bash tools/sim/build.sh          # ビルド(初回30分ほど)→ 署名し直し → シミュレーターに入れ直す
bash tools/sim/build.sh --pods   # ネイティブの部品(modules/ など)を足したとき
```

- CocoaPods は Homebrew の Ruby で `~/.katsu-gems` に入れてある(`brew install cocoapods` はこの Mac だとソースからの組み立てになり何時間もかかるので使わない)
- `app/ios` が無いときは先に `cd app && EXPO_NO_CAPABILITY_SYNC=1 npx expo prebuild --platform ios --clean --no-install` してから `--pods` で
- ⚠ Xcode 26.3 だと `expo-modules-jsi` の `abs(milliseconds)` が「曖昧」で止まる。スクリプトがビルドの間だけ `Swift.abs` に書き換えて、終わったら戻す(EAS では起きない)
- 撮影用の仕組み(`-katsuDevSeed` など)が入った版になる。App Store 版とは別物
- App Group を使うため、entitlements 付きで署名し直している。ただしシミュレーターでは App Group の保存先がアプリ自身のものになり、ウィジェットとは共有されない(ウィジェットの押下は `defaults import` で書いて確かめた)
- ⚠ 振動は鳴らない。ロック・タップは私(Claude)からはできないので、本人に頼む

### 撮影用の状態と画面(確認のダイアログが出ない)

```sh
xcrun simctl launch <UDID> com.kisshi.gradhabit -katsuDevSeed progress -AppleLanguages "(en)" -AppleLocale en_US
xcrun simctl io <UDID> screenshot today.png
```

- **状態** `-katsuDevSeed`: `graduation` / `progress` / `milestone-1` / `milestone-7` / `milestone-33` / `milestone-50` / `restart`(`src/dev/demo-seed.ts`)。起動のたびに差し替え直す。言葉はすでに入っていれば残る(言語を変えるときは消す)
- **ルーティンの組** `-katsuDevTheme`: `default` / `morning` / `workout` / `sleep` / `study` / `phone`
- **画面** `-katsuDevScreen`(`src/dev/dev-screen.tsx`): `onboarding:intro|routine|words|seal|notifications` / `katsu` / `routines` / `paywall` / `paywall:jp`(ASC の日本の名前と値段)/ `share-milestone` / `share-words`
- 以前は EAS の `screenshots` プロファイルで作っていた。今は `tools/sim/build.sh` で同じものが作れる

### 卒業画面を出す

`tools/sim/build.sh` で入れた版で、`-katsuDevSeed graduation` を付けて起動する(上の節)。66日分の記録が入り、卒業画面が開く。**本番バンドルには入らない。**以前の、開発ビルドと Metro を使うやり方は `docs/history/handoff-log.md` にある。

### TikTok の動画を作る

素材と仕上がりはリポジトリの外の `~/katsu-video/`(raw / cuts / out)。詳しくは `docs/marketing/tiktok.md` §3。

```sh
bash tools/video/record.sh ~/katsu-video/raw/today-ja.mov --seed progress --lang ja [-t 秒]   # シミュレーターを撮る
python3 tools/video/cut.py ~/katsu-video/cuts/D01-ja.cut -o ~/katsu-video/out/D01-ja.mp4 --preview  # 台本から 1080x1920 を組む
```

- 炭の地・生成りの字・ヒラギノ角ゴ W8 は `cut.py` が付ける。台本の書き方は `cut.py` の先頭のコメント
- ロック画面の通知・ウィジェット・アイコン長押しは実機で撮って AirDrop で `raw/` へ
- スマホから頼むときは、Mac の Claude Code で `/remote-control`(Mac は起こしておく)

### ストア用スクリーンショットを作る

1290x2796(6.7インチ)。炭より一段暗い地に見出し、その下に画面。並びと見出しは `docs/asc-listing.md` の「スクリーンショット」。

```sh
bash tools/sim/shoot-store.sh ~/Desktop/raw      # 元の画面を英日 × 8つ撮る(先に一度、アプリの中で通知を許可しておく)
swift tools/compose-screenshot.swift <入力.png> <出力.png> "1行目" "2行目" [x y w h]   # 長い行は自動で縮む
swift tools/contact-sheet.swift <一覧.jpg> <画像>...                                     # 並べて確かめる
```

- **ロック画面の通知(01)**: シミュレーターの言語を変えて(`xcrun simctl spawn <UDID> defaults write -g AppleLanguages -array ja en` → 再起動)、本人に ⌘L でロックしてもらい、`xcrun simctl push <UDID> com.kisshi.gradhabit push.json`(`{"aps":{"alert":{"title":"…","body":"…"}}}`)で通知を出して撮る。⚠ 時刻を 9:41 に固定したままだとロック画面の日付が作り物になる(`status_bar clear` してからロックし直す)。⚠ 起動し直した直後は壁紙が乱れることがある
- 仕上げたら一度 JPEG を経由して PNG に戻し、透明の情報を消す(ASC が透明を嫌う)
- **検索結果とヘッダの画像**: `swift tools/compose-search-result.swift` / `swift tools/compose-header.swift`(引数はファイルの先頭のコメント)。Apple の安全な範囲に収める
- **アイコンの色を変える**: `swift tools/recolor-image.swift`

### App Store Connect(すべて API。画面操作は不要)

```sh
cd app
node scripts/asc/create-version.js <ビルド番号>   # app.json の版を作ってビルドを紐づける(版は app.json から読む)
node scripts/asc/push-copy.js            # docs/asc-listing.md の文面を流し込む
node scripts/asc/upload-screenshots.js <画像のフォルダ> [--dry-run]   # <フォルダ>/en と /ja の5枚を、言語ごとにまるごと入れ替える
node scripts/asc/submit.js --check       # 状態を見るだけ
node scripts/asc/submit.js               # 審査に出す
```

⚠ これらは `docs/asc-listing.md` を唯一の原本として読む。**ASC の画面で直接文言を変えると、次に流し込んだときに上書きされる。**

⚠ ASC の JWT は**有効期限20分まで**。それより長いと 401 になる。

⚠ 新機能の欄に「✓」の記号は使えない(ASC が拒否する)。

⚠ 鍵の値はリポジトリに書かない。渡し方は Claude のメモ(`asc-api-key`)にある。

---

## 環境変数(値はリポジトリに置かない。名前だけ)

| 名前 | 何に使うか |
| --- | --- |
| `ASC_KEY_ID` / `ASC_ISSUER_ID` / `ASC_KEY_PATH` | App Store Connect API(`scripts/asc/*`、`scripts/asc-builds.js`)。`.p8` はリポジトリの外に置く |
| `EXPO_TOKEN` | クラウドから `eas-cli` を使う場合 |
| `TIER1_BLOCKLIST_TS` | **EAS 側に登録済みの file 型 secret。**ビルド時に `src/config/blocklist.ts` を配置する(`app/scripts/provision-blocklist.js`) |
| `KATSU_BLOCKLIST_TS_BASE64` | クラウドで本物の判定リストを使う場合(任意)。無ければ `setup:cloud` が空のひな形を作る |
| `ASC_KEY_P8_BASE64` | クラウドに ASC の鍵を置く場合(任意)。`setup:cloud` が `~/.asc/AuthKey.p8` に書き出す |

新しい環境(クラウドなど)では最初に1回:

```sh
bash app/scripts/cloud-setup.sh
```

⚠ `src/config/blocklist.ts`(自傷・希死念慮の判定リスト)は**リポジトリに入っていない**。中身をコミットしない。

---

## 読む順番

1. `CLAUDE.md` ── 破ってはいけない制約
2. このファイル ── 今どこまで進んだか
3. `docs/plan.md` ── 何をどの順で入れるか(今は §10)
4. `docs/spec.md` §0 ── 現在地。§9 は却下した案と理由(**再提案しないため**)
5. `docs/asc-listing.md` ── ストアに貼る文面の原本
