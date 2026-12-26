# Hex Launcher

[English](README.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · **한국어**

> **Riot Games와 관련이 없습니다.** Riot Games는 이 프로젝트를 보증하거나 후원하지 않습니다. League of Legends 및 Riot Games는 Riot Games, Inc.의 상표 또는 등록 상표입니다.

> **사용에 따른 책임은 본인에게 있습니다.** 이 도구는 Riot의 소프트웨어가 아니며, 사용에 따른 위험은 사용자 본인이 부담합니다. 제작자는 사용자의 Riot 계정에 적용되는 어떠한 제재(이용 정지, 영구 정지)나 그 밖의 어떠한 손해에 대해서도 책임을 지지 않습니다.

**현재는 Windows 전용입니다** (Windows 10/11, 기본 포함된 PowerShell 5.1 사용 — macOS는 지원하지 않습니다).

Windows용 League of Legends 실행 도우미입니다. 바탕 화면 바로 가기로 원하는 언어(일본어, 프랑스어 등)의 게임을
시작할 수 있으며, 검은 콘솔 창 없이 작은 애니메이션 스플래시만 표시됩니다.
**보조 앱**(Porofessor, Blitz, OP.GG, Mobalytics, DPM)도 관리합니다. 원하는 앱을 선택하면
자동으로 설치되고, 언어 × 보조 앱마다 바로 가기가 하나씩 생깁니다
(`League of Legends JP - Blitz`, `League of Legends JP - Porofessor`…).

> **데이터 수집 없음, 원격 분석 없음, 계정 없음.** 이 도구는 PC의 Riot Client하고만 통신합니다. 인터넷에는 선택한
> 보조 앱을 받을 때, 요청에 따라 League of Legends를 설치할 때, 새 버전이 있는지 확인할 때(끌 수 있음)만
> 접속합니다. 관리자 권한 실행을 거부하며, 클릭 없이는 아무것도 설치하지 않습니다. `setup.bat`은 한 줄이고 모든 코드는 일반 텍스트입니다. 자세한 내용: [신뢰](#신뢰).

## 설치

1. **[최신 릴리스](https://github.com/jeanchristoph/hex-launcher/releases/latest)** 페이지를 열고, 페이지 아래쪽의 *Assets* 섹션에서 **`hex-launcher-setup-x.y.z.exe`** 파일을 다운로드합니다.
2. 파일을 더블 클릭합니다. "Windows의 PC 보호"가 표시되면(설치 프로그램에 서명이 없음): *추가 정보* → *실행*.
3. 설치가 끝나면 설정 마법사가 열립니다: 감지, 보조 앱, 바로 가기. 그런 다음 바탕 화면이나 시작 메뉴의 "League of Legends XX" 바로 가기로 게임을 시작합니다.

**포터블 버전** (설치 불필요, 예: USB 메모리에서 사용): **`hex-launcher-portable-x.y.z.zip`** 파일을 다운로드하여 원하는 곳에 압축을 풀고 `setup.bat`을 더블 클릭합니다.

이후 업데이트는 실행 시 자동으로 안내됩니다. 자세한 내용: [새 PC에 설정하기](#새-pc에-설정하기).

## 새 PC에 설정하기

0. **[최신 릴리스를 다운로드](https://github.com/jeanchristoph/hex-launcher/releases/latest)** 합니다. 다음 중 하나를 선택하세요.
   - **설치 프로그램** `hex-launcher-setup-x.y.z.exe` (권장): 관리자 권한 없이 `%LOCALAPPDATA%\Programs\hex-launcher`에
     설치되며, 시작 메뉴에 **Hex Launcher**를, *설치된 앱* 목록에 항목을 추가합니다.
     Windows SmartScreen이 "Windows의 PC 보호"를 표시할 수 있습니다. 설치 프로그램에 서명이 없기 때문입니다(코드 서명
     인증서는 유료입니다). SHA-256 해시를 확인한 다음 *추가 정보* → *실행*을 선택하세요.
   - **포터블 버전** `hex-launcher-portable-x.y.z.zip`: 아무 곳에나(문서 폴더, USB 메모리) 압축을 풉니다. 아무것도
     설치되지 않습니다. 설정은 `setup.bat` 옆의 `data\`에 저장되어 폴더와 함께 이동합니다.

   또는 저장소를 클론합니다.
1. 포터블 버전: 폴더를 아무 곳에나 복사합니다. 다른 PC에서 가져온 폴더라면 감지가 실행될 수 있도록 `data\` 폴더는
   **빼고** 복사하세요.
2. **`setup.bat`** 파일을 더블 클릭하거나, 시작 메뉴에서 **Hex Launcher**를 실행합니다(설치 버전). 절대
   "관리자 권한으로 실행"하지 마세요. 도구가 의도적으로 거부합니다. 창 하나에서 세 단계로 진행됩니다.
   - **[1/3] 감지** — Riot Client(Riot의 공식 파일 `RiotClientInstalls.json` 이용)와 카탈로그의 보조 앱 중
     이미 설치된 앱을 모두 찾은 다음 `config.json`을 작성합니다(이미 있으면 절대 덮어쓰지 않으며
     직접 바꾼 설정은 유지됩니다). 두 Riot 경로는 편집 가능한 필드에 *찾아보기…* 버튼과 함께 표시됩니다.
     잘못된 경로는 그 자리에서 고치면 *다음*을 클릭할 때 저장되고, 실제 파일을 가리킬 때까지 빨간색으로 표시됩니다.
     League of Legends가 설치되어 있지 않으면 설치 버튼이 나타납니다. Riot의 공식 설치 프로그램을 다운로드하고
     서명을 확인한 다음 실행합니다. 이후 계정에 로그인하면 Riot Client에서 게임이
     설치됩니다.
   - **[2/3] 보조 앱** — 카탈로그의 모든 앱이 확인란과 함께 표시되며, 이전 선택(또는 설치된 앱)에 따라
     미리 선택되어 있습니다. 선택한 앱이 없으면 설치됩니다. **기본적으로 선택 해제된** 별도의 확인란을 사용하면
     설치되어 있지만 선택하지 않은 앱을 제거할 수도 있습니다. 확인 창에 수행할 작업이
     정확히 표시되며, "취소"를 누르면 모든 것이 그대로 유지됩니다.
   - **[3/3] 바로 가기** — 언어(처음에는 JP와 마법사 왼쪽 아래에서 고른 언어가 미리 선택되며, 그 언어에 LoL 음성이 없으면 프랑스어가 선택됩니다. 강제 텍스트 목록에서도 그 언어가 기본으로 제안됩니다)와 조합할 보조 앱을
     선택합니다. "바로 가기 위치" 확인란에 따라 언어 × 보조 앱마다 바로 가기가 하나씩 바탕 화면, 시작 메뉴
     (Hex Launcher 폴더) 또는 양쪽에 생성됩니다(기본값: 양쪽). 위치를 선택 해제하면
     그 위치에서 이 런처의 바로 가기가 제거됩니다. 이름: `League of Legends JP - Blitz`, 보조 앱을 선택하지
     않으면 `League of Legends JP`. 이 런처의 오래된 바로 가기는 제거됩니다. 위치에 쓸 수
     없으면(보호된 폴더, OneDrive 등) 설정 폴더에 대신 생성됩니다. 시작 메뉴에서
     바로 가기는 "모든 앱"과 검색에만 나타납니다. 고정하려면: 마우스 오른쪽 버튼 클릭 → 시작 화면에 고정. **Hex Launcher** 바로 가기(톱니바퀴 아이콘)도 함께 생성되며,
     이 마법사를 다시 엽니다.
3. 원하는 언어와 보조 앱의 바로 가기를 더블 클릭합니다.

나중에 언어나 보조 앱을 추가하거나 제거하려면 **Hex Launcher**를 더블 클릭하세요(또는
`setup.bat`을 다시 실행).

마법사 자체는 **프랑스어, 영어, 일본어, 스페인어, 독일어, 이탈리아어, 포르투갈어(브라질), 폴란드어, 튀르키예어,
러시아어, 한국어**를 지원합니다. Windows 표시 언어로 열리며
(그 외 언어는 영어), 왼쪽 열 아래의 선택기로 선택 내용을 잃지 않고 언제든지
언어를 바꿀 수 있습니다. 언어를 강제로 지정하려면: `powershell -File app\setup.ps1 -Language ja`
(`detect-config.ps1`, `manage-companion-app.ps1`, `create-shortcuts.ps1`에서도 동일하게 `-Language fr|en|ja|es|de|it|pt|pl|tr|ru|ko` 사용).

감지 결과가 잘못되었다면 `setup.bat`을 다시 실행하고 *환영합니다* 페이지에서 경로를 수정하세요. `config.json`을 직접 열
필요가 없습니다. 처음부터 다시 감지하려면 설정 폴더에서 `config.json`을 삭제하고 다시 실행하세요.

새 언어로 처음 실행하면 Riot Client가 텍스트 + 음성 팩을 다운로드합니다
(수백 MB). 정상적인 동작입니다.

## 업데이트

실행할 때마다(게임 바로 가기 또는 마법사) Hex Launcher는 GitHub에 최신 게시 버전을 문의합니다. 로딩 화면이 표시되는 동안
`api.github.com`에 한 번만 요청하며, 데이터는 보내지 않고 최대 2초가 걸립니다. 새 버전이
있으면 설치를 제안하는 창이 나타납니다. *설치*를 누르면 다운로드하고, GitHub에 게시된 SHA-256 해시를 확인하고, 설치한
다음 실행을 이어갑니다. *나중에*를 누르면 게임을 그대로 실행합니다. "다음 버전까지 다시 묻지 않기" 확인란을
선택하면 해당 버전은 더 이상 안내되지 않으며, 그다음 버전은 다시 안내됩니다.

설치 버전은 설치 프로그램을 통해 업데이트됩니다. 포터블 버전은 `data\`를 건드리지 않고 제자리에서 파일을
교체합니다. 폴더에 쓸 수 없으면 다운로드 페이지를 여는 버튼이 표시됩니다.

확인을 완전히 끄려면 *환영합니다* 페이지에서 "실행 시 업데이트 확인"을 선택 해제하세요. 네트워크가 없으면
아무것도 표시되지 않습니다. 저장소를 클론한 사본은 아무것도 확인하지 않습니다.

## 제거

설치 버전: *설정 → 설치된 앱 → Hex Launcher → 제거*. 바탕 화면과 시작 메뉴의 바로 가기는
제거되며, 설정(`%LOCALAPPDATA%\hex-launcher\`)은 재설치에 대비해 남습니다. 포터블 버전: 바탕 화면
바로 가기, 시작 메뉴의 Hex Launcher 폴더, 런처 폴더를 차례로 삭제하세요.

## 보조 앱

여러 보조 앱을 함께 설치해 둘 수 있습니다. 각 바로 가기는 게임 다음에 그중 정확히 하나만 실행하며,
**먼저 다른 앱을 닫습니다**(오버레이 두 개를 동시에 쓰면 충돌합니다). 보조 앱 없는 바로 가기는 모두 닫습니다.
Porofessor의 경우 Overwolf 클라이언트를 닫는다는 뜻입니다.
제거 확인란을 선택하지 않는 한(또는 `-UninstallOthers`를 전달하지 않는 한) 아무것도 제거되지 않습니다.

| 앱 | 설치 | 제거 |
|---|---|---|
| **Porofessor** (Overwolf) | Overwolf 공식 설치 프로그램, Overwolf가 이미 있으면 자동(~10초). Overwolf가 없으면 설치 창이 나타나므로 안내에 따르세요(~1분, UAC 확인 창이 나타날 수 있음) | **대화형**: Overwolf가 *Overwolf*와 *Porofessor*가 **모두** 선택된 자체 제거 메뉴를 엽니다. 다른 앱에서 Overwolf를 사용한다면 Overwolf를 선택 해제한 다음 제거를 클릭하세요. 이 도구가 대신 결정하는 일은 없습니다 |
| **Blitz** | `winget install Blitz.Blitz`, 자동(~15초) | 자동 |
| **OP.GG** | `op.gg`의 공식 설치 프로그램, 자동(~10초) | 자동 |
| **Mobalytics** | `mobalytics.gg`의 공식 독립 실행형 설치 프로그램, 자동(~10초) | 자동 |
| **DPM** | `dpm.lol`의 공식 독립 실행형 설치 프로그램, 자동(~12초) | 자동 |

안전 규칙(모두 코드로 강제됨):
- 이 도구는 관리자 권한(상승된 권한)으로 실행되는 것을 거부합니다. 설치 프로그램은 사용자 단위로 동작하며, 제거 명령은
  사용자의 어떤 프로그램이든 바꿀 수 있는 사용자 레지스트리에서 읽기 때문입니다.
- 실행하는 모든 바이너리(다운로드한 설치 프로그램 **또는** 레지스트리에서 읽은 제거 프로그램)에는
  카탈로그에 명시된 게시자에게 발급된 유효한 Authenticode 서명이 있어야 합니다(`Overwolf Ltd`/IL, `OP.GG`/KR,
  Blitz는 `Swift Media Entertainment, Inc.`/US, Mobalytics는 `GAMERS NET, INC.`/US, DPM은 `DPMLOL SAS`/FR). League of Legends 설치 프로그램은 `Riot Games, Inc.`/US여야 합니다. 서명이 없거나 예상과 다르면 →
  거부하고, Windows의 "설치된 앱"을 사용하라는 메시지를 표시합니다.
- 도구 자체는 Windows 레지스트리에 절대 쓰지 않습니다. `Uninstall` 키를 **읽기만** 합니다.
- 설치 프로그램이 설치 후 앱을 실행하면(Mobalytics) 다시 닫습니다. 앱은 게임과 함께 시작됩니다.

자동 설치가 불가능하면(winget 없음, 네트워크 끊김) 대신 브라우저에서 공식 다운로드 페이지가
열립니다. 앱을 직접 설치하면 런처가 곧바로 인식합니다.

Overwolf 앱을 제거하면 Overwolf가 브라우저에서 의견 페이지를 엽니다. 그냥 닫으면 됩니다.

스크립트로 사용(배포):
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz,opgg                   # 확인 창 표시
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz -UninstallOthers -Force # 창 없이 실행
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps none -DryRun                 # 수행될 작업만 표시
powershell -NoProfile -ExecutionPolicy Bypass -File app\create-shortcuts.ps1 -Locales ja_JP,ko_KR -Companions blitz,opgg
```
ID: `porofessor`, `blitz`, `opgg`, `mobalytics`, `dpm`, `none`. 종료 코드: 0 정상 · 1 오류 · 2 취소 또는 거부.

### 카탈로그에 앱 추가하기

`companion-apps.json`에 항목 하나를 추가합니다. 목록 순서가 감지 우선순위입니다.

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

| 키 | 설명 |
|---|---|
| `badge.glyph` / `badge.color` / `badge.glyphColor` | 이 앱의 바로 가기에 붙는 배지: `#RRGGBB` 색상 원판 위의 글자 하나(최대 둘). 런처가 직접 그리며 타사 로고는 절대 사용하지 않습니다. `glyphColor`(선택 사항)는 글자 색을 지정합니다. 지정하지 않으면 밝은 원판에는 어두운 색, 어두운 원판에는 흰색입니다. 배지가 없거나 잘못되면 바로 가기는 일반 국기 아이콘을 유지합니다 |
| `signer.organization` / `signer.country` | 게시자 코드 서명 인증서의 `O=` 및 `C=` 값. 정확히 일치해야 하며 대소문자를 구분합니다. `Get-AuthenticodeSignature <exe>` → `SignerCertificate.Subject`로 확인하세요. 모든 앱에 필수이며, 없으면 설치 및 제거 프로그램이 거부됩니다 |
| `processNames` | 제거 전, 그리고 설치 과정에서 앱이 시작된 경우 설치 후에 닫을 프로세스 |
| `launch.path` / `launch.arguments` | 게임 다음에 런처가 실행하는 대상. `%VAR%` 환경 변수는 확장됩니다 |
| `detect.registryDisplayNamePattern` | `Uninstall` 레지스트리 키(HKLM, HKLM\WOW6432Node, HKCU)의 `DisplayName`과 비교하는 정규식. OP.GG와 Mobalytics는 이름에 버전을 포함하므로 접두사 패턴을 사용합니다 |
| `detect.path` | 대체 방법: 이 경로가 있으면 앱이 설치된 것으로 간주합니다 |
| `install.strategy` | `winget`(+ `wingetId`), `download`(+ https `url`, `arguments`) 또는 `browser`(+ https `browserUrl`) |
| `install.fallback` | 기본 방식이 실패했을 때 사용할 방식(보통 `browser`). 해당 방식의 필드도 필수입니다 |
| `install.notice` | 설치 전 확인 창에 표시되는 텍스트(예: Overwolf 설치 안내) |
| `install.timeoutSeconds` | 설치 프로그램이 종료된 후 앱이 나타날 때까지 기다리는 시간(종료 코드는 신뢰할 수 없음: NSIS 제거 프로그램은 비동기이고, Overwolf는 성공해도 1223을 반환). 필수, > 0 |
| `uninstall.mode` | `silent`(`QuietUninstallString` 또는 `UninstallString` + `/S` 사용) 또는 `interactive`(`UninstallString`을 그대로 실행하며 게시자가 자체 창을 표시) |
| `uninstall.dialogProcessNames` | 대화형 모드: 종료를 기다릴 게시자 창의 프로세스(Overwolf: `OWUninstallMenu`) |
| `uninstall.notice` | 제거 전 확인 창에 표시되는 텍스트(예: Overwolf 경고) |

## `config.json`

설정 폴더에 있습니다: `%LOCALAPPDATA%\hex-launcher\config.json`(설치 버전), `data\config.json`
(포터블 버전). 이전 버전에서는 `app\`에 있었으며, 첫 실행 시 자동으로 가져옵니다.

```json
{
  "riotClientPath": "C:\\Riot Games\\Riot Client\\RiotClientServices.exe",
  "productSettingsPath": "C:\\ProgramData\\Riot Games\\Metadata\\league_of_legends.live\\league_of_legends.live.product_settings.yaml",
  "companionApps": [
    { "id": "porofessor", "name": "Porofessor", "path": "C:\\Program Files (x86)\\Overwolf\\OverwolfLauncher.exe",
      "arguments": "-launchapp pibhbkkgefgheeglaeemkkfjlhidhcedalapdggh -from-startmenu" },
    { "id": "blitz", "name": "Blitz", "path": "C:\\Users\\<user>\\AppData\\Local\\Programs\\Blitz\\Blitz.exe", "arguments": "" }
  ]
}
```

백슬래시는 두 번 써야 합니다(`\\`). JSON이기 때문입니다. `companionApps`는 `manage-companion-app.ps1`이
카탈로그를 바탕으로 작성합니다. 카탈로그에 없는 앱도 직접 항목을 추가할 수 있습니다(`id`는 자유롭게 정하며
`-Companion`에서 사용됩니다). 이전 버전의 `config.json`(단일 `companionApp` 블록)은 다음에 읽을 때 자동으로
변환됩니다.

| 키 | 설명 |
|---|---|
| `riotClientPath` | `RiotClientServices.exe`의 경로. 기본 위치는 `C:\Riot Games\Riot Client\`입니다. |
| `productSettingsPath` | Riot이 LoL 언어를 저장하는 yaml 파일. 특수한 설치가 아니라면 항상 `C:\ProgramData\Riot Games\Metadata\…` 아래에 있습니다. |
| `companionApps[].id` | 바로 가기가 사용하는 식별자(`launch-lol.ps1 -Companion <id>`). |
| `companionApps[].name` | 스플래시에 표시되는 이름. 표시용입니다. |
| `companionApps[].path` | 실행할 파일. |
| `companionApps[].arguments` | 실행 인수. 없으면 빈 문자열 `""`. |
| `checkForUpdates` | 실행 시 업데이트 확인(*환영합니다* 페이지의 확인란). 없으면 → `true`. |
| `forcedTextLocale` | `setup.bat`에서 선택한 강제 텍스트 언어(예: `fr_FR`), 없으면 비어 있음. *바로 가기* 페이지에서 미리 선택하는 데 사용되며, 실제 선택은 바로 가기에 담깁니다(`-TextLocale`). |

`path`가 이 PC에 없으면 런처는 해당 앱을 건너뛰고 스플래시에 경고를 표시합니다.
게임은 그대로 시작됩니다. 바로 가기가 목록에 없는 `id`를 요청할 때도 마찬가지입니다.

**다른 Overwolf 앱**: `OverwolfLauncher.exe`는 그대로 두고 `-launchapp` 뒤의 식별자를 바꾸세요
(앱이 시작 메뉴에 만든 바로 가기의 속성에서 확인할 수 있습니다).

## 언어

Riot이 제공하는 모든 언어가 `locales.json`에 있으며 설치 시 선택할 수 있습니다. 바로 가기
이름은 `League of Legends XX`(XX = 코드의 국가 부분: `ja_JP` → JP, `ko_KR` → KR)이며, 보조 앱이 연결되어 있으면
뒤에 ` - <보조 앱>`이 붙습니다.

아이콘: 각 바로 가기에는 선택한 아이콘 세트에서 해당 언어의 국기 버전이 적용됩니다(`app/ico/<set>/hex-launcher-xx.ico`,
예: `ja_JP`는 `hex-launcher-jp.ico`). 국기가 없으면 → 세트의 기본 아이콘, 그다음 기본 세트를 사용합니다. 세트는
`setup.bat`의 *바로 가기* 페이지에서 선택하며(기본 아이콘 미리 보기 제공) `config.json`에 저장됩니다(`iconSet`).
스크립트 모드: `create-shortcuts.ps1 -IconSet classic`. `app/ico/`에 넣은 폴더에 `hex-launcher.ico`가
있으면 선택 가능한 세트가 됩니다. 기본 제공 세트는 번역된 이름으로 정해진 순서에 따라 표시되고
("공식 LoL + 배지", "공식 LoL, 배지 없음", "HL 로고 + 배지", "HL 로고", "클래식(양각)", "평면 국기 + HL 로고"), 추가한 세트는 그 뒤에
폴더 이름으로 표시됩니다. 새로 설치하면 `original-badges`가 미리 선택됩니다. `flat`은 계속 대체 세트로 쓰입니다(창
아이콘, 국기 없음, LoL을 찾을 수 없음).
보조 앱이 있는 바로 가기에는 오른쪽 위 모서리에 색상 배지도 표시됩니다. P Porofessor, B Blitz,
O OP.GG, M Mobalytics, D DPM이며, 설치 시 설정 폴더(`icons\<set>\companion\`)에 합성됩니다(32px 미만에서는 글자가 사라지고 색상만 남습니다).
배지 색상은 카탈로그의 색상입니다. 세트 폴더에 `badge-style.json`을 넣어 스타일을 바꿀 수 있습니다.
`{ "nightVeil": true, "reducedPalette": false }` — 국기의 어두운 베일 및/또는 축소된 팔레트입니다(`flat`은 베일을 사용하고,
`classic`은 둘 다 사용하지 않음). 두 기본 제공 세트 모두 새 세트의 템플릿으로 쓸 수 있도록 모든 키를 명시한 파일을 포함합니다.

두 “외부” 세트는 League of Legends의 원본 아이콘을 사용하며, 설치된 `LeagueClient.exe`에서 참조합니다
(폴더는 `RiotClientInstalls.json`에서 읽음). 프로젝트에 복사하거나 배포하는 일은 절대 없습니다.
- `original`: 배지 없는 아이콘(`IconLocation`이 바이너리를 가리킴). 이 경우 바로 가기는 이름으로만 구분됩니다.
- `original-badges`: 아이콘 위에 국가 배지(작은 국기, 원래의 공식 색상)를, 그 아래에 보조 앱
  배지를 얹습니다. 32px 미만에서는 국가 배지만 남습니다. 합성된 `.ico`는 설정 폴더의
  `icons\original-badges\companion\`에 저장되며, 이 PC에만 있고 릴리스에는 포함되지 않습니다.
이러한 세트는 `.ico`가 없는 폴더이며 `icon-source.json`으로 표시됩니다: `{ "source": "league-client", "badges": true }`.
`LeagueClient.exe`를 찾을 수 없으면 바로 가기에 기본 세트의 아이콘이 적용됩니다.

`logo-badges` 세트에는 국기가 없습니다. 기본 아이콘은 테두리 없이 확대하여 아래쪽에 맞춘 HL 로고뿐입니다.
각 바로 가기에는 `original-badges`와 마찬가지로 이 PC에서 합성한 국가 배지(강제 텍스트 모드에서는 대각선 분할)와
보조 앱 배지가 붙습니다. 표시 파일: `{ "source": "set-base", "badges": true }`. 아이콘을 다시 만들려면
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-logo-icon.ps1`을 실행하세요(`resvg` 필요).
`logo` 세트는 배지 없는 버전입니다. 설치 프로그램 아이콘(테두리 없이 가운데 놓인 HL 로고)을 쓰고 배지가 없으며, 바로 가기는
이름으로만 구분됩니다. 표시 파일: `{ "source": "set-base", "badges": false }`.

카탈로그에 없는 언어(새 Riot 로캘)의 경우:
1. yaml 파일의 `available_locales`에 나오는 정확한 코드로 `locales.json`에 줄을 추가합니다.
2. (선택 사항) `app/lib/flag.lib.ps1`의 `$FlagDrawings`에 국기 그림을 추가하고(아이콘과 국가 배지에
   사용됨) `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1 -Locales xx_XX`를 실행합니다.

## 강제 텍스트(음성과 텍스트를 서로 다른 언어로)

음성은 한 언어로, 게임 내 텍스트는 다른 언어로: `setup.bat`의 *바로 가기* 페이지에서
"게임 내 텍스트를 강제할 언어:"를 선택하고 텍스트 언어를 고르세요. 선택한 언어는 모두 음성 언어로 유지되며
일반 바로 가기도 그대로 남습니다. 두 번째 바로 가기 `League of Legends JP-FR`은 강제 텍스트로 게임을 시작하며, 아이콘은
대각선으로 분할됩니다(위쪽은 음성, 아래쪽은 텍스트).

> ⚠️ 이 모드는 게임 파일을 교체합니다. Riot은 파일 수정을 허용하지 않습니다. 계정이
> 제재를 받을 수 있으며, 최대 영구 정지까지 가능합니다. 사용에 따른 책임은 본인에게 있습니다.

강제 텍스트로 실행하는 동안 스플래시의 제목 아래에 "MODIFIED GAME FILES — TEXT: …"가 노란색으로 표시되고, 그 뒤에 텍스트 언어의 이름이 나옵니다(예: "TEXT: 日本語").

작동 방식: Riot에는 텍스트와 음성을 분리하는 설정이 없습니다. LoL 클라이언트가 열리고 파일 검사가 끝나면(약 15초,
스플래시에 "Texte du jeu en …" 표시), 런처가 음성 언어의 텍스트 파일
두 개(`Global`, `UI`)를 선택한 언어의 파일로 교체합니다. 이 파일은 설치된 버전과 정확히 일치하는 것으로 Riot의 공식
CDN에서 다운로드합니다(언어 및 패치당 ~4MB, `%LOCALAPPDATA%\hex-launcher\text\`에 캐시).
Riot이 서명한 원본 파일이며, 해당 언어를 쓰는 플레이어의 파일과 동일합니다. 원래 파일은
다음 실행 시 복원됩니다.

제한 사항:
- LoL 클라이언트(메뉴, 상점)는 음성 언어로 유지됩니다. 경기 중인 게임만 바뀝니다.
- 파일을 더 일찍 배치해도 소용없습니다. 클라이언트가 검사 중에 수정된 파일을 모두 복구합니다.
- Hex Launcher 바로 가기 없이 LoL을 시작하면(Riot Client에서 플레이), LoL 클라이언트가 열릴 때 파일을 검사하고
  원래 파일로 되돌립니다. 그러면 경기 전체가 음성 언어로 진행됩니다.
- 오프라인이거나 오류가 발생하면 경기는 음성 언어로 진행됩니다(설정 폴더의 `launch.log`에서 `TEXT` 줄 참조).
- 수동 시작에서는 **플레이**를 누르는 즉시 텍스트가 배치됩니다(최대 10분).

스크립트 모드: `create-shortcuts.ps1 -Locales ja_JP -TextLocale fr_FR`(이후 런처는
`launch-lol.ps1 -Locale ja_JP -TextLocale fr_FR`을 받습니다).

### 아이콘

`flat` 세트는 벡터 로고 `tools/logo/hex-launcher-logo.svg`(금색 테두리 + HL 모노그램 + 보석,
투명 배경)로 만듭니다. `tools/make-flag-icons.ps1`이 `resvg`로 256/128/64/48/32/16px로 렌더링하고,
GDI+로 그린 차분한 색조의 평면 국기(`app/lib/flag.lib.ps1`의 `$FlagDrawings`)를 테두리 안쪽에 맞게 잘라낸 다음 그 위에 합성하여 `app/ico/flat/`에 저장합니다. PATH에 `resvg`가 필요합니다
(`scoop install resvg`). 전체를 다시 만들려면 `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1`을 실행하세요
(`-Base`는 일반 파란색/녹색 아이콘만, `-PreviewDir`은 256px PNG도 생성). SVG 자체는
`python tools\logo\make-logo-svg.py`가 참조 그림 `tools/logo/hex-launcher-logo-drawing.png`에서 생성합니다
(Python 3, Pillow, numpy, 그리고 PATH의 `potrace`와 `resvg` 필요. `--preview DIR`은 검수용 시트를 저장). 로고가
돋보이도록 국기의 색조를 낮춥니다. 모든 국기 색상을 8색 팔레트(`$FlagPalette`)에 맞춘 다음 `$Background`가
`Saturation` 0.72와 어두운 베일(`VeilAlpha` 60/255)을 적용합니다.

## 작동 원리

Riot Client의 "언어" 설정은 게임이 아니라 런처의 언어만 바꿉니다. LoL 언어는
`product_settings.yaml`의 `settings.locale`에서 읽으며, Riot Client는 종료할 때마다 이 파일을 다시 씁니다.
그래서 런처는 다음 순서로 작업합니다.

1. 게임 클라이언트가 실행 중이면 닫습니다. Riot Client의 로컬 API를 통해 게임 세션을 깔끔하게
   종료합니다(Vanguard가 연결된 상태에서 프로세스를 강제 종료하는 것이 몇 차례 빠르게 재시작한 뒤 VAN 216을
   일으키는 원인입니다). 강제 종료는 최후의 수단입니다. Riot Client가 실행 중이 아니면 시작합니다.
2. Riot Client의 로컬 API로 언어를 설정하여 Riot Client가 직접 `settings.locale`을 쓰게 합니다
   (몰래 파일을 고쳐도 유지되지 않습니다. 몇 초 안에 메모리의 내용으로 다시 씁니다).
3. 같은 API로 게임 실행을 요청합니다(**플레이** 버튼과 같은 동작). 그런 다음 게임
   클라이언트가 실제로 나타나는지 확인한 뒤에야 성공으로 판단합니다.
4. 실패하면 수동 시작으로 넘어갑니다. 모든 Riot 프로세스를 닫고, `settings.locale`을 다시 쓰고
   (Riot이 관리하는 `default_locale`은 절대 건드리지 않음), `--launch-product`로 다시 실행하면 Riot Client에서
   **플레이**를 직접 누릅니다. 따라서 런처가 완전히 막히는 일은 없습니다. `-NoLocalApi`는 이 수동 시작을 강제합니다.
   대기가 길어지면(2분 초과) 스플래시에 **Force manual start**가 나타납니다. 한 번 클릭하면 이번 실행에만
   수동 시작으로 전환되며, 아무것도 기억하지 않습니다. 스플래시 오른쪽 위의 ✕는 다른 작업 없이
   런처만 중지합니다. 아무것도 닫지 않고 Riot과 게임은 그대로 유지되니 나중에 다시 시도하세요.
   5분 이내에 게임을 네 번 시작하면 게임을 어떻게 닫았든 Vanguard가 VAN 216 오류를 표시하고 클라이언트를
   닫습니다. 이 경우 Windows를 다시 시작해야 합니다. 스플래시는 세 번째 실행부터 경고합니다.
5. `config.json`의 다른 보조 앱을 닫은 다음, `-Companion`으로 지정된 앱이 있으면 실행합니다.

강제 텍스트(`-TextLocale`): 1단계 전에 이전에 배치한 파일을 원래대로 되돌립니다(언어를 바꾸기 전에).
3단계 이후(또는 4단계에서 **플레이**를 누른 후) 선택한 언어의 텍스트 파일을 배치합니다.

런처는 아무것도 기억하지 않으며, 매번 직접 실행을 시도합니다. PC에서 계속 실패하면
`setup.bat`에서 "수동 시작"(Riot 호환성 섹션)을 선택하세요. 그러면 런처가 바로 수동 시작으로 진행합니다.

## 문제 해결

- **게임이 이전 언어로 유지됨**: 언어를 다시 쓰는 동안 Riot Client가 아직 실행 중이었습니다.
  런처가 직접 닫지만, 프로세스가 멈춰 있으면 수동으로 닫고(트레이 아이콘 → 종료) 다시 시도하세요.
- **더블 클릭해도 아무 일도 일어나지 않음**: 폴더에서 PowerShell 터미널을 열고
  `.\app\launch-lol.ps1 -Locale ja_JP`를 실행하여 오류를 확인하세요(구성 파일 없음, 잘못된 경로 등).
- **스플래시나 창의 글자가 깨짐** (`Ã©`, `â€¦`): `.ps1` 파일이 BOM 없이 다시 저장되었습니다.
  모든 스크립트(`launch-lol.ps1`, `manage-companion-app.ps1`, `create-shortcuts.ps1`, `lib\*.ps1`)는
  **BOM이 있는 UTF-8**이어야 합니다(VS Code: 상태 표시줄 → 인코딩 → "인코딩하여 저장").
- **텍스트가 강제한 언어로 나오지 않음**: `launch.log`(설정 폴더)의 `TEXT` 줄을 확인하세요(오프라인, 패치
  진행 중, 음성 언어 미설치 등).
- **바로 가기 아이콘이 갱신되지 않음**: Windows 아이콘 캐시 때문입니다. 폴더에서 마우스 오른쪽 버튼 클릭 → 새로 고침,
  그래도 안 되면 로그아웃했다가 다시 로그인하세요.
- **"관리자 권한으로 실행하지 마세요"**: `setup.bat`을 관리자 권한으로 시작했습니다. 일반 권한으로 시작하세요.
- **"winget을 사용할 수 없습니다"**: 이 Windows에 앱 설치 관리자가 없습니다. Microsoft Store에서 설치하거나,
  도구가 브라우저에서 Blitz 다운로드 페이지를 열도록 하세요.
- **"제거 프로그램이 … 서명이 없습니다"**: 레지스트리에서 찾은 제거 프로그램에 예상한 게시자의 서명이 없습니다.
  도구는 이를 실행하지 않습니다. 대신 Windows의 "설치된 앱"에서 앱을 제거하세요.
- **"제거" 후에도 보조 앱이 남아 있음**: 게시자의 창을 확인하지 않고 닫았거나
  (Overwolf), 제거가 예상보다 오래 걸렸습니다. 다른 항목은 설치되지 않았습니다. `setup.bat`을 다시 실행하세요.
- **게임을 실행하지 않고 테스트**: `.\app\launch-lol.ps1 -Locale ja_JP -DryRun -YamlPath copy.yaml`은
  아무것도 닫거나 실행하지 않고 스플래시를 표시하고 사본을 다시 씁니다.
  `app\manage-companion-app.ps1 -DryRun`은 보조 앱 작업을 실행하지 않고 표시만 합니다.

## 신뢰

- **공개된 코드.** 모든 코드는 `app\`에 있는 일반 텍스트(PowerShell)이며 이 저장소와 동일합니다. `setup.bat`은 한 줄입니다.
- **PC 밖으로 나가는 것이 없습니다.** 계정도, 원격 분석도, 서버도 없습니다. 인터넷은 선택한 보조 앱,
  요청한 경우 League of Legends 공식 설치 프로그램, 강제 텍스트 모드의 텍스트 파일(Riot 공식 CDN)을 다운로드하고 GitHub에서 업데이트를 확인하는 데만
  사용됩니다(업데이트 확인은 끌 수 있음).
- **관리자 권한을 절대 사용하지 않습니다.** Windows 레지스트리는 읽기만 하고 쓰지 않습니다. 도구가 쓰는 것은 설정
  (`%LOCALAPPDATA%\hex-launcher\` 또는 `data\`), 바로 가기(바탕 화면, 시작 메뉴), 그리고 강제 텍스트 모드에서 게임의
  텍스트 파일 두 개뿐입니다.
- **클릭 없이는 아무 일도 하지 않습니다.** League of Legends는 해당 버튼을 클릭해야만 설치됩니다. 보조 앱은 *적용*을 누른 후에만 설치되거나 제거되며, 작업
  목록이 미리 표시됩니다.
- **게임을 수정하지 않습니다.** 단, 강제 텍스트 모드는 예외입니다. 언어는 Riot Client 자체 설정과 마찬가지로
  Riot Client의 로컬 API를 통해 변경됩니다.
- **검증할 수 있습니다.** 설치 프로그램과 zip의 SHA-256이 릴리스마다 게시되며, 자동
  업데이트는 일치하지 않는 파일을 모두 거부합니다. 유일한 바이너리 종속성은 공식 `libzstd.dll`이며, 로드하기 전에
  해시를 확인합니다.

## 폴더 내용

| 파일 | 역할 |
|---|---|
| `setup.bat` | **이 파일을 더블 클릭하세요**(이전 이름 `install.bat`): 설정 마법사를 엽니다(창 하나: 감지, 보조 앱, 바로 가기). 설치 버전: 시작 메뉴의 **Hex Launcher** 바로 가기 |
| `data/` | 포터블 버전 전용: `setup.bat` 옆에 있는 설정(`config.json`, 로그, 합성된 아이콘). 설치 버전: `%LOCALAPPDATA%\hex-launcher\` |
| `README.txt` | 빠른 시작 안내(11개 언어) |
| `app/` | 엔진 — 편집할 것이 없습니다 |
| `app/setup.ps1` | 설정 마법사(LoL 테마의 단일 창) |
| `app/locales.json` | 설치 시 제공되는 언어 카탈로그(Riot 코드 + 표시 이름) |
| `app/companion-apps.json` | 보조 앱 카탈로그: 각 앱의 감지, 설치, 제거, 실행 방법과 바이너리 서명자 |
| `app/launch-lol.ps1` | 런처: Riot Client를 닫고, 언어를 강제하고, 게임을 다시 실행합니다(+ `-Companion`으로 지정한 보조 앱) |
| `app/detect-config.ps1` | `setup.bat`이 호출: Riot과 이미 설치된 보조 앱을 감지합니다 |
| `app/manage-companion-app.ps1` | `setup.bat`이 호출: 보조 앱 선택, 없는 앱 설치, 요청 시 제거 |
| `app/create-shortcuts.ps1` | `setup.bat`이 호출: 언어 + 보조 앱 선택 후, 조합마다 `.lnk` 하나를 바탕 화면 및/또는 시작 메뉴에 생성(위치에 쓸 수 없으면 설정 폴더에 생성) |
| `app/remove-shortcuts.ps1` | 제거 프로그램이 호출: 바탕 화면과 시작 메뉴에서 이 사본의 바로 가기를 제거합니다 |
| `app/lib/app-data.lib.ps1` | 설정 폴더(설치 또는 포터블), 사본 종류, 이전 버전이 `app\`에 남긴 `config.json` 가져오기 |
| `app/lib/update.lib.ps1` / `update-prompt.lib.ps1` / `update-install.lib.ps1` | 업데이트: 최신 GitHub 릴리스, "업데이트 사용 가능" 창, SHA-256을 확인하는 다운로드 및 설치 |
| `app/lib/icon.lib.ps1` / `icon-badge.lib.ps1` | `.ico` 읽기/쓰기, 메모리에서 바이너리의 아이콘 읽기, 보조 앱 및 국가 배지 합성 |
| `app/lib/flag.lib.ps1` / `riot-install.lib.ps1` | GDI+로 그린 국기(아이콘과 국가 배지가 같은 정의를 사용), Riot의 공식 파일에서 읽는 Riot Client 및 `LeagueClient.exe` |
| `app/lib/riot-game-install.lib.ps1` | League of Legends 설치: 사용자 국가의 서버용 공식 설치 프로그램, 실행 전 서명 확인 |
| `app/lib/i18n.lib.ps1` / `app/i18n/` | 마법사 및 콘솔 번역: 언어마다 사전 하나(`fr.json`, `en.json`, `ja.json`…), 모두 같은 키 |
| `app/lib/companion-app.lib.ps1` | 공유 함수: 카탈로그, 레지스트리를 통한 감지(읽기 전용), 제거 명령, Authenticode 서명 확인 |
| `app/lib/launch-config.lib.ps1` | 공유 함수: `config.json` 읽기/쓰기, 이전 단일 앱 형식의 변환 |
| `app/lib/splash.lib.ps1` | 공유 애니메이션 스플래시(게임 실행, 보조 앱 설치) |
| `app/lib/forced-text.lib.ps1` / `riot-text-files.lib.ps1` / `riot-cdn.lib.ps1` | 강제 텍스트: 텍스트 파일 배치 및 복원, `Game.ok` 및 `Game.manifest` 읽기(읽기 전용)와 캐시, Riot CDN에서 범위 지정 다운로드 |
| `app/lib/zstd.lib.ps1` / `rman-reader.cs` / `native/libzstd.dll` | zstd 압축 해제(공식 DLL, 해시 확인) 및 Riot 패처의 RMAN 매니페스트 읽기 |
| `app/lib/icon-split.lib.ps1` | 강제 텍스트 바로 가기의 대각선 분할 아이콘 |
| `tests/` | Pester 테스트(`Invoke-Pester -Path tests`) |
| `tools/` | 개발 전용, 배포되지 않음: `make-release.ps1`, `fetch-libzstd.ps1`(공식 릴리스에서 `libzstd.dll`을 다시 다운로드하고 해시 확인), `make-flag-icons.ps1`(벡터 로고로 `flat` 아이콘 세트 재생성), `make-logo-icon.ps1`(`logo-badges` 세트의 아이콘 재생성), `watch-launch.ps1`(실제 환경 테스트: 게임을 실행하고 텍스트 파일 쓰기를 기록), `logo/make-logo-svg.py` + `logo/hex-launcher-logo-drawing.png` → `logo/hex-launcher-logo.svg`(원본 HL 로고, 기준 파일) |
| `app/ico/` | 아이콘 세트, 세트마다 폴더 하나: `flat/`(기본값: HL 로고 뒤의 평면 국기)와 `classic/`(이전의 양각 아이콘). 각각 기본 아이콘 + 언어별 국기 버전 하나(`hex-launcher-xx.ico`)를 포함합니다. 이 PC에서 합성한 국기 + 배지 아이콘은 설정 폴더(`icons\<set>\companion\`)에 저장됩니다. `original/`과 `original-badges/`에는 `icon-source.json` 표시 파일만 있습니다: 설치된 `LeagueClient.exe`에서 참조하는 게임의 원본 아이콘으로, 배지 없이 사용하거나 이 PC에서 합성한 국가 및 보조 앱 배지를 붙입니다. `logo-badges/`: 기본 아이콘 하나(테두리와 국기가 없는 HL 로고)이며, 이 PC에서 국가 및 보조 앱 배지를 그 위에 합성합니다. `logo/`: 설치 프로그램과 같은 아이콘, 배지 없음 |

## 개발

런처를 실행하는 데는 Windows 10/11 외에 아무것도 필요하지 않습니다. 기여하려면 다음이 필요합니다.

| 용도 | 도구 | 구하는 곳 |
|---|---|---|
| 스크립트 실행, WinForms UI, GDI+ 그리기 | Windows PowerShell 5.1, .NET Framework(`System.Drawing`, `System.Windows.Forms`) | Windows에 내장 |
| 테스트 | Pester 3.4 | Windows PowerShell 5.1에 포함 |
| `flat` 아이콘 세트 재생성(`tools/make-flag-icons.ps1`) | `resvg`(SVG → PNG) | `scoop install resvg` |
| `logo-badges` 세트의 아이콘 재생성(`tools/make-logo-icon.ps1`) | `resvg`(SVG → PNG) | `scoop install resvg` |
| 로고 SVG 재생성(`tools/logo/make-logo-svg.py`) | Python 3과 Pillow 및 numpy, `potrace`(PNG → SVG), `resvg` | `pip install pillow numpy` · `scoop install potrace resvg` |
| 설치 프로그램 빌드(`tools/make-release.ps1`) | Inno Setup 6 | `winget install --id JRSoftware.InnoSetup --exact` |
| 릴리스 게시(`tools/make-release.ps1 -Publish`) | GitHub CLI `gh`, 로그인된 상태 | `scoop install gh` 또는 https://cli.github.com |
| `libzstd.dll` 버전 변경(`tools/fetch-libzstd.ps1`) | 없음(PowerShell) | 공식 릴리스 https://github.com/facebook/zstd/releases |

`tools/`와 `tests/`의 모든 내용은 릴리스 zip에 포함되지 않습니다. 국기 색상은 `app/lib/palette.lib.ps1`의 축소된 팔레트와
색조 낮추기를 거치며, 보조 앱 배지는 이를 요청하는 세트(`badge-style.json`)에서만 어두운 베일 및/또는 축소된 팔레트를 적용합니다.

## 테스트

Pester 3.4는 Windows PowerShell 5.1에 포함되어 있어 설치할 것이 없습니다.
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Pester -Path tests"
```
설치 프로그램, 제거 프로그램, 네트워크, 레지스트리는 모의 객체로 대체됩니다. 테스트는 PC를 절대 건드리지 않습니다.

## claude_forge로 제작

이 런처는 [Claude Code](https://claude.com/claude-code)와
**[claude_forge](https://github.com/jeanchristoph/claude_forge)** 스킬로 개발되었습니다. 브랜치 기반 개발 워크플로로,
첫 코드를 쓰기 전에 검증하는 브리프, 구조화된 계획, 실시간으로 기록하는 결정 로그, 코드와 함께 작성하는
테스트로 이루어집니다. 추적 파일은 `.forge/`에 있습니다. 모든 브랜치가 브리프, 계획, 로그를 그곳에 보관하며 누구나
읽을 수 있습니다.
