# Hex Launcher

[English](README.md) · [Français](README.fr.md) · **日本語** · [Español](README.es.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [한국어](README.ko.md)

> **Riot Games とは無関係のプロジェクトです。**Riot Games はこのプロジェクトを支持・後援していません。League of Legends および Riot Games は Riot Games, Inc. の商標または登録商標です。

> **ご利用は自己責任でお願いします。**このツールは Riot のソフトウェアではなく、ご自身の責任でご利用ください。Riot アカウントに科されたいかなる処分（利用停止、BAN）についても、その他のいかなる損害についても、作者は一切の責任を負いません。

**現時点では Windows 専用です**（Windows 10/11、PowerShell 5.1 同梱 — macOS は非対応）。

Windows 向け League of Legends 起動アシスタント：デスクトップのショートカットから、好きな言語（日本語、フランス語など）で
ゲームを起動します。小さなアニメーション付きスプラッシュを表示し、黒いコンソール画面は出ません。
さらに**補助アプリ**（Porofessor、Blitz、OP.GG、Mobalytics、DPM）を管理します — 使いたいものにチェックを入れると
ツールがインストールし、言語 × 補助アプリごとにショートカットが作られます
（`League of Legends JP - Blitz`、`League of Legends JP - Porofessor` など）。

> **データ収集なし、テレメトリなし、アカウントなし。** このツールが通信するのはあなたの PC 上の Riot Client だけで、
> インターネットに接続するのはあなたがチェックした補助アプリのため、ご希望の場合に League of Legends を
> インストールするため、そして新しいバージョンがあるかを確認するため（無効化できます）だけです。管理者としての実行は拒否し、
> クリックしない限り何もインストールしません。`setup.bat` は 1 行、コードはすべて平文です。詳細：[安心して使うために](#安心して使うために)。

## インストール

1. **[最新リリース](https://github.com/jeanchristoph/hex-launcher/releases/latest)** を開き、ページ下部の *Assets* から **`hex-launcher-setup-x.y.z.exe`** をダウンロードします。
2. ダブルクリックして実行します。「Windows によって PC が保護されました」と表示された場合（インストーラーは署名されていません）：「詳細情報」→「実行」。
3. 最後にアシスタントが開きます：検出、補助アプリ、ショートカット。あとはデスクトップまたはスタートメニューの「League of Legends XX」ショートカットからゲームを起動します。

**ポータブル版**（インストール不要。USB メモリなどに）：**`hex-launcher-portable-x.y.z.zip`** をダウンロードして好きな場所に展開し、`setup.bat` をダブルクリックします。

以降のアップデートは起動時に自動で案内されます。詳細：[新しい PC でのセットアップ](#新しい-pc-でのセットアップ)。

## 新しい PC でのセットアップ

0. **[最新版をダウンロード](https://github.com/jeanchristoph/hex-launcher/releases/latest)** します。次のどちらかを選んでください：
   - **インストーラー** `hex-launcher-setup-x.y.z.exe`（推奨）：管理者権限なしで `%LOCALAPPDATA%\Programs\hex-launcher` に
     インストールし、スタートメニューに **Hex Launcher** を、「インストールされているアプリ」に項目を追加します。
     Windows SmartScreen が「Windows によって PC が保護されました」と表示することがあります：インストーラーは署名されていません
     （コード署名証明書は有料のため）。SHA-256 ハッシュを確認してから、「詳細情報」→「実行」をクリックしてください；
   - **ポータブル版** `hex-launcher-portable-x.y.z.zip`：好きな場所（ドキュメント、USB メモリ）に展開します。何も
     インストールされません。設定は `setup.bat` の隣の `data\` に保存され、フォルダーごと持ち運べます。

   またはリポジトリをクローンします。
1. ポータブル版：フォルダーを好きな場所にコピーします。別の PC から持ってきた場合は、検出が正しく動くように
   **`data\` フォルダーを含めない**でください。
2. **`setup.bat`** をダブルクリックするか、スタートメニューの **Hex Launcher**（インストール版）をクリックします —
   「管理者として実行」は不可：ツールは意図的に拒否します。3 つのステップ：
   - **[1/3] 検出** — Riot Client を検出（Riot 公式のファイル `RiotClientInstalls.json` を使用）し、カタログの補助アプリのうち
     既にインストール済みのものをすべて検出し、`config.json` を書き出します（既に存在する場合は上書きしません：手動設定は保持されます）。
     Riot の 2 つのパスは「参照…」ボタン付きの編集可能な欄に表示されます：間違ったパスはその場で修正でき、「次へ」で保存され、
     実在するファイルを指すまで赤く表示されます。League of Legends がインストールされていない場合は、インストール用のボタンが
     表示されます：Riot 公式インストーラーをダウンロードし、署名を確認してから起動します。その後、アカウントにログインした
     Riot Client からゲームをインストールします；
   - **[2/3] 補助アプリ** — カタログの各アプリがチェックボックス付きで表示され、前回の選択（なければインストール済みのもの）が
     チェック済みです。チェックしたアプリで未インストールのものがインストールされます。**既定でオフ**の別のチェックボックスで、
     チェックを外した既存アプリのアンインストールも選べます。確認画面に実行内容が正確に列挙されます。「Annuler」なら何も変更しません；
   - **[3/3] ショートカット** — 言語（初回は JP と、ウィザード左下で選んだ言語が選択済み。その言語に LoL の音声がなければフランス語。テキスト強制のリストも既定でその言語を表示）と、組み合わせる補助アプリにチェックするダイアログ。
     言語 × 補助アプリごとに 1 つのショートカットを、「ショートカットの場所」のチェックに従ってデスクトップ、
     スタートメニュー（Hex Launcher フォルダー）、またはその両方に作成します（既定は両方）。場所のチェックを外すと、
     そこにあるこのランチャーのショートカットは削除されます。名前は `League of Legends JP - Blitz`、
     補助アプリのチェックがなければ単に `League of Legends JP`。このランチャーの不要になったショートカットは削除されます。
     書き込めない場所の場合（保護されたフォルダー、OneDrive など）は、代わりに設定フォルダーに作成します。
     スタートメニューでは「すべてのアプリ」と検索にだけ表示されます。ピン留めするには：右クリック →「スタートにピン留めする」。
     同じ場所に **Hex Launcher**（歯車アイコン）のショートカットも作成され、このウィザードを再び開けます。
3. 使いたい言語と補助アプリのショートカットをダブルクリックします。

後から言語や補助アプリを追加・削除するには：**Hex Launcher** をダブルクリック（または `setup.bat` を再実行）してください。

アシスタント自体は**フランス語・英語・日本語・スペイン語・ドイツ語・イタリア語・ポルトガル語（ブラジル）・ポーランド語・
トルコ語・ロシア語・韓国語**に対応しています。Windows の表示言語で起動し（それ以外の言語では英語）、
左の列の下にあるセレクターでいつでも切り替えられます（チェック内容は保持されます）。言語を指定するには：
`powershell -File app\setup.ps1 -Language ja`（`detect-config.ps1`、`manage-companion-app.ps1`、`create-shortcuts.ps1` にも同じ
`-Language fr|en|ja|es|de|it|pt|pl|tr|ru|ko` があります）。

検出が間違っていた場合は：`setup.bat` を再実行し、「ようこそ」ページでパスを修正してください — `config.json` を開く必要はありません。
検出をやり直すには：設定フォルダーの `config.json` を削除して再実行してください。

新しい言語で初めて起動するとき、Riot Client がテキスト＋ボイスパック（数百 MB）をダウンロードします。正常な動作です。

## アップデート

起動するたびに（ゲームのショートカットでもアシスタントでも）、Hex Launcher は GitHub に最新の公開バージョンを問い合わせます：
`api.github.com` へのリクエスト 1 回だけで、データは一切送信せず、最大 2 秒、読み込み画面の間に行います。より新しい
バージョンがあれば、ウィンドウ「アップデートがあります」でインストールを提案します。「インストール」はそれをダウンロードし、
GitHub が公開している SHA-256 ハッシュを検証してインストールし、起動を続けます。「後で」はそのままゲームを起動します。
チェックボックス「次のバージョンまで表示しない」でそのバージョンの通知は止まり、次のバージョンは改めて提案されます。

インストール版は自身のインストーラーでアップデートされます。ポータブル版は `data\` に触れずにその場でファイルを置き換えます。
フォルダーに書き込めない場合は、ダウンロードページを開くボタンが表示されます。

確認を一切しないようにするには：「ようこそ」ページで「起動時にアップデートを確認する」のチェックを外してください。
ネットワークがなければ何も表示されません。リポジトリのクローンは何も確認しません。

## アンインストール

インストール版：「設定 → アプリ → インストールされているアプリ → Hex Launcher → アンインストール」。デスクトップと
スタートメニューのショートカットは削除されます。設定（`%LOCALAPPDATA%\hex-launcher\`）は再インストールのために残ります。
ポータブル版：デスクトップのショートカット、スタートメニューの Hex Launcher フォルダー、そしてランチャーのフォルダーを
削除してください。

## 補助アプリ

複数の補助アプリを共存させられます。各ショートカットはゲームの後にそのうち 1 つだけを起動し、**その前に他のアプリを閉じます**
（オーバーレイが 2 つ同時だと競合します）— 補助アプリなしのショートカットはすべて閉じます。Porofessor の場合は Overwolf クライアントを閉じることになります。
「アンインストール」のチェックを入れない限り（または `-UninstallOthers` を渡さない限り）、何もアンインストールされません。

| アプリ | インストール | アンインストール |
|---|---|---|
| **Porofessor**（Overwolf） | Overwolf 公式インストーラー、サイレント（約 10 秒、Overwolf が既にある場合）。Overwolf がない場合は Overwolf のセットアップ画面が表示されるので、その手順に従ってください（約 1 分、UAC の確認が出ることがあります） | **対話式**：Overwolf 自身のアンインストールメニューが開き、*Overwolf* **と** *Porofessor* の両方にチェックが入っています。他のアプリで Overwolf を使っている場合は Overwolf のチェックを外してから Uninstall をクリックしてください。ツールが勝手に決めることはありません |
| **Blitz** | `winget install Blitz.Blitz`、サイレント（約 15 秒） | サイレント |
| **OP.GG** | `op.gg` の公式インストーラー、サイレント（約 10 秒） | サイレント |
| **Mobalytics** | `mobalytics.gg` の公式スタンドアロンインストーラー、サイレント（約 10 秒） | サイレント |
| **DPM** | `dpm.lol` の公式スタンドアロンインストーラー、サイレント（約 12 秒） | サイレント |

安全規則（すべてコードで強制）：
- ツールは昇格（管理者）での実行を拒否します — インストーラーはユーザー単位で、アンインストールコマンドは
  あなたのどのプログラムでも書き換えられるユーザーレジストリから読まれるためです；
- 実行するすべてのバイナリ — ダウンロードしたインストーラー**も**レジストリから読んだアンインストーラーも — は、
  カタログに記載された発行者（`Overwolf Ltd`/IL、`OP.GG`/KR、Blitz は `Swift Media Entertainment, Inc.`/US、
  Mobalytics は `GAMERS NET, INC.`/US、DPM は `DPMLOL SAS`/FR、League of Legends のインストーラーは `Riot Games, Inc.`/US）の有効な Authenticode 署名が必要です。未署名や想定外の発行者 → 拒否し、
  Windows の「インストールされているアプリ」を使うよう案内します；
- ツール自身は Windows レジストリに書き込みません：`Uninstall` キーを**読む**だけです；
- セットアップがアプリを起動してしまう場合（Mobalytics）は閉じます — アプリはゲームと一緒に起動します。

自動インストールができない場合（winget がない、ネットワーク不通）は、公式ダウンロードページがブラウザーで開きます：
自分でインストールすれば、ランチャーはアプリが存在し次第それを使います。

Overwolf アプリのアンインストール後、Overwolf はブラウザーでフィードバックページを開きます。閉じて構いません。

スクリプトでの使用（配布）：
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz,opgg                   # 確認ダイアログあり
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz -UninstallOthers -Force # ダイアログなし
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps none -DryRun                 # 実行内容の表示のみ
powershell -NoProfile -ExecutionPolicy Bypass -File app\create-shortcuts.ps1 -Locales ja_JP,ko_KR -Companions blitz,opgg
```
ID：`porofessor`、`blitz`、`opgg`、`mobalytics`、`dpm`、`none`。終了コード：0 成功 · 1 エラー · 2 キャンセルまたは拒否。

### カタログにアプリを追加する

`companion-apps.json` に 1 エントリ追加します。リストの順序が検出の優先順位です。

```json
{
  "id": "opgg",
  "name": "OP.GG",
  "signer":       { "organization": "OP.GG", "country": "KR" },
  "badge":        { "glyph": "O", "color": "#1FA8D8" },
  "processNames": ["OP.GG"],
  "launch":    { "path": "%LOCALAPPDATA%\\Programs\\OP.GG\\OP.GG.exe", "arguments": "" },
  "detect":    { "registryDisplayNamePattern": "^OP\\.GG", "path": "%LOCALAPPDATA%\\Programs\\OP.GG\\OP.GG.exe" },
  "install":   { "strategy": "download", "url": "https://op.gg/desktop/download/latest", "arguments": "/S /currentuser",
                 "timeoutSeconds": 180, "fallback": "browser", "browserUrl": "https://op.gg/desktop" },
  "uninstall": { "mode": "silent" }
}
```

| キー | 説明 |
|---|---|
| `badge.glyph` / `badge.color` / `badge.glyphColor` | このアプリのショートカットに付くバッジ：`#RRGGBB` 色の円に 1 文字（最大 2 文字）。ランチャーが描画し、第三者のロゴは使いません。`glyphColor`（任意）は文字色を指定します。省略時は明るい円に暗い文字、暗い円に白い文字になります。バッジが未設定または無効なら国旗アイコンのみになります |
| `signer.organization` / `signer.country` | 発行者のコード署名証明書の `O=` と `C=`。完全一致、大文字小文字を区別。`Get-AuthenticodeSignature <exe>` → `SignerCertificate.Subject` で確認できます。すべてのアプリで必須：ないとインストーラーもアンインストーラーも拒否されます |
| `processNames` | アンインストール前、およびアプリを起動してしまったインストール後に終了させるプロセス |
| `launch.path` / `launch.arguments` | ゲームの後にランチャーが起動するもの。環境変数 `%VAR%` は展開されます |
| `detect.registryDisplayNamePattern` | レジストリの `Uninstall` キー（HKLM、HKLM\WOW6432Node、HKCU）の `DisplayName` と照合する正規表現。OP.GG と Mobalytics は名前にバージョンを含むため前方一致パターン |
| `detect.path` | 代替：このパスが存在すればインストール済みとみなす |
| `install.strategy` | `winget`（＋ `wingetId`）、`download`（＋ https の `url`、`arguments`）または `browser`（＋ https の `browserUrl`） |
| `install.fallback` | 主戦略が失敗したときに使う戦略（通常は `browser`）。その戦略の必須フィールドも必要です |
| `install.timeoutSeconds` | インストーラー終了後にアプリの出現を待つ最大時間（終了コードは信頼できません：NSIS アンインストーラーは非同期、Overwolf は成功時も 1223 を返します）。必須、0 より大きい値 |
| `install.notice` | インストール前の確認に表示する文（例：Overwolf のセットアップ画面についての注意） |
| `uninstall.mode` | `silent`（`QuietUninstallString`、なければ `UninstallString` + `/S`）または `interactive`（`UninstallString` をそのまま実行、発行者が独自のダイアログを表示） |
| `uninstall.dialogProcessNames` | 対話式：待機する発行者ダイアログのプロセス（Overwolf：`OWUninstallMenu`） |
| `uninstall.notice` | アンインストール前の確認に表示する文（例：Overwolf の注意） |

## `config.json`

設定フォルダーにあります：`%LOCALAPPDATA%\hex-launcher\config.json`（インストール版）、`data\config.json`
（ポータブル版）。以前のバージョンは `app\` に保存していました：初回起動時に引き継がれます。

```json
{
  "riotClientPath": "C:\\Riot Games\\Riot Client\\RiotClientServices.exe",
  "productSettingsPath": "C:\\ProgramData\\Riot Games\\Metadata\\league_of_legends.live\\league_of_legends.live.product_settings.yaml",
  "companionApps": [
    { "id": "porofessor", "name": "Porofessor", "path": "C:\\Program Files (x86)\\Overwolf\\OverwolfLauncher.exe",
      "arguments": "-launchapp pibhbkkgefgheeglaeemkkfjlhidhcedalapdggh -from-startmenu" },
    { "id": "blitz", "name": "Blitz", "path": "C:\\Users\\<ユーザー名>\\AppData\\Local\\Programs\\Blitz\\Blitz.exe", "arguments": "" }
  ]
}
```

バックスラッシュは二重（`\\`）にしてください — JSON のためです。`companionApps` は `manage-companion-app.ps1` が
カタログから書き込みます。カタログにないアプリのために手動でエントリを追加することもできます（任意の `id`、`-Companion` で使用）。
旧バージョンの `config.json`（単一の `companionApp` ブロック）は次回読み込み時に自動的に移行されます。

| キー | 説明 |
|---|---|
| `riotClientPath` | `RiotClientServices.exe` のパス。既定は `C:\Riot Games\Riot Client\`。 |
| `productSettingsPath` | Riot が LoL の言語を保存する yaml ファイル。特殊なインストールでない限り `C:\ProgramData\Riot Games\Metadata\…` 配下。 |
| `companionApps[].id` | ショートカットが使う識別子（`launch-lol.ps1 -Companion <id>`）。 |
| `companionApps[].name` | スプラッシュに表示される名前。見た目のみ。 |
| `companionApps[].path` | 起動する実行ファイル。 |
| `companionApps[].arguments` | 起動引数。なければ空文字 `""`。 |
| `checkForUpdates` | 起動時のアップデート確認（「ようこそ」ページのチェックボックス）。省略時 → `true`。 |
| `forcedTextLocale` | `setup.bat` で選んだテキスト強制の言語（例：`fr_FR`）、なければ空。「ショートカット」ページでの事前選択に使います。選択を保持するのはショートカットの方です（`-TextLocale`）。 |

`path` がこの PC に存在しない場合、ランチャーはそれをスキップしてスプラッシュに警告を表示します — ゲームは起動します。
ショートカットが一覧にない `id` を要求した場合も同様です。

**その他の Overwolf アプリ**：`OverwolfLauncher.exe` はそのままに、`-launchapp` の後の識別子を置き換えます
（アプリがスタートメニューに作成したショートカットのプロパティで確認できます）。

## 言語

Riot が提供するすべての言語が `locales.json` にあり、インストール時に選択できます。ショートカット名は
`League of Legends XX`（XX = コードの国部分：`ja_JP` → JP、`ko_KR` → KR）で、補助アプリが付く場合は ` - <補助アプリ>` が続きます。

アイコン：各ショートカットには、選んだアイコンセットのその言語の国旗バリエーション（`app/ico/<セット>/hex-launcher-xx.ico`、
例：`ja_JP` は `hex-launcher-jp.ico`）が設定されます。国旗がなければセットの基本アイコン、次に既定セットが使われます。
セットは `setup.bat` の「ショートカット」ページで選び（基本アイコンのプレビュー付き）、`config.json`（`iconSet`）に記憶されます。
スクリプトモード：`create-shortcuts.ps1 -IconSet classic`。`hex-launcher.ico` を含むフォルダーを `app/ico/` に置けば、
セットとして選べるようになります。同梱のセットは固定の順序で、翻訳されたラベル（「LoL 公式＋バッジ」「LoL 公式（バッジなし）」
「HL ロゴ＋バッジ」「HL ロゴ」「クラシック（立体）」「フラット国旗＋HL ロゴ」）で表示され、追加したセットはその後にフォルダー名で表示されます。
新規インストールでは `original-badges` が選択済みです。`flat` は引き続きフォールバック用のセットです（ウィンドウアイコン、
国旗がない場合、LoL が見つからない場合）。
補助アプリ付きのショートカットには右上に色付きバッジが加わります — P Porofessor、B Blitz、O OP.GG、M Mobalytics、D DPM —
インストール時に 設定フォルダーの `icons\<セット>\companion\` に合成されます（32 px 未満では文字が省かれ、色だけが残ります）。
バッジの色はカタログのままです。セットのフォルダーに `badge-style.json`（`{ "nightVeil": true, "reducedPalette": false }`）を置くと、
国旗の夜色のベールや縮小パレットをバッジに適用できます（`flat` はベールのみ、`classic` はどちらも無効）。同梱の 2 セットには全キーを明記したこのファイルが入っており、新しいセットのひな形になります。

2 つの「外部」セットは League of Legends の公式アイコンを使います。インストール済みの `LeagueClient.exe`（フォルダーは
`RiotClientInstalls.json` から読み取り）を参照するだけで、プロジェクトにコピーも配布もしません：
- `original`：アイコンそのまま（`IconLocation` が実行ファイルを指す）。ショートカットは名前でしか区別できません。
- `original-badges`：アイコンの上に国バッジ（小さな国旗、公式の色をそのまま）、その下に補助アプリバッジを重ねます。32 px 未満では
  国バッジだけが残ります。合成した `.ico` は 設定フォルダーの `icons\original-badges\companion\` に書き出され、この PC 限りでリリースには含まれません。
こうしたセットは `.ico` を持たないフォルダーで、`icon-source.json`（`{ "source": "league-client", "badges": true }`）が目印です。
`LeagueClient.exe` が見つからなければ、ショートカットには既定セットのアイコンが使われます。

`logo-badges` セットには国旗がありません。基本アイコンは枠のない HL ロゴだけで、拡大して下端に寄せてあります。
各ショートカットには国バッジ（テキスト強制モードでは対角線で分割）と補助アプリバッジが付き、`original-badges` と同じく
この PC で合成されます。マーカーは `{ "source": "set-base", "badges": true }` です。アイコンの再生成は
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-logo-icon.ps1`（`resvg` が必要）。
`logo` セットはそのバッジなし版です。インストーラーと同じアイコン（枠のない HL ロゴを中央に配置）で、バッジは付きません。
ショートカットは名前でしか区別できません。マーカーは `{ "source": "set-base", "badges": false }` です。

カタログにない言語（Riot の新しいロケール）を追加するには：
1. yaml ファイルの `available_locales` にある正確なコードで `locales.json` に 1 行追加；
2. （任意）`app/lib/flag.lib.ps1` の `$FlagDrawings`（アイコンと国バッジの両方で使用）に国旗の描画を追加し、
   `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1 -Locales xx_XX` を実行。

## テキスト強制（ボイスとテキストを別々の言語で）

ボイスはある言語、ゲーム内テキストは別の言語で：`setup.bat` の「ショートカット」ページで「ゲーム内テキストを強制：」に
チェックを入れ、テキストの言語を選びます。チェックした各言語はボイスの言語のままで、通常のショートカットも
残ります。2 つ目のショートカット `League of Legends JP-FR` がテキストを強制してゲームを起動し、そのアイコンは対角線で
分割されます（上がボイス、下がテキスト）。

> ⚠️ このモードはゲームのファイルを置き換えます。Riot はファイルの改変を認めていません：アカウントが処分を受け、
> BAN に至る可能性があります。自己責任でご利用ください。

テキスト強制モードでの起動中、スプラッシュのタイトルの下に黄色で「MODIFIED GAME FILES — TEXT: …」と表示され、その後にテキスト言語の名前が続きます（例：「TEXT: 日本語」）。

仕組み：テキストとボイスを分ける Riot の設定はありません。LoL クライアントが開き、そのファイル検証が終わったら（約 15 秒、スプラッシュに
「Texte du jeu en …」と表示されます）、ランチャーはボイス言語の
テキストファイル 2 つ（`Global`、`UI`）を、選んだ言語のものに置き換えます。これはインストール済みの正確なバージョンに
合わせて Riot 公式 CDN からダウンロードします（1 言語・1 パッチあたり約 4 MB、`%LOCALAPPDATA%\hex-launcher\text\` にキャッシュ）。
Riot が署名したオリジナルのファイルで、その言語でプレイしているプレイヤーのものと同一です。元のファイルは
次回の起動時に元に戻されます。

制限事項：
- LoL クライアント（メニュー、ストア）はボイスの言語のままです：変わるのは試合中のゲームだけです；
- それより早く配置しても意味がありません：クライアントは検証時に変更されたファイルをすべて修復します；
- Hex Launcher のショートカットを使わずに LoL を起動した場合（Riot クライアントから「プレイ」）：LoL クライアントが
  起動時にファイルを検証して元のファイルに戻すため、試合はすべてボイスの言語で行われます；
- オフラインやエラーの場合、試合はボイスの言語で行われます（設定フォルダーの `launch.log` の `TEXT` 行）；
- 手動起動では、**プレイ** を押した時点でテキストが配置されます（最大 10 分）。

スクリプトモード：`create-shortcuts.ps1 -Locales ja_JP -TextLocale fr_FR`（ランチャーには
`launch-lol.ps1 -Locale ja_JP -TextLocale fr_FR` が渡されます）。

### アイコン

`flat` セットはベクターロゴ `tools/logo/hex-launcher-logo.svg`（金の枠＋HL モノグラム＋宝石、背景は透明）から作られます。
`tools/make-flag-icons.ps1` が `resvg` で 256/128/64/48/32/16 px にレンダリングし、GDI+ で描いたフラットで控えめな国旗
（`app/lib/flag.lib.ps1` の `$FlagDrawings`、枠の内側で切り抜き）の上に合成し、`app/ico/flat/` に書き出します。PATH に `resvg` が必要です（`scoop install resvg`）。全アイコンの再生成は
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1`（`-Base` で単色の青/緑アイコンのみ、
`-PreviewDir` で 256 px の PNG も出力）。SVG 自体は基準の下絵 `tools/logo/hex-launcher-logo-drawing.png` から
`python tools\logo\make-logo-svg.py` で生成します（Python 3、Pillow、numpy、PATH に `potrace` と `resvg`。`--preview DIR` で確認用の画像を出力）。ロゴを際立たせるため国旗は控えめにしています：国旗の各色を 8 色のパレット（`$FlagPalette`）に丸めたうえで、
スクリプトの `$Background` が `Saturation` 0.72 と夜色のベール（`VeilAlpha` 60/255）を適用します。

## 仕組み

Riot Client の「言語」設定はランチャーの言語を変えるだけで、ゲームの言語は変わりません。LoL の言語は
`product_settings.yaml` の `settings.locale` から読み込まれ、Riot Client は終了するたびにこのファイルを書き直します。
そのためランチャーは次の順序で処理します：

1. LoL クライアントが起動していれば終了する — Riot Client のローカル API 経由でゲームセッションを正常に閉じる
   （Vanguard が接続中のプロセスを強制終了すると、短時間に数回繰り返した後に VAN 216 が出る）；強制終了は最後の手段。
   Riot Client が起動していなければ起動する。
2. Riot Client のローカル API で言語を設定する。`settings.locale` は Riot Client 自身が書き込む
   （ファイルを直接書き換えても、数秒でメモリ上の値に上書きされます）。
3. 同じ API でゲームの起動を依頼し（**Play** ボタンと同じ動作）、クライアントが実際に起動したことを
   確認してから成功とみなす。
4. それ以外の場合は手動起動：Riot の全プロセスを終了し、`settings.locale` を書き換え（Riot が管理する
   `default_locale` は変更しません）、`--launch-product` で再起動します。あとは Riot Client で **プレイ** を
   押すだけなので、ランチャーが完全に失敗することはありません。`-NoLocalApi` でこの手動起動を強制できます。
   待機が長引く場合（2 分以上）、スプラッシュに **手動起動に切り替える** ボタンが表示されます。クリックすると
   今回の起動に限り手動起動に切り替わります。何も記憶されません。スプラッシュ右上の ✕ はランチャーを止めるだけです —
   何も閉じず、Riot とゲームはそのまま残るので、後でやり直せます。
   5 分以内にゲームを 4 回以上起動すると、終了方法にかかわらず Vanguard がエラー VAN 216 を表示してクライアントを
   閉じます。その場合は Windows の再起動が必要です — スプラッシュは 3 回目の起動から警告を表示します。
5. `config.json` の他の補助アプリを閉じてから、`-Companion` で指定された補助アプリがあれば起動する。

テキスト強制（`-TextLocale`）：ステップ 1 の前に、前回配置したファイルを元に戻します（言語を変更する前）。
ステップ 3 の後 — またはステップ 4 で **プレイ** が押された後 — に、選んだ言語のテキストファイルを配置します。

ランチャーは何も記憶しません。直接起動は毎回試みられます。この PC で失敗が続く場合は、`setup.bat` で
「手動起動」（Riot との互換性）にチェックを入れてください。以後ランチャーは最初から手動起動を使います。

## トラブルシューティング

- **ゲームが前の言語のまま**：書き換え中に Riot Client がまだ動いていました。ランチャーは自動で終了させますが、
  プロセスが固まっている場合は手動で終了（通知領域のアイコン → 終了）して再試行してください。
- **ダブルクリックしても何も起きない**：フォルダーで PowerShell を開き、`.\app\launch-lol.ps1 -Locale ja_JP` を実行して
  エラーを確認してください（設定ファイルが見つからない、パスが間違っているなど）。
- **スプラッシュやダイアログの文字化け**（`Ã©`、`â€¦`）：`.ps1` が BOM なしで保存し直されています。
  すべてのスクリプト（`launch-lol.ps1`、`manage-companion-app.ps1`、`create-shortcuts.ps1`、`lib\*.ps1`）は
  **BOM 付き UTF-8** である必要があります（VS Code：ステータスバー → エンコード → 「エンコード付きで保存」）。
- **テキストが強制した言語になっていない**：設定フォルダーの `launch.log` の `TEXT` 行を確認してください（オフライン、パッチ適用中、
  ボイスの言語がまだインストールされていないなど）。
- **ショートカットのアイコンが更新されない**：Windows のアイコンキャッシュです。フォルダーで右クリック → 最新の情報に更新、
  それでもだめならサインアウト／サインインしてください。
- **「管理者として実行しないでください」**：`setup.bat` を昇格して起動しました。通常起動してください。
- **「winget を利用できません」**：この Windows に App Installer がありません。Microsoft Store からインストールするか、
  ツールがブラウザーで開く Blitz のダウンロードページを使ってください。
- **「アンインストーラー … 署名がありません」**：レジストリで見つかったアンインストーラーが想定した発行者の署名ではありません。
  ツールはそれを実行しません。Windows の「インストールされているアプリ」からアンインストールしてください。
- **「Désinstaller」の後も補助アプリが残っている**：発行者のダイアログを確認せずに閉じた（Overwolf）か、
  アンインストールに予想以上の時間がかかりました。他には何もインストールされていません。`setup.bat` を再実行してください。
- **ゲームを起動せずにテストする**：`.\app\launch-lol.ps1 -Locale ja_JP -DryRun -YamlPath copy.yaml` で、何も終了・起動せずに
  スプラッシュを表示してコピーを書き換えます。`app\manage-companion-app.ps1 -DryRun` は補助アプリの操作を実行せずに表示します。

## 安心して使うために

- **コードは公開。** コードはすべて `app\` に平文（PowerShell）で置かれ、このリポジトリと同一です。`setup.bat` は 1 行だけです。
- **PC の外には何も送りません。** アカウントもテレメトリーもサーバーもありません。インターネットを使うのは、
  チェックした補助アプリのダウンロード、ご希望の場合の League of Legends 公式インストーラー、テキスト強制モードのテキストファイル（Riot 公式 CDN）、そして GitHub での
  アップデート確認（無効化できます）だけです。
- **管理者としては実行しません。** Windows レジストリは読み取りのみで、書き込みません。書き込むのは設定
  （`%LOCALAPPDATA%\hex-launcher\` または `data\`）、ショートカット（デスクトップ、スタートメニュー）、そして
  テキスト強制モードではゲームのテキストファイル 2 つだけです。
- **クリックなしでは何もしません。** League of Legends は、そのボタンをクリックした場合にのみインストールされます。補助アプリのインストール・アンインストールは「適用」の後だけで、実行内容の一覧が
  事前に表示されます。
- **ゲームは変更しません**（テキスト強制モードを除く）：言語は Riot Client のローカル API で切り替えます。Riot Client
  自身の設定と同じ方法です。
- **検証できます。** インストーラーと zip の SHA-256 は各リリースで公開され、自動アップデートは一致しないファイルを
  拒否します。唯一のバイナリ依存は公式の `libzstd.dll` で、読み込み前にハッシュを検証します。

## フォルダーの内容

| ファイル | 役割 |
|---|---|
| `setup.bat` | **これをダブルクリック**（旧 `install.bat`）：セットアップアシスタントを開きます（1 つのウィンドウ：検出、補助アプリ、ショートカット）。インストール版：スタートメニューの **Hex Launcher** ショートカット |
| `data/` | ポータブル版のみ：設定（`config.json`、ログ、合成したアイコン）を `setup.bat` の隣に保存します。インストール版：`%LOCALAPPDATA%\hex-launcher\` |
| `README.txt` | クイックスタート（11 言語） |
| `app/` | エンジン — 編集不要 |
| `app/setup.ps1` | セットアップアシスタント（LoL テーマの単一ウィンドウ） |
| `app/locales.json` | インストール時に選べる言語のカタログ（Riot のコード＋表示名） |
| `app/companion-apps.json` | 補助アプリのカタログ：各アプリの検出・インストール・アンインストール・起動方法と、バイナリの署名者 |
| `app/launch-lol.ps1` | ランチャー本体：Riot Client を終了し、言語を強制設定し、ゲームを再起動（＋ `-Companion` で指定した補助アプリ） |
| `app/detect-config.ps1` | `setup.bat` から呼ばれる：Riot と既にインストール済みの補助アプリを検出 |
| `app/manage-companion-app.ps1` | `setup.bat` から呼ばれる：補助アプリの選択、不足分のインストール、要求時のアンインストール |
| `app/create-shortcuts.ps1` | `setup.bat` から呼ばれる：言語と補助アプリの選択ダイアログを表示し、組み合わせごとに `.lnk` をデスクトップやスタートメニューに作成（書き込めない場所の場合は設定フォルダーに作成） |
| `app/remove-shortcuts.ps1` | アンインストーラーから呼ばれる：このコピーのショートカットをデスクトップとスタートメニューから削除 |
| `app/lib/app-data.lib.ps1` | 設定フォルダー（インストール版またはポータブル版）、コピーの種類の判定、以前のバージョンが `app\` に残した `config.json` の引き継ぎ |
| `app/lib/update.lib.ps1` / `update-prompt.lib.ps1` / `update-install.lib.ps1` | アップデート：GitHub の最新リリース、「アップデートがあります」ウィンドウ、SHA-256 で検証したダウンロードとインストール |
| `app/lib/companion-app.lib.ps1` | 共通関数：カタログ、レジストリによる検出（読み取り専用）、アンインストールコマンド、Authenticode 署名検証 |
| `app/lib/launch-config.lib.ps1` | 共通関数：`config.json` の読み書き、旧形式（単一アプリ）からの移行 |
| `app/lib/splash.lib.ps1` | 共通のアニメーション付きスプラッシュ（ゲーム起動、補助アプリのインストール） |
| `app/lib/forced-text.lib.ps1` / `riot-text-files.lib.ps1` / `riot-cdn.lib.ps1` | テキスト強制：テキストファイルの配置と復元、`Game.ok` と `Game.manifest` の読み取り（読み取りのみ）とキャッシュ、Riot CDN からの範囲指定ダウンロード |
| `app/lib/zstd.lib.ps1` / `rman-reader.cs` / `native/libzstd.dll` | zstd の展開（公式 DLL、ハッシュ検証済み）と Riot パッチャーの RMAN マニフェストの読み取り |
| `app/lib/icon-split.lib.ps1` | テキスト強制ショートカット用の、対角線で分割したアイコン |
| `tests/` | Pester テスト（`Invoke-Pester -Path tests`） |
| `tools/` | 開発専用、配布物には含まれません：`make-release.ps1`、`fetch-libzstd.ps1`（公式リリースから `libzstd.dll` を再ダウンロードし、ハッシュを検証）、`make-flag-icons.ps1`（ベクターロゴから `app/ico/` の全アイコンを再生成）、`make-logo-icon.ps1`（`logo-badges` セットのアイコンを再生成）、`watch-launch.ps1`（実機テスト：ゲームを起動し、テキストファイルへの書き込みを記録）、`logo/make-logo-svg.py` ＋ `logo/hex-launcher-logo-drawing.png` → `logo/hex-launcher-logo.svg`（オリジナル HL ロゴ、原本） |
| `app/lib/icon.lib.ps1` / `icon-badge.lib.ps1` | `.ico` の読み書き、実行ファイルのアイコンのメモリ上での読み取り、補助アプリバッジと国バッジの合成 |
| `app/lib/flag.lib.ps1` / `riot-install.lib.ps1` | GDI+ で描く国旗（アイコンと国バッジで共通の定義）；Riot 公式のファイルから読む Riot Client と `LeagueClient.exe` の場所 |
| `app/lib/riot-game-install.lib.ps1` | League of Legends のインストール：お住まいの国のサーバー用の公式インストーラー、実行前に署名を確認 |
| `app/lib/i18n.lib.ps1` / `app/i18n/` | アシスタントとコンソールの翻訳：言語ごとの辞書（`fr.json`、`en.json`、`ja.json` など、すべて同じキー） |
| `app/ico/` | アイコンセット（フォルダーごとに 1 セット）：`flat/`（既定：HL ロゴの背後にフラットな国旗）と `classic/`（以前の立体アイコン）。各セットに基本アイコン＋言語ごとの国旗バージョン（`hex-launcher-xx.ico`）が入ります。この PC で合成された国旗＋バッジのアイコンは設定フォルダー（`icons\<セット>\companion\`）に置かれます。`original/` と `original-badges/` にはマーカー `icon-source.json` しかありません：インストール済みの `LeagueClient.exe` から参照するゲームの公式アイコンで、そのまま、または国と補助アプリのバッジをこの PC で合成して使います。`logo-badges/` には基本アイコン（枠も国旗もない HL ロゴ）だけが入り、その上に国と補助アプリのバッジをこの PC で合成します。`logo/` にはインストーラーと同じアイコンがバッジなしで入ります |

## 開発するには

ランチャーを使うだけなら Windows 10/11 以外に何も要りません。開発に参加するには：

| 目的 | ツール | 入手先 |
|---|---|---|
| スクリプトの実行、WinForms UI、GDI+ 描画 | Windows PowerShell 5.1、.NET Framework（`System.Drawing`、`System.Windows.Forms`） | Windows 標準 |
| テスト | Pester 3.4 | Windows PowerShell 5.1 に同梱 |
| `flat` アイコンセットの再生成（`tools/make-flag-icons.ps1`） | `resvg`（SVG → PNG） | `scoop install resvg` |
| `logo-badges` セットのアイコンの再生成（`tools/make-logo-icon.ps1`） | `resvg`（SVG → PNG） | `scoop install resvg` |
| ロゴ SVG の再生成（`tools/logo/make-logo-svg.py`） | Python 3 ＋ Pillow ＋ numpy、`potrace`（PNG → SVG）、`resvg` | `pip install pillow numpy` · `scoop install potrace resvg` |
| インストーラーのビルド（`tools/make-release.ps1`） | Inno Setup 6 | `winget install --id JRSoftware.InnoSetup --exact` |
| リリースの公開（`tools/make-release.ps1 -Publish`） | GitHub CLI `gh`（ログイン済み） | `scoop install gh` または https://cli.github.com |
| `libzstd.dll` のバージョン変更（`tools/fetch-libzstd.ps1`） | なし（PowerShell） | 公式リリース https://github.com/facebook/zstd/releases |

`tools/` と `tests/` の内容はリリース zip に含まれません。国旗の色は `app/lib/palette.lib.ps1` の縮小パレットと減光を通り、
コンパニオンバッジには、それを求めるセット（`badge-style.json`）でのみ夜色のベールや縮小パレットが適用されます。

## テスト

Pester 3.4 は Windows PowerShell 5.1 に同梱されています — 追加インストール不要：
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Pester -Path tests"
```
インストーラー、アンインストーラー、ネットワーク、レジストリはすべてモックです：テストが PC に触れることはありません。

## claude_forge で開発

このランチャーは [Claude Code](https://claude.com/claude-code) とスキル
**[claude_forge](https://github.com/jeanchristoph/claude_forge)** で開発しました。ブランチ単位の開発ワークフローで、
最初の 1 行を書く前にブリーフを承認し、構造化した計画を立て、決定の記録をリアルタイムで残し、コードと同時にテストを書きます。
追跡ファイルは `.forge/` にあり、各ブランチのブリーフ・計画・記録を誰でも読めます。
