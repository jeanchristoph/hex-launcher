# Hex Launcher

[English](README.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt.md) · **Polski** · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [한국어](README.ko.md)

> **Projekt niepowiązany z Riot Games.** Riot Games nie popiera ani nie sponsoruje tego projektu. League of Legends i Riot Games są znakami towarowymi lub zastrzeżonymi znakami towarowymi Riot Games, Inc.

> **Używasz na własne ryzyko.** To narzędzie nie jest oprogramowaniem Riot i używa się go na własne ryzyko: autor nie ponosi odpowiedzialności za jakiekolwiek sankcje nałożone na Twoje konto Riot (zawieszenie, ban) ani za jakiekolwiek inne szkody.

**Na razie tylko Windows** (Windows 10/11, PowerShell 5.1 w zestawie — macOS nie jest obsługiwany).

Pomocnik uruchamiania League of Legends dla systemu Windows: włączaj grę w wybranym języku
(japoński, francuski…) ze skrótu na pulpicie, z małym animowanym ekranem startowym i bez czarnego okna konsoli,
i zarządzaj **aplikacjami dodatkowymi** (Porofessor, Blitz, OP.GG, Mobalytics, DPM) — zaznacz te, które chcesz mieć,
a zostaną zainstalowane za Ciebie, i otrzymasz jeden skrót na każde połączenie język × aplikacja dodatkowa
(`League of Legends JP - Blitz`, `League of Legends JP - Porofessor`…).

> **Żadnego zbierania danych, żadnej telemetrii, żadnego konta.** Narzędzie komunikuje się tylko z Riot Client na Twoim komputerze, łączy się z internetem wyłącznie
> po zaznaczoną przez Ciebie aplikację dodatkową, aby zainstalować League of Legends, jeśli o to poprosisz, oraz aby sprawdzić, czy istnieje nowa wersja
> (można to wyłączyć), odmawia działania jako administrator i niczego nie instaluje bez Twojego kliknięcia. `setup.bat` to jedna linijka; cały kod jest zwykłym tekstem. Szczegóły: [Zaufanie](#zaufanie).

## Instalacja

1. Otwórz **[najnowsze wydanie](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, a następnie w sekcji *Assets* na dole strony pobierz **`hex-launcher-setup-x.y.z.exe`**.
2. Kliknij plik dwukrotnie. Jeśli pojawi się komunikat „System Windows ochronił ten komputer” (instalator nie jest podpisany): *Więcej informacji* → *Uruchom mimo to*.
3. Na końcu otwiera się kreator: wykrywanie, aplikacje dodatkowe, skróty. Potem uruchamiaj grę skrótami „League of Legends XX” z pulpitu lub z menu Start.

**Wersja przenośna** (bez instalacji, na przykład na pendrivie): pobierz **`hex-launcher-portable-x.y.z.zip`**, rozpakuj w dowolnym miejscu, a następnie kliknij dwukrotnie `setup.bat`.

Późniejsze aktualizacje są proponowane automatycznie przy uruchamianiu. Szczegóły: [Konfiguracja na nowym komputerze](#konfiguracja-na-nowym-komputerze).

## Konfiguracja na nowym komputerze

0. **[Pobierz najnowsze wydanie](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, do wyboru:
   - **Instalator** `hex-launcher-setup-x.y.z.exe` (zalecany): instaluje w `%LOCALAPPDATA%\Programs\hex-launcher`
     bez uprawnień administratora, dodaje **Hex Launcher** do menu Start oraz wpis w *Zainstalowane aplikacje*.
     Filtr Windows SmartScreen może wyświetlić „System Windows ochronił ten komputer”: instalator nie jest podpisany (certyfikat
     do podpisywania kodu kosztuje). Sprawdź jego skrót SHA-256, a następnie *Więcej informacji* → *Uruchom mimo to*;
   - **Wersja przenośna** `hex-launcher-portable-x.y.z.zip`: rozpakuj ją gdziekolwiek (Dokumenty, pendrive). Nic nie jest
     instalowane; ustawienia pozostają w `data\`, obok `setup.bat`, i wędrują razem z folderem.

   Możesz też sklonować repozytorium.
1. Wersja przenośna: skopiuj folder w dowolne miejsce — **bez** jego folderu `data\`, jeśli pochodzi z innego komputera, aby
   wykrywanie mogło zadziałać.
2. Kliknij dwukrotnie **`setup.bat`** albo **Hex Launcher** w menu Start (wersja zainstalowana) — nigdy
   „Uruchom jako administrator”: narzędzie celowo odmawia. Jedno okno, trzy kroki:
   - **[1/3] Wykrywanie** — znajduje Riot Client (przez `RiotClientInstalls.json`, oficjalny plik Riot) i wszystkie
     już zainstalowane aplikacje dodatkowe z katalogu, po czym zapisuje `config.json` (nigdy nie nadpisuje istniejącego
     pliku: ręczne ustawienia są zachowane). Obie ścieżki Riot są pokazane w edytowalnych polach z przyciskiem *Przeglądaj…*:
     błędną ścieżkę poprawia się na miejscu, zapisuje ją *Dalej*, a do czasu wskazania prawdziwego pliku pozostaje oznaczona na czerwono.
     Jeśli gra League of Legends nie jest zainstalowana, przycisk proponuje jej instalację: oficjalny instalator Riot jest pobierany, jego
     podpis sprawdzany, a następnie instalator zostaje uruchomiony. Samą grę instaluje się potem z Riot Client, po zalogowaniu się na
     swoje konto;
   - **[2/3] Aplikacje dodatkowe** — okno z listą wszystkich aplikacji z katalogu i polami wyboru, wstępnie zaznaczonymi według
     poprzedniego wyboru (lub tego, co jest zainstalowane). Brakujące zaznaczone aplikacje zostają zainstalowane. Osobne pole,
     **domyślnie niezaznaczone**, pozwala także odinstalować obecne aplikacje, które nie są zaznaczone. Potwierdzenie wymienia
     dokładnie, co się stanie; „Anuluj” pozostawia wszystko bez zmian;
   - **[3/3] Skróty** — okno, w którym zaznacza się języki (za pierwszym razem wstępnie zaznaczone są JP i język wybrany w lewym dolnym rogu kreatora, a jeśli LoL nie ma w nim głosów — francuski; lista wymuszonego tekstu także domyślnie proponuje ten język) oraz aplikacje
     dodatkowe do połączenia. Jeden skrót na każde połączenie język × aplikacja dodatkowa powstaje na pulpicie, w menu Start
     (folder Hex Launcher) lub w obu miejscach, zależnie od pól „Położenie skrótów” (domyślnie oba). Odznaczenie
     położenia usuwa z niego skróty tego launchera. Nazwa: `League of Legends JP - Blitz`; bez zaznaczonej aplikacji
     dodatkowej po prostu `League of Legends JP`. Nieaktualne skróty tego launchera są usuwane. Jeśli w danym położeniu nie można
     zapisywać (folder chroniony, OneDrive…), skróty powstają w folderze ustawień. W menu Start
     skróty widać tylko we „Wszystkie aplikacje” i w wyszukiwaniu. Aby je przypiąć: kliknij prawym przyciskiem → Przypnij do menu Start. Obok trafia skrót **Hex Launcher** (ikona koła zębatego):
     otwiera on ponownie ten kreator.
3. Kliknij dwukrotnie skrót z wybranym językiem i aplikacją dodatkową.

Aby później dodać lub usunąć języki albo aplikacje dodatkowe: kliknij dwukrotnie **Hex Launcher** (lub uruchom
ponownie `setup.bat`).

Sam kreator mówi po **francusku, angielsku, japońsku, hiszpańsku, niemiecku, włosku, portugalsku (Brazylia), polsku, turecku,
rosyjsku i koreańsku**: otwiera się w języku wyświetlania systemu Windows
(po angielsku przy każdym innym języku), a selektor na dole lewej kolumny przełącza go w dowolnej chwili
bez utraty zaznaczeń. Aby wymusić język: `powershell -File app\setup.ps1 -Language ja`
(to samo `-Language fr|en|ja|es|de|it|pt|pl|tr|ru|ko` działa w `detect-config.ps1`, `manage-companion-app.ps1` i `create-shortcuts.ps1`).

Jeśli wykrywanie się pomyliło: uruchom ponownie `setup.bat` i popraw ścieżkę na stronie *Witaj* — nigdy nie trzeba otwierać
`config.json`. Aby wymusić nowe wykrywanie: usuń `config.json` z folderu ustawień i uruchom ponownie.

Przy pierwszym uruchomieniu w nowym języku Riot Client pobiera pakiet tekstu i głosów
(kilkaset MB). To normalne.

## Aktualizacje

Przy każdym uruchomieniu (skrót do gry lub kreator) Hex Launcher pyta GitHuba o najnowszą opublikowaną wersję: jedno
zapytanie do `api.github.com`, bez wysyłania danych, najwyżej 2 sekundy, podczas ekranu ładowania. Jeśli istnieje nowsza
wersja, okno proponuje jej instalację. *Zainstaluj* pobiera ją, sprawdza jej skrót SHA-256 opublikowany przez GitHuba, instaluje,
a następnie wznawia uruchamianie. *Później* uruchamia grę bez zmian. Pole „Nie pytaj ponownie aż do następnej wersji”
wycisza tę wersję; następna zostanie zaproponowana.

Wersja zainstalowana aktualizuje się przez swój instalator. Wersja przenośna podmienia swoje pliki na miejscu, nie
ruszając `data\`; jeśli w jej folderze nie można zapisywać, przycisk otwiera stronę pobierania.

Aby całkowicie wyłączyć sprawdzanie: odznacz „Sprawdzaj aktualizacje przy uruchamianiu” na stronie *Witaj*. Bez sieci
nic się nie wyświetla. Klon repozytorium niczego nie sprawdza.

## Odinstalowanie

Wersja zainstalowana: *Ustawienia → Zainstalowane aplikacje → Hex Launcher → Odinstaluj*. Skróty z pulpitu i menu Start zostają
usunięte; ustawienia (`%LOCALAPPDATA%\hex-launcher\`) pozostają na wypadek ponownej instalacji. Wersja przenośna: usuń skróty
z pulpitu, folder Hex Launcher z menu Start, a następnie folder launchera.

## Aplikacje dodatkowe

Kilka aplikacji dodatkowych może istnieć obok siebie; każdy skrót uruchamia po grze dokładnie jedną z nich i
**najpierw zamyka pozostałe** (dwie nakładki naraz wchodzą w konflikt) — skrót bez aplikacji dodatkowej zamyka wszystkie.
W przypadku Porofessora oznacza to zamknięcie klienta Overwolf.
Nic nigdy nie jest odinstalowywane, chyba że zaznaczysz pole odinstalowania (lub podasz `-UninstallOthers`).

| Aplikacja | Instalacja | Odinstalowanie |
|---|---|---|
| **Porofessor** (Overwolf) | Oficjalny instalator Overwolf, cichy (~10 s), gdy Overwolf jest już obecny. Bez Overwolf pojawia się okno jego instalatora: postępuj zgodnie z nim (~1 min, prawdopodobny monit UAC) | **Interaktywne**: Overwolf otwiera własne menu odinstalowania z zaznaczonymi *Overwolf* **i** *Porofessor*. Odznacz Overwolf, jeśli używasz go do innych aplikacji, a następnie kliknij Uninstall. Narzędzie nigdy nie decyduje za Ciebie |
| **Blitz** | `winget install Blitz.Blitz`, cicha (~15 s) | Ciche |
| **OP.GG** | Oficjalny instalator z `op.gg`, cichy (~10 s) | Ciche |
| **Mobalytics** | Oficjalny samodzielny instalator z `mobalytics.gg`, cichy (~10 s) | Ciche |
| **DPM** | Oficjalny samodzielny instalator z `dpm.lol`, cichy (~12 s) | Ciche |

Zasady bezpieczeństwa, wszystkie egzekwowane przez kod:
- narzędzie odmawia działania z podwyższonymi uprawnieniami (administrator) — instalatory działają na poziomie użytkownika, a polecenia odinstalowania są odczytywane
  z rejestru użytkownika, który może zmienić każdy Twój program;
- każdy uruchamiany plik binarny — pobrany instalator **lub** dezinstalator odczytany z rejestru — musi mieć
  ważny podpis Authenticode wystawiony dla wydawcy podanego w katalogu (`Overwolf Ltd`/IL, `OP.GG`/KR,
  `Swift Media Entertainment, Inc.`/US dla Blitz, `GAMERS NET, INC.`/US dla Mobalytics, `DPMLOL SAS`/FR dla DPM) albo dla `Riot Games, Inc.`/US w przypadku instalatora League of Legends. Brak podpisu lub inny wydawca →
  odmowa, z komunikatem odsyłającym do „Zainstalowane aplikacje” w systemie Windows;
- samo narzędzie nigdy nie zapisuje w rejestrze systemu Windows: jedynie **odczytuje** klucze `Uninstall`;
- jeśli instalator uruchamia potem aplikację (Mobalytics), zostaje ona zamknięta — aplikacja startuje razem z grą.

Jeśli automatyczna instalacja jest niemożliwa (brak winget, brak sieci), zamiast tego w przeglądarce otwiera się oficjalna strona
pobierania: zainstaluj aplikację samodzielnie, a launcher uwzględni ją, gdy tylko się pojawi.

Po odinstalowaniu aplikacji platformy Overwolf program Overwolf otwiera w przeglądarce stronę z ankietą; po prostu ją zamknij.

Użycie w skryptach (wdrożenia):
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz,opgg                   # okno potwierdzenia
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz -UninstallOthers -Force # bez żadnego okna
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps none -DryRun                 # pokazuje, co by się stało
powershell -NoProfile -ExecutionPolicy Bypass -File app\create-shortcuts.ps1 -Locales ja_JP,ko_KR -Companions blitz,opgg
```
Identyfikatory: `porofessor`, `blitz`, `opgg`, `mobalytics`, `dpm`, `none`. Kody wyjścia: 0 ok · 1 błąd · 2 anulowano lub odmówiono.

### Dodawanie aplikacji do katalogu

Jeden wpis w `companion-apps.json`; kolejność na liście to priorytet wykrywania.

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

| Klucz | Opis |
|---|---|
| `badge.glyph` / `badge.color` / `badge.glyphColor` | Znaczek na skrótach tej aplikacji: jedna litera (najwyżej dwie) na kolorowym kółku `#RRGGBB`, rysowany przez launcher — nigdy logo innej firmy. `glyphColor` (opcjonalny) ustala kolor litery; w przeciwnym razie jest ona ciemna na jasnym kółku i biała na ciemnym. Brak znaczka lub nieprawidłowy znaczek: skrót zachowuje zwykłą ikonę z flagą |
| `signer.organization` / `signer.country` | `O=` i `C=` certyfikatu podpisywania kodu wydawcy, dokładnie i z uwzględnieniem wielkości liter. Odczytasz je przez `Get-AuthenticodeSignature <exe>` → `SignerCertificate.Subject`. Wymagane dla każdej aplikacji: bez nich instalatory i dezinstalatory są odrzucane |
| `processNames` | Procesy zamykane przed odinstalowaniem oraz po instalacji, która uruchomiła aplikację |
| `launch.path` / `launch.arguments` | To, co launcher uruchamia po grze. Zmienne środowiskowe `%VAR%` są rozwijane |
| `detect.registryDisplayNamePattern` | Wyrażenie regularne porównywane z `DisplayName` w kluczach rejestru `Uninstall` (HKLM, HKLM\WOW6432Node, HKCU). OP.GG i Mobalytics umieszczają w nazwie swoją wersję, stąd wzorce oparte na początku nazwy |
| `detect.path` | Metoda zastępcza: aplikacja jest uznawana za zainstalowaną, jeśli ta ścieżka istnieje |
| `install.strategy` | `winget` (+ `wingetId`), `download` (+ `url` w https, `arguments`) lub `browser` (+ `browserUrl` w https) |
| `install.fallback` | Strategia używana, gdy główna zawiedzie (zwykle `browser`); jej własne pola również są wymagane |
| `install.notice` | Tekst pokazywany w potwierdzeniu przed instalacją (np. uwaga o instalatorze Overwolf) |
| `install.timeoutSeconds` | Jak długo czekać na pojawienie się aplikacji po zakończeniu instalatora (kody wyjścia są zawodne: dezinstalatory NSIS są asynchroniczne, a Overwolf zwraca 1223 nawet po sukcesie). Wymagane, > 0 |
| `uninstall.mode` | `silent` (używa `QuietUninstallString` albo `UninstallString` + `/S`) lub `interactive` (uruchamia `UninstallString` bez zmian, wydawca pokazuje własne okno) |
| `uninstall.dialogProcessNames` | Tryb interaktywny: procesy okna wydawcy, na które trzeba czekać (Overwolf: `OWUninstallMenu`) |
| `uninstall.notice` | Tekst pokazywany w potwierdzeniu przed odinstalowaniem (np. ostrzeżenie dotyczące Overwolf) |

## `config.json`

W folderze ustawień: `%LOCALAPPDATA%\hex-launcher\config.json` (wersja zainstalowana), `data\config.json`
(wersja przenośna). Wcześniejsza wersja trzymała go w `app\`: jest przejmowany przy pierwszym uruchomieniu.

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

Ukośniki odwrotne muszą być podwojone (`\\`) — to JSON. `companionApps` jest zapisywane przez `manage-companion-app.ps1` na podstawie
katalogu; nadal możesz ręcznie dodać wpis dla aplikacji spoza katalogu (dowolne wybrane `id`,
używane przez `-Companion`). `config.json` ze starszej wersji (pojedynczy blok `companionApp`) jest migrowany
automatycznie przy następnym odczycie.

| Klucz | Opis |
|---|---|
| `riotClientPath` | Ścieżka do `RiotClientServices.exe`. Domyślnie w `C:\Riot Games\Riot Client\`. |
| `productSettingsPath` | Plik yaml, w którym Riot przechowuje język LoL. Zawsze w `C:\ProgramData\Riot Games\Metadata\…`, chyba że instalacja jest nietypowa. |
| `companionApps[].id` | Identyfikator używany przez skróty (`launch-lol.ps1 -Companion <id>`). |
| `companionApps[].name` | Nazwa pokazywana na ekranie startowym. Kosmetyczna. |
| `companionApps[].path` | Plik wykonywalny do uruchomienia. |
| `companionApps[].arguments` | Argumenty uruchomienia. Pusty ciąg `""`, jeśli ich brak. |
| `checkForUpdates` | Sprawdzanie aktualizacji przy uruchamianiu (pole wyboru na stronie *Witaj*). Brak → `true`. |
| `forcedTextLocale` | Język wymuszonego tekstu wybrany w `setup.bat` (np. `fr_FR`), w przeciwnym razie puste. Służy do wstępnego wybrania go na stronie *Skróty*; sam wybór niosą skróty (`-TextLocale`). |

Jeśli `path` nie istnieje na komputerze, launcher ją pomija i pokazuje ostrzeżenie na ekranie startowym —
gra i tak się uruchamia. Tak samo, gdy skrót żąda `id`, którego nie ma na liście.

**Inna aplikacja Overwolf**: zachowaj `OverwolfLauncher.exe` i zmień identyfikator po `-launchapp`
(widoczny we właściwościach skrótu utworzonego przez aplikację w menu Start).

## Języki

Wszystkie języki oferowane przez Riot są w `locales.json` i można je zaznaczyć podczas instalacji. Skrót
nazywa się `League of Legends XX` (XX = część kodu oznaczająca kraj: `ja_JP` → JP, `ko_KR` → KR), a po nim następuje
` - <aplikacja dodatkowa>`, jeśli jest dołączona.

Ikona: każdy skrót dostaje wariant z flagą swojego języka z wybranego zestawu ikon (`app/ico/<set>/hex-launcher-xx.ico`,
np. `hex-launcher-jp.ico` dla `ja_JP`); brak flagi → ikona bazowa zestawu, potem zestaw domyślny. Zestaw wybiera się na
stronie *Skróty* w `setup.bat` (z podglądem ikony bazowej) i jest on zapamiętywany w `config.json` (`iconSet`);
w trybie skryptowym: `create-shortcuts.ps1 -IconSet classic`. Każdy folder umieszczony w `app/ico/`, który zawiera
`hex-launcher.ico`, staje się zestawem do wyboru. Dostarczone zestawy są wymienione w stałej kolejności, pod przetłumaczoną nazwą
(„Oficjalna LoL + znaczki”, „Oficjalna LoL, czysta”, „Logo HL + znaczki”, „Logo HL”, „Klasyczna (wypukła)”, „Płaska flaga + logo HL”); dodany zestaw pojawia się po nich,
pod nazwą swojego folderu. Przy nowej instalacji wstępnie wybrany jest `original-badges`; `flat` pozostaje zestawem zastępczym (ikona
okna, brak flagi, nie znaleziono LoL).
Skrót z aplikacją dodatkową ma też kolorowy znaczek w prawym górnym rogu — P Porofessor, B Blitz,
O OP.GG, M Mobalytics, D DPM — składany podczas instalacji w folderze ustawień (`icons\<set>\companion\`) (poniżej 32 px litera znika, kolor zostaje).
Kolory znaczków pochodzą z katalogu; zestaw może je stylizować plikiem `badge-style.json` w swoim folderze:
`{ "nightVeil": true, "reducedPalette": false }` — nocna zasłona flag i/lub ich ograniczona paleta (`flat` używa zasłony,
`classic` żadnego z nich). Oba dostarczone zestawy zawierają ten plik z wypisanymi wszystkimi kluczami, jako wzór dla nowych zestawów.

Dwa zestawy „zewnętrzne” używają oryginalnej ikony League of Legends, wskazywanej w zainstalowanym `LeagueClient.exe`
(folder odczytany z `RiotClientInstalls.json`) — nigdy nie jest ona kopiowana do projektu ani rozpowszechniana:
- `original`: sama ikona (`IconLocation` wskazuje na plik binarny). Skróty różnią się wtedy tylko nazwą.
- `original-badges`: ikona ze znaczkiem kraju na wierzchu (miniaturowa flaga, surowe oficjalne kolory), a pod nim
  znaczek aplikacji dodatkowej; poniżej 32 px zostaje tylko znaczek kraju. Złożony plik `.ico` jest zapisywany w
  `icons\original-badges\companion\` w folderze ustawień, lokalnie na tym komputerze i poza wydaniem.
Taki zestaw to folder bez żadnego `.ico`, oznaczony plikiem `icon-source.json`: `{ "source": "league-client", "badges": true }`.
Jeśli nie można znaleźć `LeagueClient.exe`, skróty dostają ikony zestawu domyślnego.

Zestaw `logo-badges` nie ma flagi: jego ikona bazowa to samo logo HL, bez ramki, powiększone i wyrównane do dołu.
Każdy skrót dostaje znaczek kraju (podzielony po przekątnej w trybie wymuszonego tekstu) i znaczek aplikacji dodatkowej, składane na tym
komputerze tak jak w `original-badges`; znacznik `{ "source": "set-base", "badges": true }`. Ikonę odbudujesz przez
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-logo-icon.ps1` (wymagany `resvg`).
Zestaw `logo` to jego prosta wersja: ikona instalatora (wyśrodkowane logo HL, bez ramki), bez znaczków; skróty różnią się
tylko nazwą. Znacznik `{ "source": "set-base", "badges": false }`.

Dla języka, którego brakuje w katalogu (nowy język Riot):
1. dodaj wiersz do `locales.json` z dokładnym kodem, takim jak w `available_locales` pliku yaml;
2. (opcjonalnie) dodaj rysunek flagi do `$FlagDrawings` w `app/lib/flag.lib.ps1` (używany przez ikony i znaczek
   kraju) i uruchom `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1 -Locales xx_XX`.

## Wymuszony tekst (głosy i tekst w dwóch językach)

Głosy w jednym języku, tekst w grze w innym: na stronie *Skróty* w `setup.bat` zaznacz
„Wymuś tekst w grze w języku:” i wybierz język tekstu. Każdy zaznaczony język pozostaje językiem głosów i zachowuje swój
zwykły skrót; drugi skrót, `League of Legends JP-FR`, uruchamia grę z wymuszonym tekstem, a jego ikona jest podzielona
po przekątnej (głosy u góry, tekst u dołu).

> ⚠️ Ten tryb podmienia pliki gry. Riot nie zezwala na modyfikowanie plików: na konto może zostać
> nałożona kara, z banem włącznie. Na własne ryzyko.

Podczas uruchamiania z wymuszonym tekstem ekran startowy pokazuje pod tytułem żółty napis „MODIFIED GAME FILES — TEXT: …”, a po nim nazwę języka tekstu (np. „TEXT: 日本語”).

Jak to działa: żadne ustawienie Riot nie rozdziela tekstu i głosów. Gdy klient LoL jest już otwarty i zakończył sprawdzanie plików (około piętnastu
sekund, ekran startowy pokazuje „Texte du jeu en …”), launcher podmienia dwa
pliki tekstowe języka głosów (`Global`, `UI`) na pliki wybranego języka, pobrane z oficjalnego CDN
Riot dla dokładnie zainstalowanej wersji (~4 MB na język i na patch, w pamięci podręcznej `%LOCALAPPDATA%\hex-launcher\text\`).
Są to oryginalne pliki podpisane przez Riot, identyczne z plikami osoby grającej w tym języku. Pierwotne pliki
są przywracane przy następnym uruchomieniu.

Ograniczenia:
- klient LoL (menu, sklep) pozostaje w języku głosów: zmienia się tylko sama rozgrywka;
- wcześniejsze umieszczenie plików nic nie daje: klient naprawia każdy zmodyfikowany plik podczas sprawdzania;
- LoL uruchomiony bez skrótu Hex Launcher (Riot Client, potem Graj): przy otwarciu klient LoL sprawdza swoje pliki
  i przywraca pierwotne; mecz toczy się wtedy w całości w języku głosów;
- bez sieci lub w razie błędu mecz toczy się w języku głosów (wiersz `TEXT` w `launch.log`, folder ustawień);
- przy uruchamianiu ręcznym tekst jest umieszczany, gdy tylko naciśniesz **Graj** (najwyżej 10 min).

W trybie skryptowym: `create-shortcuts.ps1 -Locales ja_JP -TextLocale fr_FR` (launcher otrzymuje wtedy
`launch-lol.ps1 -Locale ja_JP -TextLocale fr_FR`).

### Ikony

Zestaw `flat` powstaje z wektorowego logo `tools/logo/hex-launcher-logo.svg` (złota ramka + monogram HL + klejnot,
przezroczyste tło): `tools/make-flag-icons.ps1` renderuje je przez `resvg` w rozmiarach 256/128/64/48/32/16 px i nakłada
na płaską, stonowaną flagę narysowaną w GDI+ (`$FlagDrawings` w `app/lib/flag.lib.ps1`) i przyciętą do wnętrza ramki, do `app/ico/flat/`. Wymaga `resvg` w PATH
(`scoop install resvg`); wszystko odtworzysz przez `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1`
(`-Base` tylko dla zwykłych niebiesko-zielonych ikon, `-PreviewDir`, aby otrzymać także pliki PNG 256 px). Sam SVG jest tworzony przez
`python tools\logo\make-logo-svg.py` z rysunku wzorcowego `tools/logo/hex-launcher-logo-drawing.png`
(Python 3, Pillow, numpy, `potrace` i `resvg` w PATH; `--preview DIR` zapisuje arkusze kontrolne). Flaga jest stonowana, aby
logo się wyróżniało: każdy kolor flagi jest sprowadzany do palety 8 kolorów (`$FlagPalette`), a następnie `$Background`
stosuje `Saturation` 0.72 i nocną zasłonę (`VeilAlpha` 60/255).

## Jak to działa

Ustawienie „Język” w Riot Client zmienia tylko launcher Riot, a nie grę. Język LoL jest odczytywany
z `settings.locale` w `product_settings.yaml`, który Riot Client zapisuje od nowa przy każdym zamknięciu.
Dlatego launcher wykonuje kolejno:

1. Zamyka klienta gry, jeśli działa — przez lokalne API Riot Client, które kończy sesję gry
   w czysty sposób (to zabicie procesu, gdy podpięty jest do niego Vanguard, wywołuje VAN 216 po kilku szybkich
   ponownych uruchomieniach); zabicie procesu to ostateczność. Riot Client zostaje uruchomiony, jeśli nie działa.
2. Ustawia język przez lokalne API Riot Client, tak aby sam zapisał `settings.locale`
   (zapisanie tego pliku za jego plecami nie jest trwałe: w ciągu kilku sekund nadpisuje go z pamięci).
3. Prosi go o grę przez to samo API — to samo robi przycisk **Graj** — a potem sprawdza, czy klient
   gry naprawdę się pojawił, zanim uzna to za sukces.
4. W przeciwnym razie przejmuje uruchamianie ręczne: wszystkie procesy Riot zamknięte, `settings.locale` zapisane od nowa
   (`default_locale`, zarządzane przez Riot, nigdy nie jest ruszane), ponowne uruchomienie z `--launch-product`, a przycisk
   **Graj** w Riot Client naciskasz samodzielnie: launcher nigdy nie kończy się twardą awarią. `-NoLocalApi` wymusza to uruchamianie ręczne.
   Gdy oczekiwanie się przeciąga (ponad 2 min), ekran startowy proponuje **Force manual start**: jedno kliknięcie przełącza na
   uruchamianie ręczne tylko dla tego uruchomienia — nic nie jest zapamiętywane. ✕ w prawym górnym rogu ekranu startowego zatrzymuje
   launcher i nie robi nic więcej — nic nie jest zamykane, Riot i gra pozostają bez zmian, spróbuj ponownie później.
   Od czterech uruchomień gry w mniej niż pięć minut Vanguard pokazuje błąd VAN 216 i zamyka klienta, niezależnie od tego,
   jak gra została zamknięta. Konieczne jest wtedy ponowne uruchomienie systemu Windows — ekran startowy ostrzega od trzeciego uruchomienia.
5. Zamyka pozostałe aplikacje dodatkowe z `config.json`, a następnie uruchamia tę wskazaną przez `-Companion`, jeśli ją podano.

Wymuszony tekst (`-TextLocale`): przed krokiem 1 poprzednia podmiana jest cofana (przed jakąkolwiek zmianą języka);
po kroku 3 — lub 4, po naciśnięciu **Graj** — umieszczane są pliki tekstowe wybranego języka.

Launcher niczego nie zapamiętuje: bezpośrednie uruchomienie jest próbowane za każdym razem. Jeśli na Twoim komputerze stale zawodzi,
zaznacz „Uruchamianie ręczne” (sekcja Zgodność z Riot) w `setup.bat` — launcher przechodzi wtedy od razu do niego.

## Rozwiązywanie problemów

- **Gra pozostaje w starym języku**: Riot Client nadal działał podczas zapisu.
  Launcher sam go zamyka, ale jeśli proces się zawiesił, zamknij go ręcznie (ikona w zasobniku → Zakończ) i spróbuj ponownie.
- **Po dwukrotnym kliknięciu nic się nie dzieje**: otwórz terminal PowerShell w folderze i uruchom
  `.\app\launch-lol.ps1 -Locale ja_JP`, aby zobaczyć błąd (nie znaleziono pliku konfiguracji, zła ścieżka…).
- **Zniekształcone znaki na ekranie startowym lub w oknach** (`Ã©`, `â€¦`): plik `.ps1` zapisano ponownie bez BOM.
  Każdy skrypt (`launch-lol.ps1`, `manage-companion-app.ps1`, `create-shortcuts.ps1`, `lib\*.ps1`) musi być w
  **UTF-8 z BOM** (VS Code: pasek stanu → kodowanie → „Save with Encoding”).
- **Tekst nie jest w wymuszonym języku**: przeczytaj wiersze `TEXT` w `launch.log` (folder ustawień) (brak sieci, trwająca
  aktualizacja gry, język głosów jeszcze niezainstalowany…).
- **Nieaktualna ikona skrótu**: pamięć podręczna ikon systemu Windows. Kliknij prawym przyciskiem → Odśwież w folderze,
  a jeśli to nie pomoże, wyloguj się i zaloguj ponownie.
- **„Nie uruchamiaj jako administrator”**: `setup.bat` został uruchomiony z podwyższonymi uprawnieniami. Uruchom go w zwykły sposób.
- **„winget jest niedostępny”**: w tym systemie Windows brakuje App Installer. Zainstaluj go z Microsoft Store
  albo pozwól narzędziu otworzyć stronę pobierania Blitz w przeglądarce.
- **„dezinstalator … nie jest podpisany”**: dezinstalator znaleziony w rejestrze nie jest podpisany przez oczekiwanego wydawcę;
  narzędzie go nie uruchomi. Odinstaluj aplikację przez „Zainstalowane aplikacje” w systemie Windows.
- **Aplikacja dodatkowa jest nadal obecna po „Odinstaluj”**: okno wydawcy zostało zamknięte bez
  potwierdzenia (Overwolf) albo odinstalowanie trwało dłużej, niż oczekiwano. Nic innego nie zainstalowano; uruchom ponownie `setup.bat`.
- **Test bez uruchamiania gry**: `.\app\launch-lol.ps1 -Locale ja_JP -DryRun -YamlPath copy.yaml`
  pokazuje ekran startowy i zapisuje zmiany w kopii, niczego nie zamykając ani nie uruchamiając.
  `app\manage-companion-app.ps1 -DryRun` pokazuje działania dotyczące aplikacji dodatkowych bez ich wykonywania.

## Zaufanie

- **Otwarty kod.** Cały kod jest zwykłym tekstem (PowerShell) w `app\`, identycznym z tym repozytorium; `setup.bat` to jedna linijka.
- **Nic nie opuszcza Twojego komputera.** Żadnego konta, żadnej telemetrii, żadnego serwera. Internet służy tylko do pobrania zaznaczonej przez Ciebie aplikacji
  dodatkowej, oficjalnego instalatora League of Legends, jeśli o to poprosisz, plików tekstowych trybu wymuszonego tekstu (oficjalny CDN Riot) oraz do sprawdzania aktualizacji na GitHubie (można to
  wyłączyć).
- **Nigdy jako administrator.** Rejestr systemu Windows jest odczytywany, nigdy zapisywany. Narzędzie zapisuje tylko swoje ustawienia
  (`%LOCALAPPDATA%\hex-launcher\` lub `data\`), skróty (pulpit, menu Start) oraz, w trybie wymuszonego tekstu, dwa pliki
  tekstowe gry.
- **Nic bez Twojego kliknięcia.** League of Legends instaluje się tylko po kliknięciu odpowiedniego przycisku. Aplikacja dodatkowa jest instalowana lub odinstalowywana dopiero po *Zastosuj*, a lista
  działań jest pokazywana wcześniej.
- **Gra nie jest modyfikowana**, z wyjątkiem trybu wymuszonego tekstu: język przechodzi przez lokalne API Riot Client,
  tak jak jego własne ustawienie.
- **Możliwość weryfikacji.** SHA-256 instalatora i pliku zip jest publikowany przy każdym wydaniu, a automatyczna
  aktualizacja odrzuca każdy plik, który się nie zgadza. Jedyna zależność binarna: oficjalna biblioteka `libzstd.dll`, której skrót jest
  sprawdzany przed wczytaniem.

## Zawartość folderu

| Plik | Rola |
|---|---|
| `setup.bat` | **To kliknij dwukrotnie** (dawniej `install.bat`): otwiera kreator konfiguracji (jedno okno: wykrywanie, aplikacje dodatkowe, skróty). Wersja zainstalowana: skrót **Hex Launcher** w menu Start |
| `data/` | Tylko wersja przenośna: ustawienia (`config.json`, dziennik, złożone ikony), obok `setup.bat`. Wersja zainstalowana: `%LOCALAPPDATA%\hex-launcher\` |
| `README.txt` | Szybki start (11 języków) |
| `app/` | Silnik — nie ma tu nic do edytowania |
| `app/setup.ps1` | Kreator konfiguracji (jedno okno w stylu LoL) |
| `app/locales.json` | Katalog języków oferowanych podczas instalacji (kod Riot + wyświetlana nazwa) |
| `app/companion-apps.json` | Katalog aplikacji dodatkowych: jak każdą z nich wykryć, zainstalować, odinstalować i uruchomić oraz kto podpisuje jej pliki binarne |
| `app/launch-lol.ps1` | Launcher: zamyka Riot Client, wymusza język, uruchamia grę ponownie (+ aplikację dodatkową podaną przez `-Companion`) |
| `app/detect-config.ps1` | Wywoływany przez `setup.bat`: wykrywa Riot i już zainstalowane aplikacje dodatkowe |
| `app/manage-companion-app.ps1` | Wywoływany przez `setup.bat`: wybór aplikacji dodatkowych, instaluje brakujące, odinstalowuje na żądanie |
| `app/create-shortcuts.ps1` | Wywoływany przez `setup.bat`: wybór języków i aplikacji dodatkowych, potem jeden `.lnk` na każde połączenie na pulpicie i/lub w menu Start (a w folderze ustawień, jeśli w danym położeniu nie można zapisywać) |
| `app/remove-shortcuts.ps1` | Wywoływany przez dezinstalator: usuwa skróty tej kopii z pulpitu i menu Start |
| `app/lib/app-data.lib.ps1` | Folder ustawień (wersja zainstalowana lub przenośna), rodzaj kopii, przejęcie `config.json` pozostawionego w `app\` przez wcześniejszą wersję |
| `app/lib/update.lib.ps1` / `update-prompt.lib.ps1` / `update-install.lib.ps1` | Aktualizacje: najnowsze wydanie z GitHuba, okno „Dostępna aktualizacja”, pobieranie ze sprawdzeniem SHA-256, a następnie instalacja |
| `app/lib/icon.lib.ps1` / `icon-badge.lib.ps1` | Odczyt i zapis `.ico`, ikona pliku binarnego odczytywana w pamięci, składanie znaczków aplikacji dodatkowych i krajów |
| `app/lib/flag.lib.ps1` / `riot-install.lib.ps1` | Flagi rysowane w GDI+ (jedna definicja dla ikon i znaczków krajów); Riot Client i `LeagueClient.exe` odczytywane z oficjalnych plików Riot |
| `app/lib/riot-game-install.lib.ps1` | Instalacja League of Legends: oficjalny instalator dla serwera Twojego kraju, podpis sprawdzany przed uruchomieniem |
| `app/lib/i18n.lib.ps1` / `app/i18n/` | Tłumaczenia kreatora i konsoli: jeden słownik na język (`fr.json`, `en.json`, `ja.json`…), wszędzie te same klucze |
| `app/lib/companion-app.lib.ps1` | Wspólne funkcje: katalog, wykrywanie przez rejestr (tylko odczyt), polecenie odinstalowania, sprawdzanie podpisu Authenticode |
| `app/lib/launch-config.lib.ps1` | Wspólne funkcje: odczyt i zapis `config.json`, migracja starego formatu z jedną aplikacją |
| `app/lib/splash.lib.ps1` | Wspólny animowany ekran startowy (uruchamianie gry, instalacja aplikacji dodatkowej) |
| `app/lib/forced-text.lib.ps1` / `riot-text-files.lib.ps1` / `riot-cdn.lib.ps1` | Wymuszony tekst: umieszczanie i przywracanie plików tekstowych; odczyt `Game.ok` i `Game.manifest` (tylko odczyt) oraz pamięć podręczna; pobieranie zakresami z CDN Riot |
| `app/lib/zstd.lib.ps1` / `rman-reader.cs` / `native/libzstd.dll` | Dekompresja zstd (oficjalna biblioteka DLL, sprawdzany skrót) i odczyt manifestu RMAN patchera Riot |
| `app/lib/icon-split.lib.ps1` | Ikona podzielona po przekątnej dla skrótów z wymuszonym tekstem |
| `tests/` | Testy Pester (`Invoke-Pester -Path tests`) |
| `tools/` | Tylko do programowania, niedostarczane: `make-release.ps1`, `fetch-libzstd.ps1` (ponownie pobiera `libzstd.dll` z oficjalnego wydania i sprawdza skróty), `make-flag-icons.ps1` (odbudowuje zestaw ikon `flat` z wektorowego logo), `make-logo-icon.ps1` (odbudowuje ikonę zestawu `logo-badges`), `watch-launch.ps1` (test w rzeczywistych warunkach: uruchamia grę i rejestruje zapisy do plików tekstowych), `logo/make-logo-svg.py` + `logo/hex-launcher-logo-drawing.png` → `logo/hex-launcher-logo.svg` (oryginalne logo HL, źródło prawdy) |
| `app/ico/` | Zestawy ikon, po jednym folderze: `flat/` (domyślny: płaska flaga za logo HL) i `classic/` (dawne wypukłe ikony); każdy zawiera ikonę bazową + jeden wariant z flagą na język (`hex-launcher-xx.ico`); ikony flaga + znaczek składane na tym komputerze trafiają do folderu ustawień (`icons\<set>\companion\`). `original/` i `original-badges/` zawierają tylko znacznik `icon-source.json`: oryginalna ikona gry, wskazywana w zainstalowanym `LeagueClient.exe` — sama albo ze znaczkami kraju i aplikacji dodatkowej składanymi na tym komputerze; `logo-badges/`: jedna ikona bazowa (logo HL bez ramki i flagi), na którą na tym komputerze nakładane są znaczki kraju i aplikacji dodatkowej; `logo/`: ta sama ikona co w instalatorze, bez znaczków |

## Programowanie

Do działania launchera nie trzeba niczego poza Windows 10/11. Do współtworzenia już tak:

| Potrzeba | Narzędzie | Skąd je wziąć |
|---|---|---|
| Uruchamianie skryptów, interfejs WinForms, rysowanie GDI+ | Windows PowerShell 5.1, .NET Framework (`System.Drawing`, `System.Windows.Forms`) | wbudowane w Windows |
| Testy | Pester 3.4 | dostarczany z Windows PowerShell 5.1 |
| Odbudowa zestawu ikon `flat` (`tools/make-flag-icons.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Odbudowa ikony zestawu `logo-badges` (`tools/make-logo-icon.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Odbudowa logo SVG (`tools/logo/make-logo-svg.py`) | Python 3 z Pillow i numpy, `potrace` (PNG → SVG), `resvg` | `pip install pillow numpy` · `scoop install potrace resvg` |
| Budowanie instalatora (`tools/make-release.ps1`) | Inno Setup 6 | `winget install --id JRSoftware.InnoSetup --exact` |
| Publikowanie wydania (`tools/make-release.ps1 -Publish`) | GitHub CLI `gh`, po zalogowaniu | `scoop install gh` lub https://cli.github.com |
| Zmiana wersji `libzstd.dll` (`tools/fetch-libzstd.ps1`) | brak (PowerShell) | oficjalne wydanie https://github.com/facebook/zstd/releases |

Wszystko w `tools/` i `tests/` pozostaje poza plikiem zip wydania. Kolory flag przechodzą przez ograniczoną paletę i stonowanie z
`app/lib/palette.lib.ps1`; znaczki aplikacji dodatkowych przejmują jej nocną zasłonę i/lub ograniczoną paletę tylko w zestawach, które tego żądają (`badge-style.json`).

## Testy

Pester 3.4 jest dostarczany z Windows PowerShell 5.1 — nic nie trzeba instalować:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Pester -Path tests"
```
Instalatory, dezinstalatory, sieć i rejestr są symulowane: testy nigdy nie ingerują w komputer.

## Stworzone z claude_forge

Ten launcher powstał z użyciem [Claude Code](https://claude.com/claude-code) i umiejętności
**[claude_forge](https://github.com/jeanchristoph/claude_forge)**: sposób pracy oparty na gałęziach —
założenia zatwierdzone przed pierwszą linijką kodu, uporządkowany plan, dziennik decyzji prowadzony na bieżąco, testy pisane
razem z kodem. Pliki śledzenia znajdują się w `.forge/`: każda gałąź przechowuje tam swoje założenia, plan i dziennik, do wglądu
dla każdego.
