# Hex Launcher

[English](README.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt.md) · [Polski](README.pl.md) · **Türkçe** · [Русский](README.ru.md) · [한국어](README.ko.md)

> **Riot Games ile bağlantılı değildir.** Riot Games bu projeyi onaylamaz ve desteklemez (sponsoru değildir). League of Legends ve Riot Games, Riot Games, Inc. şirketinin ticari markaları veya tescilli ticari markalarıdır.

> **Kullanım riski size aittir.** Bu araç bir Riot yazılımı değildir ve riski size ait olmak üzere kullanılır: yazar, Riot hesabınıza uygulanan herhangi bir yaptırımdan (askıya alma, yasaklama) veya başka herhangi bir zarardan sorumlu tutulamaz.

**Şimdilik yalnızca Windows** (Windows 10/11, PowerShell 5.1 dâhildir — macOS desteklenmez).

Windows için League of Legends başlatma yardımcısı: oyunu, küçük animasyonlu bir açılış ekranıyla ve siyah konsol penceresi olmadan,
masaüstündeki bir kısayoldan istediğiniz dilde (Japonca, Fransızca…) başlatın
ve **yardımcı uygulamalarınızı** (Porofessor, Blitz, OP.GG, Mobalytics, DPM) yönetin — istediklerinizi işaretleyin,
sizin için yüklensinler; her dil × yardımcı uygulama için bir kısayolunuz olsun
(`League of Legends JP - Blitz`, `League of Legends JP - Porofessor`…).

> **Veri toplanmaz, telemetri yok, hesap yok.** Araç yalnızca bilgisayarınızdaki Riot Client ile iletişim kurar; internete yalnızca
> işaretlediğiniz bir yardımcı uygulama için, siz isterseniz League of Legends’ı yüklemek için ve yeni bir sürüm olup olmadığını denetlemek için
> (kapatılabilir) bağlanır; yönetici olarak çalışmayı reddeder ve siz tıklamadan hiçbir şey yüklemez. `setup.bat` tek satırdır; kodun tamamı düz metindir. Ayrıntılar: [Güven](#güven).

## Yükleme

1. **[Son sürümü](https://github.com/jeanchristoph/hex-launcher/releases/latest)** açın, ardından sayfanın altındaki *Assets* bölümünden **`hex-launcher-setup-x.y.z.exe`** dosyasını indirin.
2. Dosyaya çift tıklayın. Windows “Windows kişisel bilgisayarınızı korudu” iletisini gösterirse (yükleyici imzalı değildir): *Ek bilgi* → *Yine de çalıştır*.
3. Sonunda sihirbaz açılır: algılama, yardımcı uygulamalar, kısayollar. Ardından oyunu masaüstündeki veya Başlat menüsündeki “League of Legends XX” kısayollarından başlatın.

**Taşınabilir sürüm** (yükleme gerektirmez, örneğin bir USB bellekte): **`hex-launcher-portable-x.y.z.zip`** dosyasını indirin, istediğiniz yere çıkarın, ardından `setup.bat` dosyasına çift tıklayın.

Sonraki güncellemeler başlatma sırasında otomatik olarak önerilir. Ayrıntılar: [Yeni bir bilgisayarda kurulum](#yeni-bir-bilgisayarda-kurulum).

## Yeni bir bilgisayarda kurulum

0. **[Son sürümü indirin](https://github.com/jeanchristoph/hex-launcher/releases/latest)**; iki seçenek var:
   - **Yükleyici** `hex-launcher-setup-x.y.z.exe` (önerilir): yönetici hakları olmadan `%LOCALAPPDATA%\Programs\hex-launcher`
     klasörüne yükler, Başlat menüsüne **Hex Launcher**’ı ve *Yüklü uygulamalar* listesine bir giriş ekler.
     Windows SmartScreen “Windows kişisel bilgisayarınızı korudu” iletisini gösterebilir: yükleyici imzalı değildir (kod imzalama
     sertifikası ücretlidir). SHA-256 özetini denetleyin, ardından *Ek bilgi* → *Yine de çalıştır*;
   - **Taşınabilir sürüm** `hex-launcher-portable-x.y.z.zip`: herhangi bir yere çıkarın (Belgeler, USB bellek). Hiçbir şey
     yüklenmez; ayarlar `setup.bat` dosyasının yanındaki `data\` klasöründe kalır ve klasörle birlikte taşınır.

   Ya da depoyu klonlayın.
1. Taşınabilir sürüm: klasörü istediğiniz yere kopyalayın — başka bir bilgisayardan geliyorsa `data\` klasörü **olmadan**; böylece
   algılama çalışabilir.
2. **`setup.bat`** dosyasına veya Başlat menüsündeki **Hex Launcher**’a (yüklü sürüm) çift tıklayın — asla
   “Yönetici olarak çalıştır” demeyin: araç bunu bilerek reddeder. Tek pencere, üç adım:
   - **[1/3] Algılama** — Riot Client’ı (Riot’un resmî dosyası `RiotClientInstalls.json` aracılığıyla) ve katalogdaki
     yüklü olan tüm yardımcı uygulamaları bulur, ardından `config.json` dosyasını yazar (zaten varsa asla üzerine
     yazılmaz: elle yapılan ayarlar korunur). İki Riot yolu da *Gözat…* düğmeli, düzenlenebilir alanlarda gösterilir:
     yanlış bir yol hemen orada düzeltilir, *İleri* ile kaydedilir ve gerçek bir dosyayı gösterene kadar kırmızıyla işaretli kalır.
     League of Legends yüklü değilse bir düğme bunu yapmayı önerir: Riot’un resmî yükleyicisi indirilir,
     imzası denetlenir, ardından başlatılır. Oyun daha sonra, hesabınızda oturum açtığınızda
     Riot Client üzerinden yüklenir;
   - **[2/3] Yardımcı uygulamalar** — bir pencere katalogdaki tüm uygulamaları onay kutularıyla listeler; kutular önceki
     seçiminize (veya yüklü olanlara) göre önceden işaretlidir. İşaretli olup eksik olan uygulamalar yüklenir. **Varsayılan olarak
     işaretsiz** olan ayrı bir kutu, bilgisayarda bulunan işaretsiz uygulamaları da kaldırmanızı sağlar. Bir onay penceresi
     tam olarak ne olacağını listeler; “İptal” her şeyi olduğu gibi bırakır;
   - **[3/3] Kısayollar** — dilleri (ilk seferde: JP ve sihirbazın sol alt köşesinde seçilen dil önceden işaretlidir; bu dilde LoL seslendirmesi yoksa Fransızca; zorlanan metin listesi de varsayılan olarak bu dili önerir) ve birleştirilecek
     yardımcı uygulamaları işaretlediğiniz bir pencere. Her dil × yardımcı uygulama için, “Kısayol konumları” kutularına göre
     masaüstünde, Başlat menüsünde (Hex Launcher klasörü) veya her ikisinde bir kısayol oluşturulur (varsayılan: her ikisi). Bir
     konumun işaretini kaldırmak, bu başlatıcının oradaki kısayollarını kaldırır. Ad: `League of Legends JP - Blitz`; yardımcı uygulama
     işaretlenmezse yalnızca `League of Legends JP`. Bu başlatıcının eskimiş kısayolları kaldırılır. Bir konuma
     yazılamıyorsa (korumalı klasör, OneDrive…) kısayollar ayar klasöründe oluşturulur. Başlat menüsünde
     kısayollar yalnızca “Tüm uygulamalar” listesinde ve aramada görünür. Sabitlemek için: sağ tıklayın → Başlangıç’a sabitle. Yanlarına bir **Hex Launcher** kısayolu (dişli simgesi) da eklenir:
     bu sihirbazı yeniden açar.
3. İstediğiniz dilin ve yardımcı uygulamanın kısayoluna çift tıklayın.

Daha sonra dil veya yardımcı uygulama eklemek ya da kaldırmak için: **Hex Launcher**’a çift tıklayın (veya
`setup.bat` dosyasını yeniden çalıştırın).

Sihirbazın kendisi **Fransızca, İngilizce, Japonca, İspanyolca, Almanca, İtalyanca, Portekizce (Brezilya), Lehçe, Türkçe,
Rusça ve Korece** konuşur: Windows’un görüntüleme dilinde açılır
(başka bir dilse İngilizce) ve sol sütunun altındaki seçici, işaretlediklerinizi kaybetmeden dili istediğiniz
an değiştirir. Bir dili zorlamak için: `powershell -File app\setup.ps1 -Language ja`
(aynı `-Language fr|en|ja|es|de|it|pt|pl|tr|ru|ko` parametresi `detect-config.ps1`, `manage-companion-app.ps1` ve `create-shortcuts.ps1` için de geçerlidir).

Algılama yanıldıysa: `setup.bat` dosyasını yeniden çalıştırın ve yolu *Hoş geldiniz* sayfasında düzeltin — `config.json` dosyasını
açmanız hiçbir zaman gerekmez. Yeni bir algılamayı zorlamak için: ayar klasöründeki `config.json` dosyasını silin ve yeniden çalıştırın.

Yeni bir dilde ilk kez başlattığınızda Riot Client metin + seslendirme paketini indirir
(birkaç yüz MB). Bu beklenen bir durumdur.

## Güncellemeler

Her başlatmada (oyun kısayolu veya sihirbaz) Hex Launcher, GitHub’a yayımlanan son sürümü sorar: yükleme ekranı sırasında,
hiçbir veri gönderilmeden, en fazla 2 saniye süren, `api.github.com` adresine tek bir istek. Daha yeni bir sürüm
varsa bir pencere onu yüklemeyi önerir. *Yükle* sürümü indirir, GitHub’ın yayımladığı SHA-256 özetini denetler, yükler
ve başlatmayı sürdürür. *Daha sonra* oyunu olduğu gibi başlatır. “Sonraki sürüme kadar bir daha sorma” kutusu
o sürüm için bildirimi susturur; bir sonraki sürüm yine önerilir.

Yüklü sürüm, kendi yükleyicisiyle güncellenir. Taşınabilir sürüm, `data\` klasörüne dokunmadan dosyalarını yerinde
değiştirir; klasörüne yazılamıyorsa bir düğme indirme sayfasını açar.

Denetimi tamamen durdurmak için: *Hoş geldiniz* sayfasındaki “Başlatırken güncellemeleri denetle” kutusunun işaretini kaldırın. Ağ yoksa
hiçbir şey gösterilmez. Deponun bir klonu hiçbir şeyi denetlemez.

## Kaldırma

Yüklü sürüm: *Ayarlar → Yüklü uygulamalar → Hex Launcher → Kaldır*. Masaüstü ve Başlat menüsü kısayolları
kaldırılır; ayarlar (`%LOCALAPPDATA%\hex-launcher\`) yeniden yükleme için kalır. Taşınabilir sürüm: masaüstü
kısayollarını, Başlat menüsündeki Hex Launcher klasörünü, ardından başlatıcının klasörünü silin.

## Yardımcı uygulamalar

Birden fazla yardımcı uygulama yan yana bulunabilir; her kısayol oyundan sonra bunlardan tam olarak birini başlatır ve
**önce diğerlerini kapatır** (aynı anda iki oyun içi katman çakışır) — yardımcı uygulamasız bir kısayol hepsini kapatır.
Porofessor için bu, Overwolf istemcisinin kapatılması demektir.
“Kaldır” kutusunu işaretlemediğiniz (veya `-UninstallOthers` parametresini vermediğiniz) sürece hiçbir şey kaldırılmaz.

| Uygulama | Yükleme | Kaldırma |
|---|---|---|
| **Porofessor** (Overwolf) | Resmî Overwolf yükleyicisi; Overwolf zaten varsa sessizdir (~10 sn). Overwolf yoksa kurulum penceresi açılır: adımları izleyin (~1 dk, bir UAC istemi çıkması olasıdır) | **Etkileşimli**: Overwolf, *Overwolf* **ve** *Porofessor* işaretli olarak kendi kaldırma menüsünü açar. Overwolf’u başka uygulamalar için kullanıyorsanız işaretini kaldırın, ardından Uninstall düğmesine tıklayın. Araç asla sizin yerinize karar vermez |
| **Blitz** | `winget install Blitz.Blitz`, sessiz (~15 sn) | Sessiz |
| **OP.GG** | `op.gg` üzerindeki resmî yükleyici, sessiz (~10 sn) | Sessiz |
| **Mobalytics** | `mobalytics.gg` üzerindeki resmî bağımsız yükleyici, sessiz (~10 sn) | Sessiz |
| **DPM** | `dpm.lol` üzerindeki resmî bağımsız yükleyici, sessiz (~12 sn) | Sessiz |

Tamamı kod tarafından uygulanan güvenlik kuralları:
- araç yükseltilmiş haklarla (yönetici) çalışmayı reddeder — yükleyiciler kullanıcıya özeldir ve kaldırma komutları,
  herhangi bir programınızın değiştirebileceği kullanıcı kayıt defterinden okunur;
- çalıştırdığı her ikili dosya — indirilen bir yükleyici **veya** kayıt defterinden okunan bir kaldırma programı — katalogda
  adı geçen yayımcıya (`Overwolf Ltd`/IL, `OP.GG`/KR,
  Blitz için `Swift Media Entertainment, Inc.`/US, Mobalytics için `GAMERS NET, INC.`/US, DPM için `DPMLOL SAS`/FR) ya da League of Legends yükleyicisi için `Riot Games, Inc.`/US adına verilmiş geçerli bir Authenticode imzası taşımalıdır. İmzasız veya beklenmeyen →
  reddedilir ve Windows’un kendi “Yüklü uygulamalar” sayfasını kullanmanızı söyleyen bir ileti gösterilir;
- aracın kendisi Windows kayıt defterine asla yazmaz: `Uninstall` anahtarlarını yalnızca **okur**;
- bir kurulum bitince uygulamayı başlatırsa (Mobalytics), uygulama yeniden kapatılır — uygulama oyunla birlikte başlar.

Otomatik yükleme mümkün değilse (winget eksik, ağ kapalı), bunun yerine resmî indirme sayfası
tarayıcınızda açılır: uygulamayı kendiniz yükleyin, başlatıcı var olduğu anda onu algılar.

Bir Overwolf uygulaması kaldırıldıktan sonra Overwolf tarayıcıda bir geri bildirim sayfası açar; kapatmanız yeterlidir.

Betikle kullanım (dağıtım):
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz,opgg                   # onay penceresi
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz -UninstallOthers -Force # hiçbir pencere yok
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps none -DryRun                 # ne olacağını gösterir
powershell -NoProfile -ExecutionPolicy Bypass -File app\create-shortcuts.ps1 -Locales ja_JP,ko_KR -Companions blitz,opgg
```
Kimlikler: `porofessor`, `blitz`, `opgg`, `mobalytics`, `dpm`, `none`. Çıkış kodları: 0 tamam · 1 hata · 2 iptal edildi veya reddedildi.

### Kataloğa uygulama ekleme

`companion-apps.json` içinde bir giriş; listedeki sıra algılama önceliğidir.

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

| Anahtar | Açıklama |
|---|---|
| `badge.glyph` / `badge.color` / `badge.glyphColor` | Bu uygulamanın kısayollarındaki rozet: `#RRGGBB` renkli bir disk üzerinde bir harf (en fazla iki), başlatıcı tarafından çizilir — asla üçüncü taraf bir logo değildir. `glyphColor` (isteğe bağlı) harfin rengini belirler; yoksa harf açık diskte koyu, koyu diskte beyazdır. Rozet eksik veya geçersizse: kısayol sade bayrak simgesini korur |
| `signer.organization` / `signer.country` | Yayımcının kod imzalama sertifikasındaki `O=` ve `C=` değerleri; birebir ve büyük/küçük harfe duyarlı. `Get-AuthenticodeSignature <exe>` → `SignerCertificate.Subject` ile okuyun. Her uygulama için zorunludur: aksi hâlde yükleyiciler ve kaldırma programları reddedilir |
| `processNames` | Kaldırmadan önce ve uygulamayı başlatan bir yüklemeden sonra kapatılan işlemler |
| `launch.path` / `launch.arguments` | Başlatıcının oyundan sonra başlattığı şey. `%VAR%` ortam değişkenleri genişletilir |
| `detect.registryDisplayNamePattern` | `Uninstall` kayıt defteri anahtarlarının (HKLM, HKLM\WOW6432Node, HKCU) `DisplayName` değeriyle eşleştirilen düzenli ifade. OP.GG ve Mobalytics sürümlerini ada eklediği için önek kalıpları kullanılır |
| `detect.path` | Yedek yöntem: bu yol varsa uygulama yüklü kabul edilir |
| `install.strategy` | `winget` (+ `wingetId`), `download` (+ https ile `url`, `arguments`) veya `browser` (+ https ile `browserUrl`) |
| `install.fallback` | Asıl yöntem başarısız olduğunda kullanılan yöntem (genellikle `browser`); onun kendi alanları da zorunludur |
| `install.notice` | Yüklemeden önce onay penceresinde gösterilen metin (ör. Overwolf kurulum notu) |
| `install.timeoutSeconds` | Yükleyici sona erdikten sonra uygulamanın görünmesi için ne kadar bekleneceği (çıkış kodları güvenilir değildir: NSIS kaldırma programları eşzamansızdır, Overwolf başarılı olduğunda bile 1223 döndürür). Zorunlu, > 0 |
| `uninstall.mode` | `silent` (`QuietUninstallString` veya `UninstallString` + `/S` kullanır) ya da `interactive` (`UninstallString` komutunu olduğu gibi çalıştırır, yayımcı kendi penceresini gösterir) |
| `uninstall.dialogProcessNames` | Etkileşimli mod: yayımcının penceresine ait, beklenecek işlemler (Overwolf: `OWUninstallMenu`) |
| `uninstall.notice` | Kaldırmadan önce onay penceresinde gösterilen metin (ör. Overwolf uyarısı) |

## `config.json`

Ayar klasöründe: `%LOCALAPPDATA%\hex-launcher\config.json` (yüklü sürüm), `data\config.json`
(taşınabilir sürüm). Önceki bir sürüm bu dosyayı `app\` içinde tutuyordu: ilk başlatmada oradan alınır.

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

Ters eğik çizgiler çift yazılmalıdır (`\\`) — bu JSON’dur. `companionApps`, `manage-companion-app.ps1` tarafından katalogdan
yazılır; katalogda olmayan bir uygulama için yine de elle giriş ekleyebilirsiniz (`-Companion` tarafından kullanılan,
istediğiniz herhangi bir `id`). Daha eski bir sürümden kalan `config.json` (tek `companionApp` bloğu), bir sonraki
okunuşunda otomatik olarak dönüştürülür.

| Anahtar | Açıklama |
|---|---|
| `riotClientPath` | `RiotClientServices.exe` dosyasının yolu. Varsayılan olarak `C:\Riot Games\Riot Client\` içindedir. |
| `productSettingsPath` | Riot’un LoL dilini sakladığı yaml dosyası. Alışılmadık bir yükleme olmadıkça her zaman `C:\ProgramData\Riot Games\Metadata\…` altındadır. |
| `companionApps[].id` | Kısayolların kullandığı tanımlayıcı (`launch-lol.ps1 -Companion <id>`). |
| `companionApps[].name` | Açılış ekranında gösterilen ad. Yalnızca görseldir. |
| `companionApps[].path` | Başlatılacak yürütülebilir dosya. |
| `companionApps[].arguments` | Başlatma bağımsız değişkenleri. Yoksa boş dize `""`. |
| `checkForUpdates` | Başlatma sırasında güncelleme denetimi (*Hoş geldiniz* sayfasındaki onay kutusu). Eksikse → `true`. |
| `forcedTextLocale` | `setup.bat` içinde seçilen zorlanan metin dili (ör. `fr_FR`), aksi hâlde boş. *Kısayollar* sayfasında önceden seçmek için kullanılır; seçimi asıl taşıyan kısayollardır (`-TextLocale`). |

Bir `path` bilgisayarda yoksa başlatıcı onu atlar ve açılış ekranında bir uyarı gösterir —
oyun yine de başlar. Bir kısayol listede olmayan bir `id` isterse de aynısı olur.

**Başka bir Overwolf uygulaması**: `OverwolfLauncher.exe` dosyasını koruyun ve `-launchapp` sonrasındaki tanımlayıcıyı değiştirin
(uygulamanın Başlat menüsünde oluşturduğu kısayolun özelliklerinde görünür).

## Diller

Riot’un sunduğu her dil `locales.json` içindedir ve yükleme sırasında işaretlenebilir. Kısayol
`League of Legends XX` olarak adlandırılır (XX = kodun ülke kısmı: `ja_JP` → JP, `ko_KR` → KR); bir yardımcı uygulama
bağlıysa ardından ` - <yardımcı uygulama>` gelir.

Simge: her kısayol, seçilen simge setinden kendi dilinin bayraklı çeşidini alır (`app/ico/<set>/hex-launcher-xx.ico`,
ör. `ja_JP` için `hex-launcher-jp.ico`); bayrak eksikse → setin temel simgesi, ardından varsayılan set. Set,
`setup.bat` içindeki *Kısayollar* sayfasında seçilir (temel simgesinin önizlemesiyle) ve `config.json` içinde saklanır (`iconSet`);
betik modunda: `create-shortcuts.ps1 -IconSet classic`. `app/ico/` içine bırakılan ve bir
`hex-launcher.ico` içeren her klasör seçilebilir bir set olur. Birlikte gelen setler sabit bir sırayla, çevrilmiş bir etiketle listelenir
(“Resmî LoL + rozetler”, “Resmî LoL, sade”, “HL logosu + rozetler”, “HL logosu”, “Klasik (kabartmalı)”, “Bayrak + HL logosu”); eklenen bir set bunlardan sonra,
klasör adıyla gelir. Yeni bir yüklemede `original-badges` önceden seçilidir; `flat` yedek set olarak kalır (pencere
simgesi, eksik bayrak, LoL’ün bulunamaması).
Yardımcı uygulamalı bir kısayol ayrıca sağ üst köşede renkli bir rozet taşır — P Porofessor, B Blitz,
O OP.GG, M Mobalytics, D DPM — bu rozet yükleme sırasında ayar klasöründe (`icons\<set>\companion\`) oluşturulur (32 pikselin altında harf kaldırılır, renk kalır).
Rozet renkleri kataloğun renkleridir; bir set, klasöründeki bir `badge-style.json` ile bunları biçimlendirebilir:
`{ "nightVeil": true, "reducedPalette": false }` — bayrakların gece tülü ve/veya azaltılmış paleti (`flat` tülü kullanır,
`classic` hiçbirini kullanmaz). Birlikte gelen iki set de, yeni setlere şablon olması için, tüm anahtarların açıkça yazıldığı bu dosyayı içerir.

İki “harici” set, League of Legends’ın özgün simgesini, yüklü `LeagueClient.exe` dosyasına başvurarak kullanır
(klasör `RiotClientInstalls.json` dosyasından okunur) — simge asla projeye kopyalanmaz, asla dağıtılmaz:
- `original`: sade simge (`IconLocation` ikili dosyayı gösterir). Kısayollar bu durumda yalnızca adlarıyla ayırt edilir.
- `original-badges`: üzerinde bir ülke rozeti (minyatür bayrak, ham resmî renkler) ve onun altında yardımcı uygulama
  rozeti bulunan simge; 32 pikselin altında yalnızca ülke rozeti kalır. Oluşturulan `.ico`, ayar klasöründeki
  `icons\original-badges\companion\` içine yazılır; bu bilgisayara özeldir ve yayımlanan sürümün dışındadır.
Böyle bir set, `.ico` içermeyen ve `icon-source.json` ile işaretlenmiş bir klasördür: `{ "source": "league-client", "badges": true }`.
`LeagueClient.exe` bulunamazsa kısayollar varsayılan setin simgelerini alır.

`logo-badges` setinde bayrak yoktur: temel simgesi, çerçevesiz, büyütülmüş ve alta hizalanmış tek başına HL logosudur.
Her kısayol, `original-badges` setinde olduğu gibi bu bilgisayarda oluşturulan ülke rozetini (zorlanan metin modunda çapraz bölünmüş) ve yardımcı uygulama
rozetini alır; işaretleyici `{ "source": "set-base", "badges": true }`. Simgeyi yeniden oluşturmak için:
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-logo-icon.ps1` (`resvg` gerekir).
`logo` seti bunun sade sürümüdür: yükleyicinin simgesi (ortalanmış, çerçevesiz HL logosu), rozetsiz; kısayollar
yalnızca adlarıyla ayırt edilir. İşaretleyici `{ "source": "set-base", "badges": false }`.

Katalogda olmayan bir dil için (yeni Riot dili):
1. yaml dosyasının `available_locales` bölümünde göründüğü şekliyle, tam kodla `locales.json` dosyasına bir satır ekleyin;
2. (isteğe bağlı) bayrak çizimini `app/lib/flag.lib.ps1` içindeki `$FlagDrawings` değişkenine ekleyin (simgeler ve ülke
   rozeti tarafından kullanılır) ve `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1 -Locales xx_XX` komutunu çalıştırın.

## Zorlanan metin (iki farklı dilde ses ve metin)

Sesler bir dilde, oyun içi metin başka bir dilde: `setup.bat` içindeki *Kısayollar* sayfasında
“Oyun içi metni şu dile zorla:” kutusunu işaretleyin ve metin dilini seçin. İşaretli her dil seslendirme dili olarak kalır ve
normal kısayolunu korur; ikinci bir kısayol olan `League of Legends JP-FR`, oyunu zorlanan metinle başlatır; simgesi
çapraz bölünmüştür (üstte ses, altta metin).

> ⚠️ Bu mod oyun dosyalarını değiştirir. Riot dosya değişikliklerine izin vermez: hesaba, yasaklamaya
> varan yaptırımlar uygulanabilir. Risk size aittir.

Zorlanan metinle başlatma sırasında açılış ekranı, başlığın altında sarı renkte "MODIFIED GAME FILES — TEXT: …" yazısını ve ardından metin dilinin adını gösterir (ör. "TEXT: 日本語").

Nasıl çalışır: hiçbir Riot ayarı metin ile sesi ayırmaz. LoL istemcisi açılıp dosya denetimi tamamlandığında (yaklaşık on beş
saniye, açılış ekranı "Texte du jeu en …" gösterir), başlatıcı seslendirme dilinin iki
metin dosyasını (`Global`, `UI`) seçilen dilinkilerle değiştirir; bunlar tam olarak yüklü sürüm için Riot’un resmî
CDN’inden indirilir (dil ve yama başına ~4 MB, `%LOCALAPPDATA%\hex-launcher\text\` içinde önbelleğe alınır).
Bunlar Riot tarafından imzalanmış özgün dosyalardır ve o dilde oynayan bir oyuncunun dosyalarıyla aynıdır. Özgün dosyalar
bir sonraki başlatmada geri konur.

Sınırlar:
- LoL istemcisi (menüler, mağaza) seslendirme dilinde kalır: yalnızca maç içindeki oyun değişir;
- dosyaları daha erken yerleştirmek işe yaramaz: istemci, denetimi sırasında değiştirilmiş her dosyayı onarır;
- LoL bir Hex Launcher kısayolu olmadan başlatılırsa (Riot Client, ardından Oyna): LoL istemcisi açılırken dosyalarını denetler
  ve özgün olanları geri koyar; maç bu durumda tamamen seslendirme dilinde oynanır;
- çevrimdışıyken veya hata durumunda maç seslendirme dilinde oynanır (ayar klasöründeki `launch.log` içinde `TEXT` satırı);
- elle başlatmada metin, siz **Oyna** düğmesine basar basmaz yerleştirilir (en fazla 10 dk).

Betik modunda: `create-shortcuts.ps1 -Locales ja_JP -TextLocale fr_FR` (başlatıcı bu durumda
`launch-lol.ps1 -Locale ja_JP -TextLocale fr_FR` alır).

### Simgeler

`flat` seti, `tools/logo/hex-launcher-logo.svg` vektör logosundan oluşturulur (altın çerçeve + HL monogramı + mücevher,
saydam arka plan): `tools/make-flag-icons.ps1` onu `resvg` ile 256/128/64/48/32/16 piksel boyutlarında işler ve
GDI+ ile çizilen (`app/lib/flag.lib.ps1` içindeki `$FlagDrawings`), çerçevenin içine kırpılmış düz ve yumuşak tonlu bir bayrağın üzerine yerleştirerek `app/ico/flat/` içine yazar. PATH içinde `resvg` gerekir
(`scoop install resvg`); her şeyi yeniden oluşturmak için `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1`
(yalnızca sade mavi/yeşil simgeler için `-Base`, ayrıca 256 piksellik PNG’ler almak için `-PreviewDir`). SVG’nin kendisi,
`tools/logo/hex-launcher-logo-drawing.png` referans çiziminden `python tools\logo\make-logo-svg.py` ile üretilir
(Python 3, Pillow, numpy, PATH içinde `potrace` ve `resvg`; `--preview DIR` denetim sayfaları yazar). Logonun
öne çıkması için bayrak yumuşatılır: her bayrak rengi 8 renkli bir palete (`$FlagPalette`) oturtulur, ardından `$Background`
0,72 `Saturation` ve bir gece tülü (`VeilAlpha` 60/255) uygular.

## Nasıl çalışır

Riot Client’ın “Dil” ayarı oyunu değil, yalnızca istemciyi değiştirir. LoL dili,
Riot Client’ın her kapanışında yeniden yazdığı `product_settings.yaml` içindeki `settings.locale` değerinden okunur.
Bu yüzden başlatıcı sırayla şunları yapar:

1. Oyun istemcisi çalışıyorsa onu kapatır — oyun oturumunu düzgünce sonlandıran Riot Client yerel API’si
   üzerinden (Vanguard işleme bağlıyken işlemi zorla sonlandırmak, birkaç hızlı yeniden başlatmanın ardından VAN 216’yı
   tetikleyen şeydir); zorla sonlandırma son çaredir. Riot Client çalışmıyorsa başlatılır.
2. Dili Riot Client’ın yerel API’si üzerinden ayarlar; böylece `settings.locale` değerini Riot Client kendisi yazar
   (o dosyayı ondan habersiz yazmak kalıcı olmaz: birkaç saniye içinde bellekten yeniden yazar).
3. Oyunu aynı API üzerinden ister — **Oyna** düğmesinin yaptığı şey — ardından başarılı saymadan önce oyun
   istemcisinin gerçekten göründüğünü denetler.
4. Aksi hâlde elle başlatma devreye girer: tüm Riot işlemleri kapatılır, `settings.locale` yeniden yazılır
   (Riot’un yönettiği `default_locale` değerine asla dokunulmaz), `--launch-product` ile yeniden başlatılır ve Riot Client’ta
   **Oyna** düğmesine siz basarsınız: başlatıcı hiçbir zaman tamamen başarısız olmaz. `-NoLocalApi` bu elle başlatmayı zorlar.
   Bekleme uzarsa (2 dakikadan fazla) açılış ekranı **Force manual start** seçeneğini sunar: tek tıklama yalnızca bu başlatma için
   elle başlatmaya geçer — hiçbir şey hatırlanmaz. Açılış ekranının sağ üstündeki ✕, başka hiçbir şey yapmadan
   başlatıcıyı durdurur — hiçbir şey kapatılmaz, Riot ve oyun olduğu gibi kalır, daha sonra yeniden deneyin.
   Beş dakikadan kısa sürede dört oyun başlatmasından itibaren Vanguard, oyun nasıl kapatılmış olursa olsun
   VAN 216 hatasını gösterir ve istemciyi kapatır. Bu durumda Windows’un yeniden başlatılması gerekir — açılış ekranı üçüncü başlatmadan itibaren uyarır.
5. `config.json` içindeki diğer yardımcı uygulamaları kapatır, ardından varsa `-Companion` ile belirtileni başlatır.

Zorlanan metin (`-TextLocale`): 1. adımdan önce, önceki yerleştirme geri alınır (her dil değişikliğinden önce); 3.
adımdan sonra — veya **Oyna** düğmesine basıldıktan sonra 4. adımda — seçilen dilin metin dosyaları yerleştirilir.

Başlatıcı bellek tutmaz: doğrudan başlatma her seferinde denenir. Bilgisayarınızda sürekli başarısız oluyorsa
`setup.bat` içinde “Elle başlatma” kutusunu (Riot uyumluluğu bölümü) işaretleyin — başlatıcı bu durumda doğrudan ona geçer.

## Sorun giderme

- **Oyun eski dilde kalıyor**: yeniden yazma sırasında Riot Client hâlâ çalışıyordu.
  Başlatıcı onu kendisi kapatır; ancak bir işlem takılı kaldıysa elle kapatın (bildirim alanı simgesi → Çıkış) ve yeniden deneyin.
- **Çift tıklayınca hiçbir şey olmuyor**: klasörde bir PowerShell terminali açın ve hatayı görmek için
  `.\app\launch-lol.ps1 -Locale ja_JP` komutunu çalıştırın (yapılandırma dosyası bulunamadı, yanlış yol…).
- **Açılış ekranında veya pencerelerde bozuk karakterler** (`Ã©`, `â€¦`): bir `.ps1` BOM olmadan yeniden kaydedilmiş.
  Tüm betikler (`launch-lol.ps1`, `manage-companion-app.ps1`, `create-shortcuts.ps1`, `lib\*.ps1`)
  **BOM’lu UTF-8** olmalıdır (VS Code: durum çubuğu → kodlama → “Save with Encoding”).
- **Metin zorlanan dilde değil**: `launch.log` dosyasındaki (ayar klasörü) `TEXT` satırlarını okuyun (çevrimdışı, yama
  sürüyor, seslendirme dili henüz yüklü değil…).
- **Kısayol simgesi güncel değil**: Windows simge önbelleği. Klasörde sağ tıklayın → Yenile,
  olmazsa oturumu kapatıp yeniden açın.
- **“Yönetici olarak çalıştırmayın”**: `setup.bat` dosyasını yükseltilmiş haklarla başlattınız. Normal şekilde başlatın.
- **“winget bu bilgisayarda kullanılamıyor”**: bu Windows’ta App Installer eksik. Microsoft Store’dan yükleyin
  veya aracın Blitz indirme sayfasını tarayıcınızda açmasına izin verin.
- **“kaldırma programı … imzalanmamış”**: kayıt defterinde bulunan kaldırma programı beklenen yayımcı tarafından imzalanmamış;
  araç onu çalıştırmaz. Bunun yerine uygulamayı Windows’un “Yüklü uygulamalar” sayfasından kaldırın.
- **Yardımcı uygulama “Kaldır” işleminden sonra hâlâ duruyor**: yayımcının penceresini onaylamadan
  kapattınız (Overwolf) veya kaldırma beklenenden uzun sürdü. Başka hiçbir şey yüklenmedi; `setup.bat` dosyasını yeniden çalıştırın.
- **Oyunu başlatmadan deneme**: `.\app\launch-lol.ps1 -Locale ja_JP -DryRun -YamlPath copy.yaml`
  hiçbir şeyi kapatmadan veya başlatmadan açılış ekranını gösterir ve kopyayı yeniden yazar.
  `app\manage-companion-app.ps1 -DryRun`, yardımcı uygulama işlemlerini yürütmeden gösterir.

## Güven

- **Açık kod.** Kodun tamamı `app\` içinde düz metindir (PowerShell) ve bu depoyla aynıdır; `setup.bat` tek satırdır.
- **Bilgisayarınızdan hiçbir şey çıkmaz.** Hesap yok, telemetri yok, sunucu yok. İnternet yalnızca işaretlediğiniz bir yardımcı
  uygulamayı, siz isterseniz resmî League of Legends yükleyicisini ve zorlanan metin modunun metin dosyalarını (Riot’un resmî CDN’i) indirmek ve GitHub’da güncellemeleri denetlemek için kullanılır (bu denetim
  kapatılabilir).
- **Asla yönetici olarak değil.** Windows kayıt defteri okunur, asla yazılmaz. Araç yalnızca kendi ayarlarını
  (`%LOCALAPPDATA%\hex-launcher\` veya `data\`), kısayolları (masaüstü, Başlat menüsü) ve zorlanan metin modunda oyunun
  iki metin dosyasını yazar.
- **Siz tıklamadan hiçbir şey olmaz.** League of Legends yalnızca kendi düğmesine tıklarsanız yüklenir. Bir yardımcı uygulama yalnızca *Uygula* sonrasında yüklenir veya kaldırılır ve işlemlerin
  listesi önceden gösterilir.
- **Oyun değiştirilmez**, zorlanan metin modu dışında: dil, kendi ayarında olduğu gibi Riot Client’ın yerel API’si
  üzerinden ayarlanır.
- **Doğrulanabilir.** Yükleyicinin ve zip dosyasının SHA-256 özeti her sürümle birlikte yayımlanır ve otomatik
  güncelleme eşleşmeyen her dosyayı reddeder. Tek ikili bağımlılık: özeti yüklenmeden önce denetlenen
  resmî `libzstd.dll`.

## Klasör içeriği

| Dosya | Görevi |
|---|---|
| `setup.bat` | **Buna çift tıklayın** (eski adı `install.bat`): kurulum sihirbazını açar (tek pencere: algılama, yardımcı uygulamalar, kısayollar). Yüklü sürüm: Başlat menüsündeki **Hex Launcher** kısayolu |
| `data/` | Yalnızca taşınabilir sürüm: `setup.bat` dosyasının yanındaki ayarlar (`config.json`, günlük, oluşturulan simgeler). Yüklü sürüm: `%LOCALAPPDATA%\hex-launcher\` |
| `README.txt` | Hızlı başlangıç (11 dil) |
| `app/` | Motor — burada düzenlenecek bir şey yok |
| `app/setup.ps1` | Kurulum sihirbazı (LoL temalı tek pencere) |
| `app/locales.json` | Yükleme sırasında sunulan dillerin kataloğu (Riot kodu + gösterilen etiket) |
| `app/companion-apps.json` | Yardımcı uygulama kataloğu: her birinin nasıl algılanacağı, yükleneceği, kaldırılacağı ve başlatılacağı, ikili dosyalarını kimin imzaladığı |
| `app/launch-lol.ps1` | Başlatıcı: Riot Client’ı kapatır, dili zorlar, oyunu yeniden başlatır (+ `-Companion` ile verilen yardımcı uygulama) |
| `app/detect-config.ps1` | `setup.bat` tarafından çağrılır: Riot’u ve zaten yüklü olan yardımcı uygulamaları algılar |
| `app/manage-companion-app.ps1` | `setup.bat` tarafından çağrılır: yardımcı uygulama seçici; eksik olanları yükler, istek üzerine kaldırır |
| `app/create-shortcuts.ps1` | `setup.bat` tarafından çağrılır: dil + yardımcı uygulama seçici, ardından masaüstünde ve/veya Başlat menüsünde her birleşim için bir `.lnk` (bir konuma yazılamıyorsa ayar klasörü kullanılır) |
| `app/remove-shortcuts.ps1` | Kaldırma programı tarafından çağrılır: bu kopyanın kısayollarını masaüstünden ve Başlat menüsünden kaldırır |
| `app/lib/app-data.lib.ps1` | Ayar klasörü (yüklü veya taşınabilir), kopya türü, önceki bir sürümün `app\` içinde bıraktığı `config.json` dosyasının alınması |
| `app/lib/update.lib.ps1` / `update-prompt.lib.ps1` / `update-install.lib.ps1` | Güncellemeler: son GitHub sürümü, “Güncelleme var” penceresi, SHA-256 denetimli indirme ve ardından yükleme |
| `app/lib/icon.lib.ps1` / `icon-badge.lib.ps1` | `.ico` okuma/yazma, bir ikili dosyanın bellekte okunan simgesi, yardımcı uygulama ve ülke rozetlerinin oluşturulması |
| `app/lib/flag.lib.ps1` / `riot-install.lib.ps1` | GDI+ ile çizilen bayraklar (simgeler ve ülke rozetleri için tek tanım); Riot’un resmî dosyalarından okunan Riot Client ve `LeagueClient.exe` |
| `app/lib/riot-game-install.lib.ps1` | League of Legends yüklemesi: ülkenizin sunucusu için resmî yükleyici, çalıştırılmadan önce imzası denetlenir |
| `app/lib/i18n.lib.ps1` / `app/i18n/` | Sihirbaz ve konsol çevirileri: dil başına bir sözlük (`fr.json`, `en.json`, `ja.json`…), her yerde aynı anahtarlar |
| `app/lib/companion-app.lib.ps1` | Ortak işlevler: katalog, kayıt defteri üzerinden algılama (salt okunur), kaldırma komutu, Authenticode imza denetimi |
| `app/lib/launch-config.lib.ps1` | Ortak işlevler: `config.json` okuma/yazma, tek uygulamalı eski biçimin dönüştürülmesi |
| `app/lib/splash.lib.ps1` | Ortak animasyonlu açılış ekranı (oyun başlatma, yardımcı uygulama yükleme) |
| `app/lib/forced-text.lib.ps1` / `riot-text-files.lib.ps1` / `riot-cdn.lib.ps1` | Zorlanan metin: metin dosyalarının yerleştirilmesi ve geri konması; `Game.ok` ve `Game.manifest` okuma (salt okunur) ve önbellek; Riot’un CDN’inden aralıklı indirmeler |
| `app/lib/zstd.lib.ps1` / `rman-reader.cs` / `native/libzstd.dll` | zstd açma (resmî DLL, özeti denetlenir) ve Riot yama aracının RMAN bildiriminin okunması |
| `app/lib/icon-split.lib.ps1` | Zorlanan metin kısayollarının çapraz bölünmüş simgesi |
| `tests/` | Pester testleri (`Invoke-Pester -Path tests`) |
| `tools/` | Yalnızca geliştirme içindir, dağıtılmaz: `make-release.ps1`, `fetch-libzstd.ps1` (`libzstd.dll` dosyasını resmî sürümden yeniden indirir ve özetlerini denetler), `make-flag-icons.ps1` (`flat` simge setini vektör logodan yeniden oluşturur), `make-logo-icon.ps1` (`logo-badges` setinin simgesini yeniden oluşturur), `watch-launch.ps1` (gerçek koşullarda test: oyunu başlatır ve metin dosyalarına yapılan yazmaları kaydeder), `logo/make-logo-svg.py` + `logo/hex-launcher-logo-drawing.png` → `logo/hex-launcher-logo.svg` (özgün HL logosu, asıl kaynak) |
| `app/ico/` | Simge setleri, her biri bir klasör: `flat/` (varsayılan: HL logosunun arkasında düz bayrak) ve `classic/` (eski kabartmalı simgeler); her biri temel simgeyi + dil başına bir bayraklı çeşidi (`hex-launcher-xx.ico`) içerir; bu bilgisayarda oluşturulan bayrak + rozet simgeleri ayar klasörüne gider (`icons\<set>\companion\`). `original/` ve `original-badges/` yalnızca bir `icon-source.json` işaretleyicisi içerir: yüklü `LeagueClient.exe` dosyasından başvurulan özgün oyun simgesi — sade veya bu bilgisayarda oluşturulan ülke ve yardımcı uygulama rozetleriyle; `logo-badges/`: ülke ve yardımcı uygulama rozetlerinin bu bilgisayarda üzerine eklendiği tek bir temel simge (çerçevesiz ve bayraksız HL logosu); `logo/`: yükleyiciyle aynı simge, rozetsiz |

## Geliştirme

Başlatıcıyı çalıştırmak için Windows 10/11 dışında hiçbir şey gerekmez. Katkıda bulunmak için gerekenler:

| İhtiyaç | Araç | Nereden gelir |
|---|---|---|
| Betikleri, WinForms arayüzünü, GDI+ çizimini çalıştırmak | Windows PowerShell 5.1, .NET Framework (`System.Drawing`, `System.Windows.Forms`) | Windows’a yerleşik |
| Testler | Pester 3.4 | Windows PowerShell 5.1 ile gelir |
| `flat` simge setini yeniden oluşturmak (`tools/make-flag-icons.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| `logo-badges` setinin simgesini yeniden oluşturmak (`tools/make-logo-icon.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Logo SVG’sini yeniden oluşturmak (`tools/logo/make-logo-svg.py`) | Pillow ve numpy ile Python 3, `potrace` (PNG → SVG), `resvg` | `pip install pillow numpy` · `scoop install potrace resvg` |
| Yükleyiciyi derlemek (`tools/make-release.ps1`) | Inno Setup 6 | `winget install --id JRSoftware.InnoSetup --exact` |
| Sürüm yayımlamak (`tools/make-release.ps1 -Publish`) | GitHub CLI `gh`, oturum açılmış | `scoop install gh` veya https://cli.github.com |
| `libzstd.dll` sürümünü değiştirmek (`tools/fetch-libzstd.ps1`) | yok (PowerShell) | resmî sürüm https://github.com/facebook/zstd/releases |

`tools/` ve `tests/` içindeki her şey sürüm zip dosyasının dışında kalır. Bayrak renkleri `app/lib/palette.lib.ps1` dosyasının azaltılmış paletinden ve
yumuşatmasından geçer; yardımcı uygulama rozetleri onun gece tülünü ve/veya azaltılmış paletini yalnızca bunu isteyen setlerde alır (`badge-style.json`).

## Testler

Pester 3.4, Windows PowerShell 5.1 ile gelir — yüklenecek bir şey yok:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Pester -Path tests"
```
Yükleyiciler, kaldırma programları, ağ ve kayıt defteri taklit edilir: testler bilgisayara asla dokunmaz.

## claude_forge ile geliştirildi

Bu başlatıcı, [Claude Code](https://claude.com/claude-code) ve
**[claude_forge](https://github.com/jeanchristoph/claude_forge)** becerisiyle geliştirildi: dal tabanlı bir geliştirme iş akışı —
ilk kod satırından önce onaylanan özet, yapılandırılmış plan, gerçek zamanlı tutulan karar günlüğü, kodla birlikte
yazılan testler. İzleme dosyaları `.forge/` içindedir: her dal özetini, planını ve günlüğünü orada tutar; herkes
okuyabilir.
