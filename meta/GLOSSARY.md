# GLOSSARY.md — AseHub

## Conceitos do projeto
- **AseHub** — nome do projeto; extensão Aseprite que centraliza acesso a scripts e
  comandos de extensões numa única Dialog não-modal.
- **Script avulso** — arquivo .lua na pasta de scripts do Aseprite (File > Scripts >
  Open Scripts Folder); executado via `app.command.RunScript`.
- **Extensão** — pacote .aseprite-extension com package.json e main.lua; registra
  comandos permanentes em menus do Aseprite via `plugin:newCommand`.
- **Comando de extensão** — função registrada por uma extensão via
  `plugin:newCommand{ id=..., onclick=... }`; invocável via `app.command[id]()`.
- **Sidecar / asehub.json** — arquivo JSON opcional na raiz de uma extensão que descreve
  seus comandos ao AseHub (id, label, description, category).
- **Hub Manifest** — sinônimo de sidecar / asehub.json.
- **Full trust** — permissão concedida pelo usuário para leitura/escrita de arquivos via
  io.open; exigida para leitura de package.json e asehub.json.
- **Modo degradado** — estado do AseHub quando full trust não foi concedido; lista scripts
  por nome sem descrições e omite comandos de extensão.
- **Scanner** — módulo scanner.lua; descobre scripts e extensões via app.fs; lê asehub.json
  sob demanda (lazy).
- **Dois estágios** — estratégia do scanner: estágio 1 lista nomes (rápido, app.fs);
  estágio 2 lê JSON ao selecionar (lazy).
- **PixelForge** — ecossistema de ferramentas de geração procedural de pixel art ao qual
  o AseHub se integra como ponto de entrada.

## Arquivos e módulos
- `package.json` — manifesto da extensão AseHub.
- `main.lua` — ponto de entrada; registra "asehub_open"; carrega core.lua.
- `core.lua` — orquestra scanner e ui; mantém referência do Dialog viva contra GC.
- `scanner.lua` — descobre scripts e extensões; lê asehub.json lazy.
- `ui.lua` — Dialog não-modal: searchbox, listbox, painel de detalhe, botão Executar.
- `config.lua` — persistência de favoritos e categorias via plugin.preferences.
- `asehub.json` — sidecar que uma extensão inclui para se registrar no AseHub.

## Comandos / identificadores
- `asehub_open` — ID do comando registrado pela extensão AseHub; acionável via menu ou
  atalho de teclado configurado pelo usuário em Edit > Keyboard Shortcuts.
- `asehub_quick` — ID do comando do modo mini-hub (F3 do roadmap).
- `app.command.RunScript{ filename=... }` — API Lua para executar script avulso.
- `app.command[id]()` — API Lua para executar comando de extensão pelo ID registrado.
- `plugin.preferences` — tabela Lua persistida entre sessões; usada para favoritos e
  configuração do usuário.
- `app.fs.userScriptsPath` — caminho da pasta de scripts do Aseprite (OS-agnostic).
- `app.fs.userConfigPath` — caminho da pasta de configuração do Aseprite (OS-agnostic);
  extensões ficam em `/extensions/` dentro dela.
