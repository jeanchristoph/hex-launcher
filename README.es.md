# Hex Launcher

[English](README.md) · [Français](README.fr.md) · [日本語](README.ja.md) · **Español** · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Português](README.pt.md) · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [한국어](README.ko.md)

> **Sin afiliación con Riot Games.** Riot Games no avala ni patrocina este proyecto. League of Legends y Riot Games son marcas comerciales o marcas registradas de Riot Games, Inc.

> **Úsalo bajo tu propia responsabilidad.** Esta herramienta no es un software de Riot y se utiliza por cuenta y riesgo del usuario: el autor no podrá ser considerado responsable de ninguna sanción aplicada a tu cuenta de Riot (suspensión, baneo), ni de ningún otro daño.

**Solo para Windows, por ahora** (Windows 10/11, PowerShell 5.1 incluido; macOS no es compatible).

Ayudante de inicio de League of Legends para Windows: inicia el juego en el idioma que quieras
(japonés, francés…) desde un acceso directo del escritorio, con una pequeña pantalla de carga animada y sin ventana de consola negra,
y gestiona tus **apps complementarias** (Porofessor, Blitz, OP.GG, Mobalytics, DPM): marca las que quieras,
se instalan por ti y obtienes un acceso directo por idioma × app complementaria
(`League of Legends JP - Blitz`, `League of Legends JP - Porofessor`…).

> **Sin recopilación de datos, sin telemetría, sin cuenta.** La herramienta solo se comunica con el Riot Client de tu PC, solo se conecta a Internet para
> una app complementaria que hayas marcado, para instalar League of Legends si lo pides y para comprobar si existe una versión nueva
> (se puede desactivar), se niega a ejecutarse como administrador y no instala nada sin tu clic. `setup.bat` tiene una sola línea; todo el código es texto sin formato. Detalles: [Confianza](#confianza).

## Instalar

1. Abre la **[última versión](https://github.com/jeanchristoph/hex-launcher/releases/latest)** y, en la sección *Assets* al final de la página, descarga **`hex-launcher-setup-x.y.z.exe`**.
2. Haz doble clic en él. Si Windows muestra «Windows protegió su PC» (el instalador no está firmado): *Más información* → *Ejecutar de todas formas*.
3. Al final se abre el asistente: detección, apps complementarias, accesos directos. Después, inicia el juego desde los accesos directos «League of Legends XX» del escritorio o del menú Inicio.

**Versión portátil** (sin instalación, por ejemplo en una memoria USB): descarga **`hex-launcher-portable-x.y.z.zip`**, descomprímelo donde quieras y haz doble clic en `setup.bat`.

Las actualizaciones posteriores se ofrecen automáticamente al iniciar. Detalles: [Configuración en un equipo nuevo](#configuración-en-un-equipo-nuevo).

## Configuración en un equipo nuevo

0. **[Descarga la última versión](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, a elegir:
   - **Instalador** `hex-launcher-setup-x.y.z.exe` (recomendado): se instala en `%LOCALAPPDATA%\Programs\hex-launcher`
     sin derechos de administrador, añade **Hex Launcher** al menú Inicio y una entrada en *Aplicaciones instaladas*.
     Windows SmartScreen puede mostrar «Windows protegió su PC»: el instalador no está firmado (un certificado de firma
     de código cuesta dinero). Comprueba su hash SHA-256 y luego *Más información* → *Ejecutar de todas formas*;
   - **Versión portátil** `hex-launcher-portable-x.y.z.zip`: descomprímela en cualquier sitio (Documentos, memoria USB). No se
     instala nada; los ajustes se quedan en `data\`, junto a `setup.bat`, y viajan con la carpeta.

   O clona el repositorio.
1. Versión portátil: copia la carpeta donde quieras, **sin** su carpeta `data\` si viene de otro equipo, para que
   la detección pueda ejecutarse.
2. Haz doble clic en **`setup.bat`**, o en **Hex Launcher** en el menú Inicio (versión instalada); nunca uses
   «Ejecutar como administrador»: la herramienta se niega, a propósito. Una ventana, tres pasos:
   - **[1/3] Detección**: encuentra el Riot Client (mediante `RiotClientInstalls.json`, el archivo oficial de Riot) y todas las
     apps complementarias del catálogo ya instaladas, y luego escribe `config.json` (nunca se sobrescribe si ya
     existe: se conservan los ajustes manuales). Las dos rutas de Riot se muestran en campos editables con un botón *Examinar…*:
     una ruta incorrecta se corrige ahí mismo y se guarda con *Siguiente*, y sigue marcada en rojo hasta que apunte a un archivo real.
     Si League of Legends no está instalado, un botón ofrece hacerlo: se descarga el instalador oficial de Riot, se comprueba su
     firma y luego se inicia. Después, el juego se instala desde el Riot Client, una vez que hayas iniciado sesión en
     tu cuenta;
   - **[2/3] Apps complementarias**: un cuadro muestra todas las apps del catálogo con casillas, premarcadas según tu
     elección anterior (o según lo que esté instalado). Las apps marcadas que falten se instalan. Una casilla aparte,
     **desmarcada de forma predeterminada**, permite además desinstalar las apps no marcadas que estén presentes. Una confirmación enumera
     exactamente lo que va a ocurrir; «Cancelar» lo deja todo como está;
   - **[3/3] Accesos directos**: un cuadro para marcar los idiomas (la primera vez: JP y el idioma elegido en la parte inferior izquierda del asistente están premarcados, francés si ese idioma no tiene voces en LoL; la lista del texto forzado también propone ese idioma de forma predeterminada) y las apps
     complementarias que combinar. Se crea un acceso directo por idioma × app complementaria en el escritorio, en el menú Inicio
     (carpeta Hex Launcher) o en ambos, según las casillas «Ubicación de los accesos» (ambas de forma predeterminada). Al desmarcar una
     ubicación se eliminan de ella los accesos directos de este lanzador. Nombre: `League of Legends JP - Blitz`; sin ninguna app complementaria
     marcada, simplemente `League of Legends JP`. Los accesos directos obsoletos de este lanzador se eliminan. Si no se puede escribir en una
     ubicación (carpeta protegida, OneDrive…), se crean en la carpeta de ajustes. En el menú Inicio, los
     accesos directos solo aparecen en «Todas las aplicaciones» y en la búsqueda. Para anclarlos: clic derecho → Anclar a Inicio. Junto a ellos se coloca un acceso directo **Hex Launcher** (icono de engranaje):
     vuelve a abrir este asistente.
3. Haz doble clic en el acceso directo del idioma y la app complementaria que quieras.

Para añadir o quitar idiomas o apps complementarias más adelante: haz doble clic en **Hex Launcher** (o vuelve a ejecutar
`setup.bat`).

El propio asistente habla **francés, inglés, japonés, español, alemán, italiano, portugués (Brasil), polaco, turco,
ruso y coreano**: se abre en el idioma para mostrar de Windows
(inglés para cualquier otro idioma) y el selector de la parte inferior de la columna izquierda lo cambia en cualquier momento
sin perder lo que hayas marcado. Para forzar un idioma: `powershell -File app\setup.ps1 -Language ja`
(el mismo `-Language fr|en|ja|es|de|it|pt|pl|tr|ru|ko` en `detect-config.ps1`, `manage-companion-app.ps1` y `create-shortcuts.ps1`).

Si la detección se ha equivocado: vuelve a ejecutar `setup.bat` y corrige la ruta en la página *Bienvenida*; nunca tienes que abrir
`config.json`. Para forzar una detección nueva: elimina `config.json` de la carpeta de ajustes y vuelve a ejecutarlo.

La primera vez que inicias el juego en un idioma nuevo, el Riot Client descarga el paquete de texto + voces
(unos cientos de MB). Es normal.

## Actualizaciones

En cada inicio (acceso directo del juego o asistente), Hex Launcher pregunta a GitHub cuál es la última versión publicada: una sola
solicitud a `api.github.com`, sin enviar ningún dato, 2 segundos como máximo, durante la pantalla de carga. Si existe una versión
más reciente, una ventana propone instalarla. *Instalar* la descarga, comprueba su hash SHA-256 publicado por GitHub, la
instala y reanuda el inicio. *Más tarde* inicia el juego tal cual. La casilla «No volver a preguntar hasta la próxima versión»
silencia esa versión; la siguiente sí se propondrá.

La versión instalada se actualiza mediante su instalador. La versión portátil sustituye sus archivos en el sitio sin
tocar `data\`; si no se puede escribir en su carpeta, un botón abre la página de descarga.

Para dejar de buscar actualizaciones por completo: desmarca «Buscar actualizaciones al iniciar» en la página *Bienvenida*. Sin conexión,
no se muestra nada. Un clon del repositorio no comprueba nada.

## Desinstalar

Versión instalada: *Configuración → Aplicaciones instaladas → Hex Launcher → Desinstalar*. Los accesos directos del escritorio y del menú Inicio se
eliminan; los ajustes (`%LOCALAPPDATA%\hex-launcher\`) se conservan, por si lo reinstalas. Versión portátil: elimina los accesos
directos del escritorio, la carpeta Hex Launcher del menú Inicio y luego la carpeta del lanzador.

## Apps complementarias

Varias apps complementarias pueden convivir; cada acceso directo inicia exactamente una de ellas después del juego y
**cierra antes las demás** (dos superposiciones a la vez entran en conflicto); un acceso directo sin app complementaria las cierra todas.
En el caso de Porofessor, esto implica cerrar el cliente de Overwolf.
Nunca se desinstala nada, salvo que marques la casilla de desinstalación (o pases `-UninstallOthers`).

| App | Instalación | Desinstalación |
|---|---|---|
| **Porofessor** (Overwolf) | Instalador oficial de Overwolf, silencioso (~10 s) si Overwolf ya está presente. Sin Overwolf, aparece su ventana de instalación: síguela (~1 min, es probable un aviso de UAC) | **Interactiva**: Overwolf abre su propio menú de desinstalación con *Overwolf* **y** *Porofessor* marcados. Desmarca Overwolf si lo usas para otras apps y luego haz clic en Uninstall. La herramienta nunca decide por ti |
| **Blitz** | `winget install Blitz.Blitz`, silencioso (~15 s) | Silenciosa |
| **OP.GG** | Instalador oficial de `op.gg`, silencioso (~10 s) | Silenciosa |
| **Mobalytics** | Instalador independiente oficial de `mobalytics.gg`, silencioso (~10 s) | Silenciosa |
| **DPM** | Instalador independiente oficial de `dpm.lol`, silencioso (~12 s) | Silenciosa |

Reglas de seguridad, todas aplicadas por el código:
- la herramienta se niega a ejecutarse con privilegios elevados (administrador): los instaladores son por usuario y los comandos de desinstalación se leen
  del registro del usuario, que cualquiera de tus programas podría alterar;
- cada binario que ejecuta, ya sea un instalador descargado **o** un desinstalador leído del registro, debe llevar una
  firma Authenticode válida emitida para el editor indicado en el catálogo (`Overwolf Ltd`/IL, `OP.GG`/KR,
  `Swift Media Entertainment, Inc.`/US para Blitz, `GAMERS NET, INC.`/US para Mobalytics, `DPMLOL SAS`/FR para DPM), o para `Riot Games, Inc.`/US en el caso del instalador de League of Legends. Sin firma o con una inesperada →
  rechazado, con un mensaje que te indica que uses «Aplicaciones instaladas» de Windows;
- la propia herramienta nunca escribe en el registro de Windows: solo **lee** las claves `Uninstall`;
- si un instalador inicia la app al terminar (Mobalytics), se vuelve a cerrar: la app se inicia con el juego.

Si la instalación automática es imposible (falta winget, red caída), se abre la página de descarga oficial en
tu navegador: instala la app por tu cuenta y el lanzador la detectará en cuanto exista.

Tras desinstalar una app de Overwolf, Overwolf abre una página de opinión en el navegador; simplemente ciérrala.

Uso mediante scripts (despliegue):
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz,opgg                   # cuadro de confirmación
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz -UninstallOthers -Force # sin ningún cuadro
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps none -DryRun                 # muestra lo que ocurriría
powershell -NoProfile -ExecutionPolicy Bypass -File app\create-shortcuts.ps1 -Locales ja_JP,ko_KR -Companions blitz,opgg
```
Identificadores: `porofessor`, `blitz`, `opgg`, `mobalytics`, `dpm`, `none`. Códigos de salida: 0 correcto · 1 error · 2 cancelado o rechazado.

### Añadir una app al catálogo

Una entrada en `companion-apps.json`; el orden de la lista es la prioridad de detección.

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

| Clave | Descripción |
|---|---|
| `badge.glyph` / `badge.color` / `badge.glyphColor` | Insignia de los accesos directos de esta app: una letra (dos como máximo) sobre un disco de color `#RRGGBB`, dibujada por el lanzador; nunca un logotipo de terceros. `glyphColor` (opcional) define el color de la letra; si no, es oscura sobre un disco claro y blanca sobre uno oscuro. Insignia ausente o no válida: el acceso directo conserva el icono de bandera simple |
| `signer.organization` / `signer.country` | `O=` y `C=` del certificado de firma de código del editor, exactos y con distinción de mayúsculas y minúsculas. Léelos con `Get-AuthenticodeSignature <exe>` → `SignerCertificate.Subject`. Obligatorios para todas las apps: de lo contrario, se rechazan los instaladores y desinstaladores |
| `processNames` | Procesos que se cierran antes de desinstalar y después de una instalación que haya iniciado la app |
| `launch.path` / `launch.arguments` | Lo que el lanzador inicia después del juego. Las variables de entorno `%VAR%` se expanden |
| `detect.registryDisplayNamePattern` | Expresión regular que se compara con `DisplayName` de las claves de registro `Uninstall` (HKLM, HKLM\WOW6432Node, HKCU). OP.GG y Mobalytics incluyen su versión en el nombre, de ahí los patrones de prefijo |
| `detect.path` | Alternativa: la app se considera instalada si esta ruta existe |
| `install.strategy` | `winget` (+ `wingetId`), `download` (+ `url` en https, `arguments`) o `browser` (+ `browserUrl` en https) |
| `install.fallback` | Estrategia usada cuando falla la principal (normalmente `browser`); sus propios campos también son obligatorios |
| `install.notice` | Texto mostrado en la confirmación antes de instalar (p. ej., la nota sobre la instalación de Overwolf) |
| `install.timeoutSeconds` | Cuánto tiempo esperar a que aparezca la app después de que termine el instalador (los códigos de salida no son fiables: los desinstaladores NSIS son asíncronos, Overwolf devuelve 1223 incluso cuando todo va bien). Obligatorio, > 0 |
| `uninstall.mode` | `silent` (usa `QuietUninstallString`, o `UninstallString` + `/S`) o `interactive` (ejecuta `UninstallString` tal cual, el editor muestra su propio cuadro) |
| `uninstall.dialogProcessNames` | Modo interactivo: procesos del cuadro del editor a los que hay que esperar (Overwolf: `OWUninstallMenu`) |
| `uninstall.notice` | Texto mostrado en la confirmación antes de desinstalar (p. ej., la advertencia sobre Overwolf) |

## `config.json`

En la carpeta de ajustes: `%LOCALAPPDATA%\hex-launcher\config.json` (versión instalada), `data\config.json`
(versión portátil). Una versión anterior lo guardaba en `app\`: se recupera en el primer inicio.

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

Las barras invertidas deben ir duplicadas (`\\`): es JSON. `manage-companion-app.ps1` escribe `companionApps` a partir del
catálogo; aun así, puedes añadir a mano una entrada para una app que no esté en el catálogo (con el `id` que quieras,
usado por `-Companion`). Un `config.json` de una versión anterior (un único bloque `companionApp`) se migra
automáticamente la próxima vez que se lea.

| Clave | Descripción |
|---|---|
| `riotClientPath` | Ruta de `RiotClientServices.exe`. De forma predeterminada, en `C:\Riot Games\Riot Client\`. |
| `productSettingsPath` | El archivo yaml donde Riot guarda el idioma de LoL. Siempre en `C:\ProgramData\Riot Games\Metadata\…`, salvo que la instalación sea atípica. |
| `companionApps[].id` | Identificador usado por los accesos directos (`launch-lol.ps1 -Companion <id>`). |
| `companionApps[].name` | Nombre mostrado en la pantalla de carga. Solo estético. |
| `companionApps[].path` | Ejecutable que se inicia. |
| `companionApps[].arguments` | Argumentos de inicio. Cadena vacía `""` si no hay ninguno. |
| `checkForUpdates` | Búsqueda de actualizaciones al iniciar (casilla de la página *Bienvenida*). Ausente → `true`. |
| `forcedTextLocale` | Idioma del texto forzado elegido en `setup.bat` (p. ej., `fr_FR`), vacío en caso contrario. Sirve para preseleccionarlo en la página *Accesos directos*; son los accesos directos los que llevan la elección (`-TextLocale`). |

Si un `path` no existe en el equipo, el lanzador lo omite y muestra una advertencia en la pantalla de carga;
el juego se inicia igualmente. Lo mismo ocurre si un acceso directo pide un `id` que no está en la lista.

**Otra app de Overwolf**: conserva `OverwolfLauncher.exe` y sustituye el identificador que sigue a `-launchapp`
(visible en las propiedades del acceso directo que la app creó en el menú Inicio).

## Idiomas

Todos los idiomas que ofrece Riot están en `locales.json` y se pueden marcar durante la instalación. El acceso directo se
llama `League of Legends XX` (XX = parte del código correspondiente al país: `ja_JP` → JP, `ko_KR` → KR), seguido de
` - <app complementaria>` cuando lleva una asociada.

Icono: cada acceso directo recibe la variante con la bandera de su idioma del conjunto de iconos elegido (`app/ico/<set>/hex-launcher-xx.ico`,
p. ej., `hex-launcher-jp.ico` para `ja_JP`); si falta la bandera → el icono base del conjunto y, después, el conjunto predeterminado. El conjunto se elige en
la página *Accesos directos* de `setup.bat` (con una vista previa de su icono base) y se recuerda en `config.json` (`iconSet`);
en modo script: `create-shortcuts.ps1 -IconSet classic`. Cualquier carpeta colocada en `app/ico/` que contenga un
`hex-launcher.ico` se convierte en un conjunto seleccionable. Los conjuntos incluidos se muestran en un orden fijo con un nombre traducido
(«LoL oficial + insignias», «LoL oficial, simple», «Logo HL + insignias», «Logo HL», «Clásico (relieve)», «Bandera + logo HL»); un conjunto añadido aparece después,
con el nombre de su carpeta. En una instalación nueva, `original-badges` está preseleccionado; `flat` sigue siendo el conjunto de reserva (icono de la
ventana, bandera ausente, LoL no encontrado).
Un acceso directo con app complementaria lleva además una insignia de color en la esquina superior derecha (P Porofessor, B Blitz,
O OP.GG, M Mobalytics, D DPM), compuesta durante la instalación en la carpeta de ajustes (`icons\<set>\companion\`) (la letra desaparece por debajo de 32 px, el color se mantiene).
Los colores de las insignias son los del catálogo; un conjunto puede darles estilo con un `badge-style.json` en su carpeta:
`{ "nightVeil": true, "reducedPalette": false }`, es decir, el velo nocturno de las banderas y/o su paleta reducida (`flat` usa el velo,
`classic` ninguno de los dos). Los dos conjuntos incluidos llevan el archivo con todas las claves escritas, como plantilla para conjuntos nuevos.

Dos conjuntos «externos» usan el icono original de League of Legends, referenciado desde el `LeagueClient.exe` instalado
(carpeta leída de `RiotClientInstalls.json`); nunca se copia en el proyecto ni se distribuye:
- `original`: el icono solo (`IconLocation` apunta al binario). En ese caso, los accesos directos solo se distinguen por el nombre.
- `original-badges`: el icono con una insignia de país encima (bandera en miniatura, colores oficiales sin retocar) y, debajo de ella, la
  insignia de la app complementaria; por debajo de 32 px solo queda la insignia de país. El `.ico` compuesto se escribe en
  `icons\original-badges\companion\`, en la carpeta de ajustes, local a este equipo y fuera de la versión publicada.
Un conjunto así es una carpeta sin ningún `.ico`, señalada por `icon-source.json`: `{ "source": "league-client", "badges": true }`.
Si no se encuentra `LeagueClient.exe`, los accesos directos reciben los iconos del conjunto predeterminado.

El conjunto `logo-badges` no tiene bandera: su icono base es solo el logo HL, sin marco, ampliado y alineado abajo.
Cada acceso directo recibe la insignia de país (dividida en diagonal en el modo de texto forzado) y la insignia de la app complementaria, compuestas en este
equipo como en `original-badges`; marcador `{ "source": "set-base", "badges": true }`. Regenera el icono con
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-logo-icon.ps1` (requiere `resvg`).
El conjunto `logo` es su versión simple: el icono del instalador (logo HL centrado, sin marco), sin insignias; los accesos directos solo se distinguen por
el nombre. Marcador `{ "source": "set-base", "badges": false }`.

Para un idioma que falte en el catálogo (nuevo idioma de Riot):
1. añade una línea a `locales.json` con el código exacto tal como aparece en `available_locales` del archivo yaml;
2. (opcional) añade el dibujo de la bandera a `$FlagDrawings` en `app/lib/flag.lib.ps1` (usado por los iconos y la insignia
   de país) y ejecuta `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1 -Locales xx_XX`.

## Texto forzado (voces y texto en dos idiomas)

Voces en un idioma, texto del juego en otro: en la página *Accesos directos* de `setup.bat`, marca
«Forzar el texto del juego en:» y elige el idioma del texto. Cada idioma marcado sigue siendo el idioma de las voces y conserva su
acceso directo normal; un segundo acceso directo, `League of Legends JP-FR`, inicia el juego con el texto forzado, con su icono dividido
en diagonal (voces arriba, texto abajo).

> ⚠️ Este modo sustituye archivos del juego. Riot no permite modificar los archivos: la cuenta puede ser
> sancionada, incluso con un baneo. Bajo tu propia responsabilidad.

Durante un inicio con texto forzado, la pantalla de carga muestra «MODIFIED GAME FILES — TEXT: …» en amarillo debajo del título, seguido del nombre del idioma del texto (p. ej., «TEXT: 日本語»).

Cómo funciona: ningún ajuste de Riot separa el texto de las voces. Una vez abierto el cliente de LoL y superada su comprobación de archivos (unos quince
segundos, la pantalla de carga muestra «Texte du jeu en …»), el lanzador sustituye los dos
archivos de texto del idioma de las voces (`Global`, `UI`) por los del idioma elegido, descargados del CDN oficial de
Riot para la versión exacta instalada (~4 MB por idioma y por parche, en caché en `%LOCALAPPDATA%\hex-launcher\text\`).
Son los archivos originales firmados por Riot, idénticos a los de un jugador en ese idioma. Los archivos originales
se restauran en el siguiente inicio.

Límites:
- el cliente de LoL (menús, tienda) sigue en el idioma de las voces: solo cambia el juego durante la partida;
- colocar los archivos antes no sirve de nada: el cliente repara cualquier archivo modificado durante su comprobación;
- LoL iniciado sin un acceso directo de Hex Launcher (Riot Client y luego Jugar): al abrirse, el cliente de LoL comprueba sus archivos
  y restaura los originales; la partida se juega entonces por completo en el idioma de las voces;
- sin conexión o en caso de error, la partida se juega en el idioma de las voces (línea `TEXT` en `launch.log`, carpeta de ajustes);
- con el inicio manual, el texto se coloca en cuanto pulsas **Jugar** (10 min como máximo).

En modo script: `create-shortcuts.ps1 -Locales ja_JP -TextLocale fr_FR` (el lanzador recibe entonces
`launch-lol.ps1 -Locale ja_JP -TextLocale fr_FR`).

### Iconos

El conjunto `flat` se construye a partir del logo vectorial `tools/logo/hex-launcher-logo.svg` (marco dorado + monograma HL + gema,
fondo transparente): `tools/make-flag-icons.ps1` lo renderiza con `resvg` a 256/128/64/48/32/16 px y lo compone
sobre una bandera plana y atenuada, dibujada en GDI+ (`$FlagDrawings` en `app/lib/flag.lib.ps1`) y recortada al interior del marco, en `app/ico/flat/`. Requiere `resvg` en el PATH
(`scoop install resvg`); regenera todo con `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1`
(`-Base` solo para los iconos simples azul/verde, `-PreviewDir` para obtener también PNG de 256 px). El propio SVG se genera con
`python tools\logo\make-logo-svg.py` a partir del dibujo de referencia `tools/logo/hex-launcher-logo-drawing.png`
(Python 3, Pillow, numpy, `potrace` y `resvg` en el PATH; `--preview DIR` escribe láminas de control). La bandera se atenúa para que
el logo destaque: cada color de la bandera se ajusta a una paleta de 8 colores (`$FlagPalette`) y luego `$Background`
aplica `Saturation` 0.72 y un velo nocturno (`VeilAlpha` 60/255).

## Cómo funciona

El ajuste «Idioma» del Riot Client solo cambia el cliente, no el juego. El idioma de LoL se lee
de `settings.locale` en `product_settings.yaml`, que el Riot Client reescribe cada vez que se cierra.
Por eso el lanzador hace, en este orden:

1. Cerrar el cliente del juego si está en ejecución, mediante la API local del Riot Client, que termina la sesión de juego
   limpiamente (matar el proceso mientras Vanguard está acoplado a él es lo que provoca VAN 216 tras varios reinicios
   rápidos); matarlo es el último recurso. El Riot Client se inicia si no está en ejecución.
2. Establecer el idioma mediante la API local del Riot Client, para que él mismo escriba `settings.locale`
   (escribir ese archivo a sus espaldas no dura: lo reescribe desde la memoria en cuestión de segundos).
3. Pedirle el juego mediante la misma API, que es lo que hace el botón **Jugar**, y luego comprobar que el cliente del
   juego aparece de verdad antes de darlo por bueno.
4. De lo contrario, toma el relevo el inicio manual: se cierran todos los procesos de Riot, se reescribe `settings.locale`
   (`default_locale`, gestionado por Riot, nunca se toca), se reinicia con `--launch-product` y tú mismo pulsas
   **Jugar** en el Riot Client: el lanzador nunca se queda bloqueado en un fallo. `-NoLocalApi` fuerza ese inicio manual.
   Cuando la espera se alarga (más de 2 min), la pantalla de carga ofrece **Force manual start**: un clic pasa al
   inicio manual solo para este inicio; no se recuerda nada. La ✕ de la esquina superior derecha de la pantalla de carga detiene el
   lanzador sin hacer nada más: no se cierra nada, Riot y el juego se quedan como están, vuelve a intentarlo más tarde.
   A partir de cuatro inicios del juego en menos de cinco minutos, Vanguard muestra el error VAN 216 y cierra el cliente, sea cual sea
   la forma en que se cerró el juego. Entonces hay que reiniciar Windows; la pantalla de carga avisa a partir del tercer inicio.
5. Cerrar las demás apps complementarias de `config.json` y luego iniciar la indicada por `-Companion`, si la hay.

Texto forzado (`-TextLocale`): antes del paso 1, se deshace una colocación anterior (antes de cualquier cambio de idioma);
después del paso 3, o del 4 una vez pulsado **Jugar**, se colocan los archivos de texto del idioma elegido.

El lanzador no guarda memoria: el inicio directo se intenta siempre. Si sigue fallando en tu equipo,
marca «Inicio manual» (sección Compatibilidad con Riot) en `setup.bat`; el lanzador pasará entonces directamente a él.

## Solución de problemas

- **El juego sigue en el idioma anterior**: el Riot Client aún estaba en ejecución durante la reescritura.
  El lanzador lo cierra por sí mismo, pero si un proceso se ha quedado bloqueado, ciérralo a mano (icono de la bandeja → Salir) y vuelve a intentarlo.
- **No pasa nada al hacer doble clic**: abre un terminal de PowerShell en la carpeta y ejecuta
  `.\app\launch-lol.ps1 -Locale ja_JP` para ver el error (archivo de configuración no encontrado, ruta incorrecta…).
- **Caracteres ilegibles en la pantalla de carga o en los cuadros** (`Ã©`, `â€¦`): un `.ps1` se ha vuelto a guardar sin BOM.
  Todos los scripts (`launch-lol.ps1`, `manage-companion-app.ps1`, `create-shortcuts.ps1`, `lib\*.ps1`) deben estar en
  **UTF-8 con BOM** (VS Code: barra de estado → codificación → «Guardar con codificación»).
- **El texto no está en el idioma forzado**: lee las líneas `TEXT` de `launch.log` (carpeta de ajustes) (sin conexión, parche en
  curso, idioma de las voces aún no instalado…).
- **Icono del acceso directo sin actualizar**: caché de iconos de Windows. Clic derecho → Actualizar en la carpeta;
  si no, cierra la sesión y vuelve a iniciarla.
- **«No lo ejecutes como administrador»**: has iniciado `setup.bat` con privilegios elevados. Inícialo de forma normal.
- **«winget no está disponible»**: falta App Installer en este Windows. Instálalo desde Microsoft Store,
  o deja que la herramienta abra la página de descarga de Blitz en tu navegador.
- **«el desinstalador … no está firmado»**: el desinstalador encontrado en el registro no está firmado por el editor esperado;
  la herramienta no lo ejecutará. Desinstala la app desde «Aplicaciones instaladas» de Windows.
- **La app complementaria sigue ahí después de «Desinstalar»**: has cerrado el cuadro del editor sin
  confirmar (Overwolf), o la desinstalación ha tardado más de lo previsto. No se ha instalado nada más; vuelve a ejecutar `setup.bat`.
- **Probar sin iniciar el juego**: `.\app\launch-lol.ps1 -Locale ja_JP -DryRun -YamlPath copy.yaml`
  muestra la pantalla de carga y reescribe la copia, sin cerrar ni iniciar nada.
  `app\manage-companion-app.ps1 -DryRun` muestra las acciones sobre las apps complementarias sin ejecutarlas.

## Confianza

- **Código abierto a la vista.** Todo el código es texto sin formato (PowerShell) en `app\`, idéntico al de este repositorio; `setup.bat` tiene una sola línea.
- **Nada sale de tu PC.** Sin cuenta, sin telemetría, sin servidor. Internet solo se usa para descargar una app
  complementaria que hayas marcado, el instalador oficial de League of Legends si lo pides, los archivos de texto del modo de texto forzado (CDN oficial de Riot) y para buscar actualizaciones en GitHub (se puede
  desactivar).
- **Nunca como administrador.** El registro de Windows se lee, nunca se escribe. La herramienta solo escribe sus ajustes
  (`%LOCALAPPDATA%\hex-launcher\` o `data\`), los accesos directos (escritorio, menú Inicio) y, en el modo de texto forzado, dos de los
  archivos de texto del juego.
- **Nada sin tu clic.** League of Legends solo se instala si haces clic en su botón. Una app complementaria solo se instala o desinstala después de *Aplicar*, y la lista de
  acciones se muestra antes.
- **El juego no se modifica**, salvo en el modo de texto forzado: el idioma pasa por la API local del Riot Client,
  igual que su propio ajuste.
- **Verificable.** El SHA-256 del instalador y del zip se publica con cada versión, y la actualización
  automática rechaza cualquier archivo que no coincida. Única dependencia binaria: la `libzstd.dll` oficial, cuyo hash se
  comprueba antes de cargarla.

## Contenido de la carpeta

| Archivo | Función |
|---|---|
| `setup.bat` | **Haz doble clic aquí** (antes `install.bat`): abre el asistente de configuración (una sola ventana: detección, apps complementarias, accesos directos). Versión instalada: el acceso directo **Hex Launcher** del menú Inicio |
| `data/` | Solo versión portátil: los ajustes (`config.json`, registro, iconos compuestos), junto a `setup.bat`. Versión instalada: `%LOCALAPPDATA%\hex-launcher\` |
| `README.txt` | Guía rápida (11 idiomas) |
| `app/` | El motor: no hay nada que editar ahí |
| `app/setup.ps1` | El asistente de configuración (ventana única con la estética de LoL) |
| `app/locales.json` | Catálogo de los idiomas ofrecidos durante la instalación (código de Riot + nombre mostrado) |
| `app/companion-apps.json` | Catálogo de apps complementarias: cómo detectar, instalar, desinstalar e iniciar cada una, y quién firma sus binarios |
| `app/launch-lol.ps1` | El lanzador: cierra el Riot Client, fuerza el idioma, reinicia el juego (+ la app complementaria indicada por `-Companion`) |
| `app/detect-config.ps1` | Llamado por `setup.bat`: detecta Riot y las apps complementarias ya instaladas |
| `app/manage-companion-app.ps1` | Llamado por `setup.bat`: selector de apps complementarias, instala las que faltan, desinstala si se pide |
| `app/create-shortcuts.ps1` | Llamado por `setup.bat`: selector de idioma + app complementaria y, después, un `.lnk` por combinación en el escritorio y/o en el menú Inicio (usa la carpeta de ajustes si no se puede escribir en una ubicación) |
| `app/remove-shortcuts.ps1` | Llamado por el desinstalador: elimina del escritorio y del menú Inicio los accesos directos de esta copia |
| `app/lib/app-data.lib.ps1` | Carpeta de ajustes (instalada o portátil), tipo de copia, recuperación de un `config.json` dejado en `app\` por una versión anterior |
| `app/lib/update.lib.ps1` / `update-prompt.lib.ps1` / `update-install.lib.ps1` | Actualizaciones: última versión de GitHub, ventana «Actualización disponible», descarga con comprobación SHA-256 y luego instalación |
| `app/lib/icon.lib.ps1` / `icon-badge.lib.ps1` | Lectura/escritura de `.ico`, icono de un binario leído en memoria, composición de las insignias de app complementaria y de país |
| `app/lib/flag.lib.ps1` / `riot-install.lib.ps1` | Banderas dibujadas en GDI+ (una única definición para los iconos y las insignias de país); Riot Client y `LeagueClient.exe` leídos de los archivos oficiales de Riot |
| `app/lib/riot-game-install.lib.ps1` | Instalación de League of Legends: instalador oficial para el servidor de tu país, firma comprobada antes de ejecutarlo |
| `app/lib/i18n.lib.ps1` / `app/i18n/` | Traducciones del asistente y de la consola: un diccionario por idioma (`fr.json`, `en.json`, `ja.json`…), con las mismas claves en todos |
| `app/lib/companion-app.lib.ps1` | Funciones compartidas: catálogo, detección mediante el registro (solo lectura), comando de desinstalación, comprobación de la firma Authenticode |
| `app/lib/launch-config.lib.ps1` | Funciones compartidas: lectura/escritura de `config.json`, migración del antiguo formato de una sola app |
| `app/lib/splash.lib.ps1` | Pantalla de carga animada compartida (inicio del juego, instalación de apps complementarias) |
| `app/lib/forced-text.lib.ps1` / `riot-text-files.lib.ps1` / `riot-cdn.lib.ps1` | Texto forzado: colocación y restauración de los archivos de texto; lectura de `Game.ok` y `Game.manifest` (solo lectura) y caché; descargas por rangos desde el CDN de Riot |
| `app/lib/zstd.lib.ps1` / `rman-reader.cs` / `native/libzstd.dll` | Descompresión zstd (DLL oficial, hash comprobado) y lectura del manifiesto RMAN del actualizador de Riot |
| `app/lib/icon-split.lib.ps1` | Icono dividido en diagonal de los accesos directos con texto forzado |
| `tests/` | Pruebas de Pester (`Invoke-Pester -Path tests`) |
| `tools/` | Solo desarrollo, no se distribuye: `make-release.ps1`, `fetch-libzstd.ps1` (vuelve a descargar `libzstd.dll` de la versión oficial y comprueba sus hashes), `make-flag-icons.ps1` (regenera el conjunto de iconos `flat` a partir del logo vectorial), `make-logo-icon.ps1` (regenera el icono del conjunto `logo-badges`), `watch-launch.ps1` (prueba real: inicia el juego y registra las escrituras en los archivos de texto), `logo/make-logo-svg.py` + `logo/hex-launcher-logo-drawing.png` → `logo/hex-launcher-logo.svg` (el logo HL original, fuente de referencia) |
| `app/ico/` | Conjuntos de iconos, una carpeta por cada uno: `flat/` (predeterminado: bandera plana detrás del logo HL) y `classic/` (los antiguos iconos en relieve); cada uno contiene el icono base + una variante con bandera por idioma (`hex-launcher-xx.ico`); los iconos de bandera + insignia compuestos en este equipo van a la carpeta de ajustes (`icons\<set>\companion\`). `original/` y `original-badges/` solo contienen un marcador `icon-source.json`: el icono original del juego, referenciado desde el `LeagueClient.exe` instalado, solo o con insignias de país y de app complementaria compuestas en este equipo; `logo-badges/`: un único icono base (logo HL sin marco ni bandera), sobre el que se componen en este equipo las insignias de país y de app complementaria; `logo/`: el mismo icono que el instalador, sin insignias |

## Desarrollo

Para ejecutar el lanzador no hace falta nada aparte de Windows 10/11. Para contribuir, sí:

| Necesidad | Herramienta | De dónde sale |
|---|---|---|
| Ejecutar los scripts, interfaz WinForms, dibujo GDI+ | Windows PowerShell 5.1, .NET Framework (`System.Drawing`, `System.Windows.Forms`) | integrado en Windows |
| Pruebas | Pester 3.4 | incluido con Windows PowerShell 5.1 |
| Regenerar el conjunto de iconos `flat` (`tools/make-flag-icons.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Regenerar el icono del conjunto `logo-badges` (`tools/make-logo-icon.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Regenerar el SVG del logo (`tools/logo/make-logo-svg.py`) | Python 3 con Pillow y numpy, `potrace` (PNG → SVG), `resvg` | `pip install pillow numpy` · `scoop install potrace resvg` |
| Crear el instalador (`tools/make-release.ps1`) | Inno Setup 6 | `winget install --id JRSoftware.InnoSetup --exact` |
| Publicar una versión (`tools/make-release.ps1 -Publish`) | GitHub CLI `gh`, con la sesión iniciada | `scoop install gh` o https://cli.github.com |
| Cambiar la versión de `libzstd.dll` (`tools/fetch-libzstd.ps1`) | ninguna (PowerShell) | versión oficial https://github.com/facebook/zstd/releases |

Todo lo que hay en `tools/` y `tests/` queda fuera del zip publicado. Los colores de las banderas pasan por la paleta reducida y la atenuación de
`app/lib/palette.lib.ps1`; las insignias de las apps complementarias solo adoptan su velo nocturno y/o su paleta reducida en los conjuntos que lo piden (`badge-style.json`).

## Pruebas

Pester 3.4 viene incluido con Windows PowerShell 5.1; no hay nada que instalar:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Pester -Path tests"
```
Los instaladores, los desinstaladores, la red y el registro están simulados: las pruebas nunca tocan el equipo.

## Creado con claude_forge

Este lanzador se ha desarrollado con [Claude Code](https://claude.com/claude-code) y la skill
**[claude_forge](https://github.com/jeanchristoph/claude_forge)**: un flujo de desarrollo basado en ramas,
con un brief validado antes de la primera línea de código, un plan estructurado, un registro de decisiones llevado en tiempo real y pruebas escritas
a la vez que el código. Los archivos de seguimiento están en `.forge/`: cada rama guarda ahí su brief, su plan y su registro, legibles
para cualquiera.
