# Hex Launcher

[English](README.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [Español](README.es.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · **Português** · [Polski](README.pl.md) · [Türkçe](README.tr.md) · [Русский](README.ru.md) · [한국어](README.ko.md)

> **Sem afiliação com a Riot Games.** A Riot Games não endossa nem patrocina este projeto. League of Legends e Riot Games são marcas comerciais ou marcas registradas da Riot Games, Inc.

> **Use por sua conta e risco.** Esta ferramenta não é um software da Riot e é usada por sua conta e risco: o autor não pode ser responsabilizado por nenhuma sanção aplicada à sua conta Riot (suspensão, banimento), nem por qualquer outro dano.

**Somente Windows, por enquanto** (Windows 10/11, PowerShell 5.1 incluído — o macOS não é compatível).

Auxiliar de inicialização do League of Legends para Windows: inicie o jogo no idioma que quiser
(japonês, francês…) a partir de um atalho na Área de Trabalho, com uma pequena tela de abertura animada e sem janela preta de console,
e gerencie seus **apps complementares** (Porofessor, Blitz, OP.GG, Mobalytics, DPM) — marque os que você quer,
eles são instalados para você, e você recebe um atalho por idioma × app complementar
(`League of Legends JP - Blitz`, `League of Legends JP - Porofessor`…).

> **Nenhum dado coletado, nenhuma telemetria, nenhuma conta.** A ferramenta só se comunica com o Riot Client do seu PC, só acessa a internet para
> um app complementar que você marcou, para instalar o League of Legends se você pedir e para verificar se existe uma nova versão
> (pode ser desativado), recusa-se a ser executada como administrador e não instala nada sem o seu clique. `setup.bat` tem uma linha; todo o código é texto simples. Detalhes: [Confiança](#confiança).

## Instalar

1. Abra a **[versão mais recente](https://github.com/jeanchristoph/hex-launcher/releases/latest)** e, na seção *Assets*, no fim da página, baixe **`hex-launcher-setup-x.y.z.exe`**.
2. Clique duas vezes no arquivo. Se o Windows mostrar “O Windows protegeu o computador” (o instalador não é assinado): *Mais informações* → *Executar assim mesmo*.
3. No final, o assistente é aberto: detecção, apps complementares, atalhos. Depois, inicie o jogo pelos atalhos “League of Legends XX” na Área de Trabalho ou no Menu Iniciar.

**Versão portátil** (sem instalação, por exemplo em um pendrive): baixe **`hex-launcher-portable-x.y.z.zip`**, descompacte onde quiser e clique duas vezes em `setup.bat`.

As atualizações seguintes são oferecidas automaticamente ao iniciar. Detalhes: [Configuração em um novo computador](#configuração-em-um-novo-computador).

## Configuração em um novo computador

0. **[Baixe a versão mais recente](https://github.com/jeanchristoph/hex-launcher/releases/latest)**, em um destes formatos:
   - **Instalador** `hex-launcher-setup-x.y.z.exe` (recomendado): instala em `%LOCALAPPDATA%\Programs\hex-launcher`
     sem direitos de administrador, adiciona o **Hex Launcher** ao Menu Iniciar e uma entrada em *Aplicativos instalados*.
     O Windows SmartScreen pode mostrar “O Windows protegeu o computador”: o instalador não é assinado (um certificado
     de assinatura de código custa dinheiro). Confira o hash SHA-256 e depois clique em *Mais informações* → *Executar assim mesmo*;
   - **Versão portátil** `hex-launcher-portable-x.y.z.zip`: descompacte em qualquer lugar (Documentos, pendrive). Nada é
     instalado; as configurações ficam em `data\`, ao lado de `setup.bat`, e acompanham a pasta.

   Ou clone o repositório.
1. Versão portátil: copie a pasta para qualquer lugar — **sem** a pasta `data\` se ela vier de outro computador, para que a
   detecção possa ser feita.
2. Clique duas vezes em **`setup.bat`**, ou em **Hex Launcher** no Menu Iniciar (versão instalada) — nunca use
   “Executar como administrador”: a ferramenta recusa, de propósito. Uma janela, três etapas:
   - **[1/3] Detecção** — encontra o Riot Client (por meio de `RiotClientInstalls.json`, o arquivo oficial da Riot) e todos os
     apps complementares do catálogo já instalados, depois grava `config.json` (nunca sobrescrito se já
     existir: as configurações manuais são preservadas). Os dois caminhos da Riot aparecem em campos editáveis com um botão *Procurar…*:
     um caminho errado é corrigido ali mesmo e salvo ao clicar em *Avançar*, e fica sinalizado em vermelho até apontar para um arquivo real.
     Se o League of Legends não estiver instalado, um botão oferece a instalação: o instalador oficial da Riot é baixado, a
     assinatura é verificada e ele é iniciado. O jogo é então instalado pelo Riot Client, depois que você entrar na
     sua conta;
   - **[2/3] Apps complementares** — uma tela lista todos os apps do catálogo com caixas de seleção, pré-marcadas conforme sua
     escolha anterior (ou conforme o que está instalado). Os apps marcados que estiverem ausentes são instalados. Uma caixa separada,
     **desmarcada por padrão**, permite também desinstalar os apps desmarcados que estiverem presentes. Uma confirmação lista
     exatamente o que vai acontecer; “Cancelar” mantém tudo como está;
   - **[3/3] Atalhos** — uma tela para marcar os idiomas (na primeira vez: JP e o idioma escolhido no canto inferior esquerdo do assistente vêm pré-marcados, ou o francês se esse idioma não tiver dublagem no LoL; a lista do texto forçado também oferece esse idioma por padrão) e os apps
     complementares a combinar. Um atalho por idioma × app complementar é criado na Área de Trabalho, no Menu Iniciar
     (pasta Hex Launcher) ou em ambos, conforme as caixas “Locais dos atalhos” (ambos por padrão). Desmarcar um
     local remove dele os atalhos deste launcher. Nome: `League of Legends JP - Blitz`; sem nenhum app complementar
     marcado, apenas `League of Legends JP`. Os atalhos obsoletos deste launcher são removidos. Se um local não
     permitir gravação (pasta protegida, OneDrive…), eles são criados na pasta de configurações. No Menu Iniciar, os
     atalhos só aparecem em “Todos os aplicativos” e na pesquisa. Para fixá-los: clique com o botão direito → Fixar em Iniciar. Um atalho **Hex Launcher** (ícone de engrenagem) é colocado junto: ele
     reabre este assistente.
3. Clique duas vezes no atalho do idioma e do app complementar que você quer.

Para adicionar ou remover idiomas ou apps complementares depois: clique duas vezes em **Hex Launcher** (ou execute
`setup.bat` novamente).

O próprio assistente fala **francês, inglês, japonês, espanhol, alemão, italiano, português (Brasil), polonês, turco,
russo e coreano**: ele é aberto no idioma de exibição do Windows
(inglês para qualquer outro idioma), e o seletor na parte inferior da coluna esquerda permite trocar a qualquer momento
sem perder o que você marcou. Para forçar um idioma: `powershell -File app\setup.ps1 -Language ja`
(o mesmo `-Language fr|en|ja|es|de|it|pt|pl|tr|ru|ko` em `detect-config.ps1`, `manage-companion-app.ps1` e `create-shortcuts.ps1`).

Se a detecção errou: execute `setup.bat` novamente e corrija o caminho na página *Boas-vindas* — você nunca precisa abrir
`config.json`. Para forçar uma nova detecção: exclua `config.json` da pasta de configurações e execute novamente.

Na primeira vez que você inicia em um novo idioma, o Riot Client baixa o pacote de texto + vozes
(algumas centenas de MB). Isso é esperado.

## Atualizações

A cada inicialização (atalho do jogo ou assistente), o Hex Launcher pergunta ao GitHub qual é a última versão publicada: uma única
solicitação a `api.github.com`, sem envio de dados, 2 segundos no máximo, durante a tela de carregamento. Se existir uma versão mais
recente, uma janela oferece a instalação. *Instalar* baixa a versão, verifica o hash SHA-256 publicado pelo GitHub, faz a
instalação e retoma a inicialização. *Mais tarde* inicia o jogo como está. A caixa “Não perguntar novamente até a próxima versão”
silencia essa versão; a seguinte será oferecida.

A versão instalada é atualizada pelo instalador. A versão portátil substitui seus próprios arquivos no lugar, sem
tocar em `data\`; se a pasta não permitir gravação, um botão abre a página de download.

Para parar de verificar de vez: desmarque “Verificar atualizações ao iniciar” na página *Boas-vindas*. Sem rede,
nada é exibido. Um clone do repositório não verifica nada.

## Desinstalar

Versão instalada: *Configurações → Aplicativos instalados → Hex Launcher → Desinstalar*. Os atalhos da Área de Trabalho e do Menu Iniciar são
removidos; as configurações (`%LOCALAPPDATA%\hex-launcher\`) permanecem, para uma reinstalação. Versão portátil: exclua os atalhos da
Área de Trabalho, a pasta Hex Launcher do Menu Iniciar e depois a pasta do launcher.

## Apps complementares

Vários apps complementares podem coexistir; cada atalho inicia exatamente um deles depois do jogo e
**fecha os outros antes** (dois overlays ao mesmo tempo entram em conflito) — um atalho sem app complementar fecha todos.
No caso do Porofessor, isso significa fechar o cliente Overwolf.
Nada é desinstalado, a menos que você marque a caixa de desinstalação (ou passe `-UninstallOthers`).

| App | Instalação | Desinstalação |
|---|---|---|
| **Porofessor** (Overwolf) | Instalador oficial da Overwolf, silencioso (~10 s) quando o Overwolf já está presente. Sem o Overwolf, a janela de instalação dele aparece: siga as instruções (~1 min, uma solicitação do UAC é provável) | **Interativa**: o Overwolf abre seu próprio menu de desinstalação com *Overwolf* **e** *Porofessor* marcados. Desmarque o Overwolf se você o usa para outros apps e depois clique em Uninstall. A ferramenta nunca decide por você |
| **Blitz** | `winget install Blitz.Blitz`, silencioso (~15 s) | Silenciosa |
| **OP.GG** | Instalador oficial de `op.gg`, silencioso (~10 s) | Silenciosa |
| **Mobalytics** | Instalador oficial independente de `mobalytics.gg`, silencioso (~10 s) | Silenciosa |
| **DPM** | Instalador oficial independente de `dpm.lol`, silencioso (~12 s) | Silenciosa |

Regras de segurança, todas aplicadas pelo código:
- a ferramenta se recusa a ser executada com privilégios elevados (administrador) — os instaladores são por usuário, e os comandos de desinstalação são lidos
  do registro do usuário, que qualquer programa seu poderia alterar;
- todo binário que ela executa — um instalador baixado **ou** um desinstalador lido do registro — deve ter uma
  assinatura Authenticode válida emitida para o fornecedor indicado no catálogo (`Overwolf Ltd`/IL, `OP.GG`/KR,
  `Swift Media Entertainment, Inc.`/US para o Blitz, `GAMERS NET, INC.`/US para o Mobalytics, `DPMLOL SAS`/FR para o DPM), ou para `Riot Games, Inc.`/US no caso do instalador do League of Legends. Sem assinatura ou com assinatura inesperada →
  recusado, com uma mensagem orientando você a usar “Aplicativos instalados” do próprio Windows;
- a ferramenta em si nunca grava no registro do Windows: ela apenas **lê** as chaves `Uninstall`;
- se um instalador iniciar o app ao terminar (Mobalytics), ele é fechado novamente — o app é iniciado com o jogo.

Se a instalação automática for impossível (winget ausente, rede fora do ar), a página oficial de download é aberta no
seu navegador: instale o app você mesmo, e o launcher o reconhece assim que ele existir.

Depois que um app do Overwolf é desinstalado, o Overwolf abre uma página de opinião no navegador; basta fechá-la.

Uso por script (implantação):
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz,opgg                   # caixa de confirmação
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps blitz -UninstallOthers -Force # nenhuma caixa de diálogo
powershell -NoProfile -ExecutionPolicy Bypass -File app\manage-companion-app.ps1 -Apps none -DryRun                 # mostra o que aconteceria
powershell -NoProfile -ExecutionPolicy Bypass -File app\create-shortcuts.ps1 -Locales ja_JP,ko_KR -Companions blitz,opgg
```
Ids: `porofessor`, `blitz`, `opgg`, `mobalytics`, `dpm`, `none`. Códigos de saída: 0 ok · 1 erro · 2 cancelado ou recusado.

### Adicionar um app ao catálogo

Uma entrada em `companion-apps.json`; a ordem da lista é a prioridade de detecção.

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

| Chave | Descrição |
|---|---|
| `badge.glyph` / `badge.color` / `badge.glyphColor` | Selo nos atalhos deste app: uma letra (duas no máximo) sobre um disco colorido `#RRGGBB`, desenhado pelo launcher — nunca um logo de terceiros. `glyphColor` (opcional) define a cor da letra; caso contrário, ela é escura sobre disco claro e branca sobre disco escuro. Selo ausente ou inválido: o atalho mantém o ícone de bandeira simples |
| `signer.organization` / `signer.country` | `O=` e `C=` do certificado de assinatura de código do fornecedor, exatos e com distinção entre maiúsculas e minúsculas. Leia-os com `Get-AuthenticodeSignature <exe>` → `SignerCertificate.Subject`. Obrigatórios para todos os apps: sem eles, instaladores e desinstaladores são recusados |
| `processNames` | Processos fechados antes da desinstalação e depois de uma instalação que iniciou o app |
| `launch.path` / `launch.arguments` | O que o launcher inicia depois do jogo. As variáveis de ambiente `%VAR%` são expandidas |
| `detect.registryDisplayNamePattern` | Expressão regular comparada com o `DisplayName` das chaves de registro `Uninstall` (HKLM, HKLM\WOW6432Node, HKCU). OP.GG e Mobalytics incluem a versão no nome, daí os padrões por prefixo |
| `detect.path` | Alternativa: o app é considerado instalado se este caminho existir |
| `install.strategy` | `winget` (+ `wingetId`), `download` (+ `url` em https, `arguments`) ou `browser` (+ `browserUrl` em https) |
| `install.fallback` | Estratégia usada quando a principal falha (geralmente `browser`); os campos próprios dela também são obrigatórios |
| `install.notice` | Texto exibido na confirmação antes da instalação (por exemplo, a observação sobre a instalação do Overwolf) |
| `install.timeoutSeconds` | Quanto tempo esperar até o app aparecer depois que o instalador termina (os códigos de saída não são confiáveis: os desinstaladores NSIS são assíncronos, o Overwolf retorna 1223 mesmo em caso de sucesso). Obrigatório, > 0 |
| `uninstall.mode` | `silent` (usa `QuietUninstallString`, ou `UninstallString` + `/S`) ou `interactive` (executa `UninstallString` como está, o fornecedor mostra sua própria caixa de diálogo) |
| `uninstall.dialogProcessNames` | Modo interativo: processos da caixa de diálogo do fornecedor a aguardar (Overwolf: `OWUninstallMenu`) |
| `uninstall.notice` | Texto exibido na confirmação antes da desinstalação (por exemplo, o aviso sobre o Overwolf) |

## `config.json`

Na pasta de configurações: `%LOCALAPPDATA%\hex-launcher\config.json` (versão instalada), `data\config.json`
(versão portátil). Uma versão anterior o guardava em `app\`: ele é recuperado na primeira inicialização.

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

As barras invertidas devem ser duplicadas (`\\`) — é JSON. `companionApps` é gravado por `manage-companion-app.ps1` a partir do
catálogo; você ainda pode adicionar manualmente uma entrada para um app que não está no catálogo (qualquer `id` à sua escolha,
usado por `-Companion`). Um `config.json` de uma versão mais antiga (bloco único `companionApp`) é migrado
automaticamente na próxima leitura.

| Chave | Descrição |
|---|---|
| `riotClientPath` | Caminho para `RiotClientServices.exe`. Por padrão, em `C:\Riot Games\Riot Client\`. |
| `productSettingsPath` | O arquivo yaml em que a Riot armazena o idioma do LoL. Sempre em `C:\ProgramData\Riot Games\Metadata\…`, exceto em instalações incomuns. |
| `companionApps[].id` | Identificador usado pelos atalhos (`launch-lol.ps1 -Companion <id>`). |
| `companionApps[].name` | Nome exibido na tela de abertura. Apenas visual. |
| `companionApps[].path` | Executável a iniciar. |
| `companionApps[].arguments` | Argumentos de inicialização. String vazia `""` se não houver. |
| `checkForUpdates` | Verificação de atualizações ao iniciar (caixa de seleção na página *Boas-vindas*). Ausente → `true`. |
| `forcedTextLocale` | Idioma do texto forçado escolhido em `setup.bat` (por exemplo, `fr_FR`), vazio caso contrário. Usado para pré-selecioná-lo na página *Atalhos*; são os atalhos que carregam a escolha (`-TextLocale`). |

Se um `path` não existir no computador, o launcher o ignora e mostra um aviso na tela de abertura —
o jogo é iniciado mesmo assim. O mesmo vale se um atalho pedir um `id` que não está na lista.

**Outro app do Overwolf**: mantenha `OverwolfLauncher.exe` e substitua o identificador após `-launchapp`
(visível nas propriedades do atalho que o app criou no Menu Iniciar).

## Idiomas

Todos os idiomas oferecidos pela Riot estão em `locales.json` e podem ser marcados na instalação. O atalho se
chama `League of Legends XX` (XX = parte do código referente ao país: `ja_JP` → JP, `ko_KR` → KR), seguido de
` - <app complementar>` quando há um associado.

Ícone: cada atalho recebe a variante com a bandeira do seu idioma no conjunto de ícones escolhido (`app/ico/<set>/hex-launcher-xx.ico`,
por exemplo `hex-launcher-jp.ico` para `ja_JP`); bandeira ausente → o ícone base do conjunto, depois o conjunto padrão. O conjunto é escolhido na
página *Atalhos* de `setup.bat` (com uma prévia do ícone base) e memorizado em `config.json` (`iconSet`);
em modo script: `create-shortcuts.ps1 -IconSet classic`. Qualquer pasta colocada em `app/ico/` que contenha um
`hex-launcher.ico` se torna um conjunto selecionável. Os conjuntos incluídos são listados em uma ordem fixa com um nome traduzido
(“LoL oficial + selos”, “LoL oficial, sem selos”, “Logo HL + selos”, “Logo HL”, “Clássico (relevo)”, “Bandeira + logo HL”); um conjunto adicionado vem depois,
com o nome da sua pasta. Em uma instalação nova, `original-badges` vem pré-selecionado; `flat` continua sendo o conjunto alternativo (ícone
da janela, bandeira ausente, LoL não encontrado).
Um atalho com app complementar também leva um selo colorido no canto superior direito — P Porofessor, B Blitz,
O OP.GG, M Mobalytics, D DPM — composto na instalação dentro da pasta de configurações (`icons\<set>\companion\`) (a letra é omitida abaixo de 32 px, a cor permanece).
As cores dos selos são as do catálogo; um conjunto pode estilizá-los com um `badge-style.json` na sua pasta:
`{ "nightVeil": true, "reducedPalette": false }` — o véu noturno das bandeiras e/ou a paleta reduzida delas (`flat` usa o véu,
`classic` nenhum dos dois). Os dois conjuntos incluídos trazem o arquivo com todas as chaves explícitas, como modelo para novos conjuntos.

Dois conjuntos “externos” usam o ícone original do League of Legends, referenciado a partir do `LeagueClient.exe` instalado
(pasta lida de `RiotClientInstalls.json`) — nunca copiado para o projeto, nunca distribuído:
- `original`: o ícone puro (`IconLocation` aponta para o binário). Os atalhos então se diferenciam apenas pelo nome.
- `original-badges`: o ícone com um selo de país por cima (bandeira em miniatura, cores oficiais sem alteração) e, abaixo dele, o
  selo do app complementar; abaixo de 32 px, só o selo de país permanece. O `.ico` composto é gravado em
  `icons\original-badges\companion\` na pasta de configurações, local a este computador e fora da versão distribuída.
Um conjunto desse tipo é uma pasta sem nenhum `.ico`, marcada por `icon-source.json`: `{ "source": "league-client", "badges": true }`.
Se `LeagueClient.exe` não for encontrado, os atalhos recebem os ícones do conjunto padrão.

O conjunto `logo-badges` não tem bandeira: seu ícone base é apenas o logo HL, sem moldura, ampliado e alinhado à parte inferior.
Cada atalho recebe o selo de país (dividido na diagonal no modo de texto forçado) e o selo do app complementar, compostos neste
computador como em `original-badges`; marcador `{ "source": "set-base", "badges": true }`. Gere o ícone novamente com
`powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-logo-icon.ps1` (`resvg` necessário).
O conjunto `logo` é a versão simples dele: o ícone do instalador (logo HL centralizado, sem moldura), sem selo; os atalhos se diferenciam
apenas pelo nome. Marcador `{ "source": "set-base", "badges": false }`.

Para um idioma ausente do catálogo (novo locale da Riot):
1. adicione uma linha a `locales.json` com o código exato, como aparece em `available_locales` do arquivo yaml;
2. (opcional) adicione o desenho da bandeira a `$FlagDrawings` em `app/lib/flag.lib.ps1` (usado pelos ícones e pelo selo
   de país) e execute `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1 -Locales xx_XX`.

## Texto forçado (vozes e texto em dois idiomas)

Vozes em um idioma, texto do jogo em outro: na página *Atalhos* de `setup.bat`, marque
“Forçar o texto do jogo em:” e escolha o idioma do texto. Cada idioma marcado continua sendo o das vozes e mantém seu
atalho normal; um segundo atalho, `League of Legends JP-FR`, inicia o jogo com o texto forçado, com o ícone dividido
na diagonal (vozes em cima, texto embaixo).

> ⚠️ Este modo substitui arquivos do jogo. A Riot não permite modificações de arquivos: a conta pode ser
> punida, inclusive com banimento. Por sua conta e risco.

Durante uma inicialização com texto forçado, a tela de abertura mostra "MODIFIED GAME FILES — TEXT: …" em amarelo abaixo do título, seguido do nome do idioma do texto (por exemplo, "TEXT: 日本語").

Como funciona: nenhuma configuração da Riot separa texto e vozes. Quando o cliente do LoL está aberto e a verificação de arquivos dele terminou (cerca de quinze
segundos, a tela de abertura mostra "Texte du jeu en …"), o launcher substitui os dois
arquivos de texto do idioma das vozes (`Global`, `UI`) pelos do idioma escolhido, baixados do CDN oficial da Riot
para a versão exata instalada (~4 MB por idioma e por atualização do jogo, em cache em `%LOCALAPPDATA%\hex-launcher\text\`).
São os arquivos originais assinados pela Riot, idênticos aos de um jogador nesse idioma. Os arquivos originais
são recolocados na próxima inicialização.

Limites:
- o cliente do LoL (menus, loja) continua no idioma das vozes: só muda o jogo durante a partida;
- colocar os arquivos antes é inútil: o cliente repara qualquer arquivo modificado durante a verificação;
- LoL iniciado sem um atalho do Hex Launcher (Riot Client, depois Jogar): ao abrir, o cliente do LoL verifica seus arquivos
  e recoloca os originais; a partida é então jogada inteiramente no idioma das vozes;
- sem conexão ou em caso de erro, a partida é jogada no idioma das vozes (linha `TEXT` em `launch.log`, pasta de configurações);
- com o início manual, o texto é colocado assim que você clica em **Jogar** (10 min no máximo).

Em modo script: `create-shortcuts.ps1 -Locales ja_JP -TextLocale fr_FR` (o launcher então recebe
`launch-lol.ps1 -Locale ja_JP -TextLocale fr_FR`).

### Ícones

O conjunto `flat` é gerado a partir do logo vetorial `tools/logo/hex-launcher-logo.svg` (moldura dourada + monograma HL + gema,
fundo transparente): `tools/make-flag-icons.ps1` o renderiza com `resvg` em 256/128/64/48/32/16 px e o compõe
sobre uma bandeira plana e atenuada, desenhada em GDI+ (`$FlagDrawings` em `app/lib/flag.lib.ps1`) e recortada no interior da moldura, em `app/ico/flat/`. Requer `resvg` no PATH
(`scoop install resvg`); gere tudo novamente com `powershell -NoProfile -ExecutionPolicy Bypass -File tools\make-flag-icons.ps1`
(`-Base` apenas para os ícones simples azul/verde, `-PreviewDir` para obter também PNGs de 256 px). O próprio SVG é produzido por
`python tools\logo\make-logo-svg.py` a partir do desenho de referência `tools/logo/hex-launcher-logo-drawing.png`
(Python 3, Pillow, numpy, `potrace` e `resvg` no PATH; `--preview DIR` grava folhas de controle). A bandeira é atenuada para que o
logo se destaque: cada cor da bandeira é ajustada a uma paleta de 8 cores (`$FlagPalette`), depois `$Background`
aplica `Saturation` 0.72 e um véu noturno (`VeilAlpha` 60/255).

## Como funciona

A configuração “Idioma” do Riot Client só muda o launcher da Riot, não o jogo. O idioma do LoL é lido
de `settings.locale` em `product_settings.yaml`, que o Riot Client regrava toda vez que é fechado.
Por isso, o launcher faz, nesta ordem:

1. Fecha o cliente do jogo se estiver em execução — pela API local do Riot Client, que encerra a sessão do jogo
   corretamente (encerrar o processo à força enquanto o Vanguard está ligado a ele é o que provoca o VAN 216 depois de alguns reinícios
   rápidos); encerrá-lo à força é o último recurso. O Riot Client é iniciado se não estiver em execução.
2. Define o idioma pela API local do Riot Client, para que ele mesmo grave `settings.locale`
   (gravar esse arquivo sem ele saber não adianta: ele o regrava a partir da memória em segundos).
3. Pede o jogo a ele pela mesma API — o que o botão **Jogar** faz — e depois verifica se o cliente do jogo
   realmente aparece antes de considerar que deu certo.
4. Caso contrário, o início manual assume: todos os processos da Riot fechados, `settings.locale` regravado
   (`default_locale`, gerenciado pela Riot, nunca é alterado), nova inicialização com `--launch-product`, e você clica em
   **Jogar** no Riot Client: o launcher nunca falha de vez. `-NoLocalApi` força esse início manual.
   Quando a espera se prolonga (mais de 2 min), a tela de abertura oferece **Force manual start**: um clique muda para o
   início manual apenas nesta inicialização — nada é memorizado. O ✕ no canto superior direito da tela de abertura interrompe o
   launcher sem fazer mais nada — nada é fechado, a Riot e o jogo ficam como estão, tente de novo mais tarde.
   A partir de quatro inicializações do jogo em menos de cinco minutos, o Vanguard mostra o erro VAN 216 e fecha o cliente, não importa como
   o jogo foi fechado. É então necessário reiniciar o Windows — a tela de abertura avisa a partir da terceira inicialização.
5. Fecha os outros apps complementares de `config.json` e depois inicia o indicado por `-Companion`, se houver.

Texto forçado (`-TextLocale`): antes da etapa 1, uma substituição anterior é desfeita (antes de qualquer mudança de idioma);
depois da etapa 3 — ou da 4, assim que você clica em **Jogar** — os arquivos de texto do idioma escolhido são colocados.

O launcher não guarda memória: a inicialização direta é tentada todas as vezes. Se ela continuar falhando no seu computador,
marque “Início manual” (seção Compatibilidade com a Riot) em `setup.bat` — o launcher então vai direto para ele.

## Solução de problemas

- **O jogo continua no idioma antigo**: o Riot Client ainda estava em execução durante a regravação.
  O próprio launcher o fecha, mas, se um processo travar, feche-o manualmente (ícone na bandeja → Sair) e tente novamente.
- **Nada acontece ao clicar duas vezes**: abra um terminal do PowerShell na pasta e execute
  `.\app\launch-lol.ps1 -Locale ja_JP` para ver o erro (arquivo de configuração não encontrado, caminho errado…).
- **Caracteres corrompidos na tela de abertura ou nas caixas de diálogo** (`Ã©`, `â€¦`): um `.ps1` foi salvo novamente sem BOM.
  Todos os scripts (`launch-lol.ps1`, `manage-companion-app.ps1`, `create-shortcuts.ps1`, `lib\*.ps1`) devem estar em
  **UTF-8 com BOM** (VS Code: barra de status → codificação → "Save with Encoding").
- **O texto não está no idioma forçado**: leia as linhas `TEXT` de `launch.log` (pasta de configurações) (sem conexão, atualização do jogo em
  andamento, idioma das vozes ainda não instalado…).
- **Ícone do atalho desatualizado**: cache de ícones do Windows. Clique com o botão direito → Atualizar na pasta;
  se não resolver, saia da sessão e entre novamente.
- **“Não execute como administrador”**: você iniciou `setup.bat` com privilégios elevados. Inicie-o normalmente.
- **“winget não está disponível”**: o App Installer está ausente deste Windows. Instale-o pela Microsoft Store
  ou deixe a ferramenta abrir a página de download do Blitz no seu navegador.
- **“desinstalador … não assinado”**: o desinstalador encontrado no registro não é assinado pelo fornecedor esperado;
  a ferramenta não vai executá-lo. Desinstale o app em “Aplicativos instalados” do Windows.
- **O app complementar continua lá depois de “Desinstalar”**: você fechou a caixa de diálogo do fornecedor sem
  confirmar (Overwolf), ou a desinstalação demorou mais que o esperado. Nada mais foi instalado; execute `setup.bat` novamente.
- **Testar sem iniciar o jogo**: `.\app\launch-lol.ps1 -Locale ja_JP -DryRun -YamlPath copy.yaml`
  mostra a tela de abertura e regrava a cópia, sem fechar nem iniciar nada.
  `app\manage-companion-app.ps1 -DryRun` mostra as ações dos apps complementares sem executá-las.

## Confiança

- **Código aberto à leitura.** Todo o código é texto simples (PowerShell) em `app\`, idêntico a este repositório; `setup.bat` tem uma linha.
- **Nada sai do seu PC.** Nenhuma conta, nenhuma telemetria, nenhum servidor. A internet só é usada para baixar um app
  complementar que você marcou, o instalador oficial do League of Legends se você pedir, os arquivos de texto do modo de texto forçado (CDN oficial da Riot) e para verificar atualizações no GitHub (pode ser
  desativado).
- **Nunca como administrador.** O registro do Windows é lido, nunca gravado. A ferramenta só grava suas configurações
  (`%LOCALAPPDATA%\hex-launcher\` ou `data\`), os atalhos (Área de Trabalho, Menu Iniciar) e, no modo de texto forçado, dois dos
  arquivos de texto do jogo.
- **Nada sem o seu clique.** O League of Legends só é instalado se você clicar no botão dele. Um app complementar só é instalado ou desinstalado depois de *Aplicar*, e a lista de
  ações é mostrada antes.
- **O jogo não é modificado**, exceto no modo de texto forçado: o idioma passa pela API local do Riot Client,
  como na própria configuração dele.
- **Verificável.** O SHA-256 do instalador e do zip é publicado com cada versão, e a atualização
  automática recusa qualquer arquivo que não corresponda. Única dependência binária: a `libzstd.dll` oficial, cujo hash é
  verificado antes do carregamento.

## Conteúdo da pasta

| Arquivo | Função |
|---|---|
| `setup.bat` | **Clique duas vezes aqui** (antigo `install.bat`): abre o assistente de configuração (uma janela: detecção, apps complementares, atalhos). Versão instalada: o atalho **Hex Launcher** no Menu Iniciar |
| `data/` | Somente versão portátil: as configurações (`config.json`, log, ícones compostos), ao lado de `setup.bat`. Versão instalada: `%LOCALAPPDATA%\hex-launcher\` |
| `README.txt` | Início rápido (11 idiomas) |
| `app/` | O motor — nada para editar ali |
| `app/setup.ps1` | O assistente de configuração (janela única com o visual do LoL) |
| `app/locales.json` | Catálogo dos idiomas oferecidos na instalação (código da Riot + nome exibido) |
| `app/companion-apps.json` | Catálogo dos apps complementares: como detectar, instalar, desinstalar e iniciar cada um, e quem assina seus binários |
| `app/launch-lol.ps1` | O launcher: fecha o Riot Client, força o idioma, reinicia o jogo (+ o app complementar indicado por `-Companion`) |
| `app/detect-config.ps1` | Chamado por `setup.bat`: detecta a Riot e os apps complementares já instalados |
| `app/manage-companion-app.ps1` | Chamado por `setup.bat`: seleção dos apps complementares, instala os ausentes, desinstala a pedido |
| `app/create-shortcuts.ps1` | Chamado por `setup.bat`: seleção de idiomas + apps complementares, depois um `.lnk` por combinação na Área de Trabalho e/ou no Menu Iniciar (usa a pasta de configurações se um local não permitir gravação) |
| `app/remove-shortcuts.ps1` | Chamado pelo desinstalador: remove os atalhos desta cópia da Área de Trabalho e do Menu Iniciar |
| `app/lib/app-data.lib.ps1` | Pasta de configurações (instalada ou portátil), tipo de cópia, recuperação de um `config.json` deixado em `app\` por uma versão anterior |
| `app/lib/update.lib.ps1` / `update-prompt.lib.ps1` / `update-install.lib.ps1` | Atualizações: última versão no GitHub, janela “Atualização disponível”, download com SHA-256 verificado e depois instalação |
| `app/lib/icon.lib.ps1` / `icon-badge.lib.ps1` | Leitura/gravação de `.ico`, ícone de um binário lido na memória, composição dos selos de app complementar e de país |
| `app/lib/flag.lib.ps1` / `riot-install.lib.ps1` | Bandeiras desenhadas em GDI+ (uma única definição para ícones e selos de país); Riot Client e `LeagueClient.exe` lidos dos arquivos oficiais da Riot |
| `app/lib/riot-game-install.lib.ps1` | Instalação do League of Legends: instalador oficial para o servidor do seu país, assinatura verificada antes da execução |
| `app/lib/i18n.lib.ps1` / `app/i18n/` | Traduções do assistente e do console: um dicionário por idioma (`fr.json`, `en.json`, `ja.json`…), as mesmas chaves em todos |
| `app/lib/companion-app.lib.ps1` | Funções compartilhadas: catálogo, detecção pelo registro (somente leitura), comando de desinstalação, verificação da assinatura Authenticode |
| `app/lib/launch-config.lib.ps1` | Funções compartilhadas: leitura/gravação de `config.json`, migração do antigo formato de app único |
| `app/lib/splash.lib.ps1` | Tela de abertura animada compartilhada (inicialização do jogo, instalação de apps complementares) |
| `app/lib/forced-text.lib.ps1` / `riot-text-files.lib.ps1` / `riot-cdn.lib.ps1` | Texto forçado: colocação e restauração dos arquivos de texto; leitura de `Game.ok` e `Game.manifest` (somente leitura) e cache; downloads parciais a partir do CDN da Riot |
| `app/lib/zstd.lib.ps1` / `rman-reader.cs` / `native/libzstd.dll` | Descompressão zstd (DLL oficial, hash verificado) e leitura do manifesto RMAN do atualizador da Riot |
| `app/lib/icon-split.lib.ps1` | Ícone dividido na diagonal dos atalhos com texto forçado |
| `tests/` | Testes Pester (`Invoke-Pester -Path tests`) |
| `tools/` | Somente desenvolvimento, não distribuído: `make-release.ps1`, `fetch-libzstd.ps1` (baixa novamente `libzstd.dll` da versão oficial e verifica seus hashes), `make-flag-icons.ps1` (gera novamente o conjunto de ícones `flat` a partir do logo vetorial), `make-logo-icon.ps1` (gera novamente o ícone do conjunto `logo-badges`), `watch-launch.ps1` (teste em condições reais: inicia o jogo e registra as gravações nos arquivos de texto), `logo/make-logo-svg.py` + `logo/hex-launcher-logo-drawing.png` → `logo/hex-launcher-logo.svg` (o logo HL original, fonte de referência) |
| `app/ico/` | Conjuntos de ícones, uma pasta para cada: `flat/` (padrão: bandeira plana atrás do logo HL) e `classic/` (os antigos ícones em relevo); cada um contém o ícone base + uma variante com bandeira por idioma (`hex-launcher-xx.ico`); os ícones bandeira + selo compostos neste computador vão para a pasta de configurações (`icons\<set>\companion\`). `original/` e `original-badges/` contêm apenas um marcador `icon-source.json`: o ícone original do jogo, referenciado a partir do `LeagueClient.exe` instalado — puro, ou com selos de país e de app complementar compostos neste computador; `logo-badges/`: um único ícone base (logo HL sem moldura nem bandeira), sobre o qual os selos de país e de app complementar são compostos neste computador; `logo/`: o mesmo ícone do instalador, sem selo |

## Desenvolvimento

Executar o launcher não exige nada além do Windows 10/11. Contribuir, sim:

| Necessidade | Ferramenta | De onde vem |
|---|---|---|
| Executar os scripts, interface WinForms, desenho GDI+ | Windows PowerShell 5.1, .NET Framework (`System.Drawing`, `System.Windows.Forms`) | integrado ao Windows |
| Testes | Pester 3.4 | incluído no Windows PowerShell 5.1 |
| Gerar novamente o conjunto de ícones `flat` (`tools/make-flag-icons.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Gerar novamente o ícone do conjunto `logo-badges` (`tools/make-logo-icon.ps1`) | `resvg` (SVG → PNG) | `scoop install resvg` |
| Gerar novamente o SVG do logo (`tools/logo/make-logo-svg.py`) | Python 3 com Pillow e numpy, `potrace` (PNG → SVG), `resvg` | `pip install pillow numpy` · `scoop install potrace resvg` |
| Criar o instalador (`tools/make-release.ps1`) | Inno Setup 6 | `winget install --id JRSoftware.InnoSetup --exact` |
| Publicar uma versão (`tools/make-release.ps1 -Publish`) | GitHub CLI `gh`, com sessão iniciada | `scoop install gh` ou https://cli.github.com |
| Mudar a versão de `libzstd.dll` (`tools/fetch-libzstd.ps1`) | nenhuma (PowerShell) | versão oficial https://github.com/facebook/zstd/releases |

Tudo o que está em `tools/` e `tests/` fica fora do zip distribuído. As cores das bandeiras passam pela paleta reduzida e pela atenuação de
`app/lib/palette.lib.ps1`; os selos de app complementar só adotam o véu noturno e/ou a paleta reduzida nos conjuntos que pedem isso (`badge-style.json`).

## Testes

O Pester 3.4 vem com o Windows PowerShell 5.1 — nada para instalar:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Pester -Path tests"
```
Instaladores, desinstaladores, rede e registro são simulados: os testes nunca tocam no computador.

## Feito com claude_forge

Este launcher foi desenvolvido com o [Claude Code](https://claude.com/claude-code) e a skill
**[claude_forge](https://github.com/jeanchristoph/claude_forge)**: um fluxo de desenvolvimento baseado em branches —
brief validado antes da primeira linha de código, plano estruturado, registro de decisões mantido em tempo real, testes escritos
junto com o código. Os arquivos de acompanhamento ficam em `.forge/`: cada branch guarda ali seu brief, seu plano e seu registro, que qualquer pessoa
pode ler.
