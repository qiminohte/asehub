# CONTEXT.md — AseHub

## Visão Geral
AseHub é uma extensão Aseprite (Lua) que centraliza o acesso a scripts .lua avulsos e
comandos de extensões instaladas em uma única Dialog não-modal, com busca por texto,
categorias configuráveis e favoritos persistentes. Resolve o problema de ferramentas
dispersas por menus diferentes sem um ponto de acesso rápido e organizado.

## Stack Tecnológica
- **Linguagem:** Lua (Aseprite Scripting API, target >= 21)
- **Persistência:** plugin.preferences (favoritos e categorias do usuário)
- **Configuração:** JSON — sidecar `asehub.json` por extensão + `asehub-config.json` global
- **Filesystem:** app.fs (listagem de diretórios de scripts e extensões)
- **IO de arquivo:** io.open para leitura de package.json e asehub.json (requer full trust)

## Estrutura do Projeto
```
asehub/
├── package.json          # manifesto: versão, nome, contributes.scripts → main.lua
├── main.lua              # init/exit + plugin:newCommand "asehub_open" → carrega core.lua
├── core.lua              # orquestra scanner + ui; mantém referência dlg viva (anti-GC)
├── scanner.lua           # descobre scripts via app.fs; lê asehub.json sob demanda (lazy)
├── ui.lua                # Dialog não-modal: searchbox, listbox, painel detalhe, botão Executar
├── config.lua            # salva/carrega favoritos e categorias via plugin.preferences
└── README.md             # instalação, uso, formato asehub.json, atalho de teclado
```

## Convenções de Código
- **Nomes:** funções e variáveis em inglês (snake_case); comentários em PT-BR
- **Módulos:** cada arquivo retorna uma tabela (ex.: `return Scanner`); sem globals
- **Commits:** PT-BR, imperativo curto
- **Estilo:** legibilidade primeiro; sem otimização prematura

## Como o Scanner funciona (CRÍTICO)

O scanner tem duas fontes de entrada:

**Fonte 1 — Scripts avulsos:**
```lua
local scriptsPath = app.fs.userScriptsPath
for _, name in ipairs(app.fs.listFiles(scriptsPath)) do
  if name:match("%.lua$") and name ~= "AseHub.lua" then
    -- entry: { type="script", label=name:gsub("%.lua$",""), path=scriptsPath.."/"..name }
  end
end
```

**Fonte 2 — Extensões via sidecar (V1):**
Cada extensão que quiser se integrar ao AseHub inclui `asehub.json` na raiz do pacote:
```json
{
  "category": "Geração Procedural",
  "commands": [
    {
      "id": "variador_universal_run",
      "label": "Variador Universal",
      "description": "Gera N variações de cor em lote sobre o sprite aberto."
    }
  ]
}
```
O scanner varre `app.fs.userConfigPath .. "/extensions/"`, entra em cada subpasta e tenta
abrir `asehub.json`. Leitura é lazy (só ao selecionar o item).

**Execução:**
- Script: `app.command.RunScript{ filename = entry.path }`
- Comando de extensão: `app.command[entry.id]()`

## Arquitetura — pontos-chave
- Dialog não-modal (wait=false): permite usar o AseHub enquanto trabalha — ver DEC-002.
- Scanner em dois estágios (lista rápida + enriquecimento lazy): abertura instantânea — ver DEC-003.
- Full trust pedido uma vez; degrada graciosamente sem ele — ver DEC-001.
- V1 não invoca onClick de extensões por reflection; usa somente IDs declarados — ver DEC-004.

## Armadilhas Conhecidas

1. **Full trust obrigatório para io.open** — app.fs.listFiles funciona sem full trust (lista
   nomes), mas a leitura de conteúdo JSON exige que o usuário conceda acesso. Degradar
   graciosamente: listar nome do arquivo sem descrição quando io.open falhar.

2. **app.command[id]() só funciona com IDs registrados** — IDs não registrados lançam erro
   silencioso. O scanner deve validar cada ID antes de mostrá-lo na UI; remover entradas
   inválidas do resultado.

3. **Dialog:modify requer API >= 21** — Travar no início do main.lua:
   `if app.apiVersion < 21 then return app.alert("AseHub requer Aseprite com API >= 21") end`.

4. **app.fs.userConfigPath varia por OS** — Win: `%APPDATA%\Aseprite`; macOS:
   `~/Library/Application Support/Aseprite`; Linux: `~/.config/aseprite`. Nunca hardcodar
   caminhos; sempre usar `app.fs.userConfigPath` e `app.fs.userScriptsPath`.

5. **app.fs.listFiles não é recursivo** — Scripts em subpastas da pasta de scripts não
   aparecem no V1. Documentar no README; V2 pode fazer scan recursivo.

6. **Flag experimental "UI with multiple windows" quebra extensões de terceiros** — Testar
   sempre com essa flag desligada em Edit > Preferences > Experimental.

7. **Referência do Dialog e GC** — Manter a variável `dlg` em `Core` (módulo retornado por
   core.lua), não como local de função. Se o dlg for coletado pelo GC enquanto a janela
   está aberta, os callbacks param de funcionar silenciosamente.

## Contexto de Produto
- **Usuário-alvo:** artistas de pixel art com 5+ extensões/scripts instalados no Aseprite,
  especialmente usuários do ecossistema PixelForge.
- **Dor que resolve:** acesso fragmentado — scripts em File > Scripts, comandos de extensões
  espalhados por Edit/Sprite/Layer/etc., sem busca nem organização central.
- **O que é sucesso:** usuário aciona o AseHub com um atalho de teclado, digita 2–3 letras
  do nome da ferramenta e pressiona Enter em menos de 3 segundos.
- **O que deliberadamente NÃO é:** gerenciador de instalação/update de extensões; editor de
  scripts integrado; substituto do File > Scripts nativo.
