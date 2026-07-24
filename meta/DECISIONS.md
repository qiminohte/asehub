# DECISIONS.md — AseHub

## FIX-001 — app.fs.userScriptsPath levanta erro em versões antigas da API
**Data:** 2026-06-27 · **Status:** corrigido

### Sintoma
Ao abrir o AseHub no Aseprite 1.3.17.2, a console exibia:
`Field userScriptsPath does not exist` com traceback em `scanner.lua:61 → scriptsFolder`.

### Causa raiz
`app.fs.userScriptsPath` foi adicionado em versão posterior à 1.3.17.2. Acessar um campo
inexistente em `app.fs` não retorna `nil` — levanta erro imediatamente, antes de qualquer
checagem `if p and p ~= ""`. O fallback para `userConfigPath .. "/scripts"` nunca era
alcançado.

### Solução
Envolver o acesso em `pcall`:
```lua
local ok, p = pcall(function() return app.fs.userScriptsPath end)
if ok and p and p ~= "" then return p end
return app.fs.userConfigPath .. "/scripts"
```
Mudança mínima: somente a função `scriptsFolder` em `scanner.lua` (3 linhas).

### Lição
Campos de `app.fs` adicionados em versões novas da API devem sempre ser acessados via
`pcall` quando o suporte a versões antigas for desejado. Não confiar em `nil` como valor
de campo ausente — a API Lua do Aseprite levanta erro nesses casos.

---

## DEC-001 — Exigir full trust mas degradar graciosamente sem ele
**Data:** 2026-06-25 · **Status:** aceita

### Contexto
Leitura de arquivos JSON via io.open requer que o usuário conceda "full trust" ao script.
app.fs.listFiles funciona sem full trust. Se o usuário negar, o scanner pode travar ou
falhar silenciosamente.

### Decisão
Tentar io.open num arquivo de teste na inicialização. Se falhar, rodar em "modo degradado":
listar scripts por nome sem descrição; omitir comandos de extensão; exibir alerta explicando
o motivo e pedindo que o usuário reexecute e conceda acesso.

### Alternativas consideradas
- **Abortar se sem full trust** — frustra o usuário na primeira execução.
- **Ignorar o erro silenciosamente** — lista vazia sem feedback cria confusão.

### Consequências
O scanner tem dois caminhos (full e degradado). Adiciona uma condicional em scanner.lua,
mas evita erros silenciosos que destroem a confiança do usuário.

---

## DEC-002 — Dialog não-modal (wait=false)
**Data:** 2026-06-25 · **Status:** aceita

### Contexto
O AseHub deve permanecer aberto enquanto o usuário trabalha, para lançar ferramentas
repetidamente sem precisar reabri-lo. Dialog com wait=true bloqueia o Aseprite até
o fechamento.

### Decisão
Usar `dlg:show{ wait=false }`. A referência `dlg` fica em `Core` (retornado por core.lua)
para não ser coletada pelo GC enquanto a janela está aberta.

### Alternativas consideradas
- **Modal (wait=true)** — inviável: fecha após cada uso; derrota o propósito.

### Consequências
O usuário aciona o AseHub, lança uma ferramenta, e a janela continua aberta para o próximo
uso. Requer disciplina na gestão do ciclo de vida do Dialog.

---

## DEC-003 — Scanner em dois estágios: lista rápida + enriquecimento lazy
**Data:** 2026-06-25 · **Status:** aceita

### Contexto
Ler todos os asehub.json de todas as extensões na abertura pode ser lento com muitas
extensões instaladas. A abertura do Dialog precisa ser instantânea.

### Decisão
Estágio 1 (on open): listar nomes via app.fs (rápido, sem IO de conteúdo).
Estágio 2 (lazy, on select): ao selecionar um item, ler seu JSON para exibir a descrição
no painel lateral.

### Alternativas consideradas
- **Ler tudo na abertura** — mais simples, mas pode travar a UI por 1–2s com muitas extensões.
- **Cache em plugin.preferences** — válido para V3 quando o volume for alto.

### Consequências
A UI abre instantaneamente. A descrição aparece com ~50ms de delay ao selecionar.
Aceitável para V1.

---

## DEC-004 — V1 executa extensões somente via IDs declarados em asehub.json
**Data:** 2026-06-25 · **Status:** aceita

### Contexto
Não existe API pública na Lua do Aseprite para listar comandos registrados por outras
extensões ou invocar seus onclicks por reflection. Parsear o código Lua das extensões
seria frágil e impossível de manter.

### Decisão
V1 executa comandos de extensão somente via `app.command[id]()` com o ID declarado
explicitamente no sidecar `asehub.json` da extensão. Extensões sem sidecar aparecem como
"extensão instalada" sem ações disponíveis.

### Alternativas consideradas
- **Parsear main.lua das extensões** — frágil; quebra se a extensão mudar estrutura.
- **API de registro centralizado (futura)** — ideal, fora do nosso controle no Aseprite.

### Consequências
As extensões PixelForge (que controlamos) incluem asehub.json desde o início e funcionam
perfeitamente. Extensões de terceiros precisam de sidecar para aparecer com ações.
Publicamos a spec no README para encorajar adoção pela comunidade.

---

## DEC-005 — Nome do projeto: AseHub
**Data:** 2026-06-25 · **Status:** aceita

### Contexto
O projeto precisa de um nome claro, sem conflito com ferramentas existentes, e que
comunique o propósito imediatamente.

### Decisão
**AseHub** — "Ase" é prefixo reconhecido na comunidade Aseprite (AseGit, aseprite-scripts,
etc.), "Hub" comunica centralização. Pacote: `asehub`. Comando: `asehub_open`.
Sidecar: `asehub.json`.

### Alternativas consideradas
- **PixHub** — potencial conflito com a marca PixelForge; menos óbvio como ferramenta Aseprite.
- **ForgeHub** — muito amarrado ao PixelForge; o AseHub deve ser útil fora do ecossistema.
- **ScriptCenter** — genérico; não comunica cobertura de extensões além de scripts.

### Consequências
Nome curto, único, sem conflito conhecido na data de registro. A spec `asehub.json`
fica autoexplicativa.

---

## DEC-006 — Lista via canvas em vez de combobox (UI V2)
**Data:** 2026-07-01 · **Status:** aceita

### Contexto
O combobox V1 mostrava apenas 1 item por vez com dropdown para ver os demais — muito
limitado para um launcher que pode ter dezenas de ferramentas. O usuário não conseguia
ter visão geral do que estava disponível.

### Decisão
Substituir o combobox por um widget `canvas` customizado que renderiza 9 linhas visíveis
simultaneamente via `GraphicsContext`, com:
- Scrollbar proporcional à direita
- Linha selecionada destacada com cor do tema (`app.theme.color`)
- Ponto colorido por tipo (azul = script, laranja = extensão)
- Estrela inline de favorito
- Categoria alinhada à direita em cada linha
- Clique simples para selecionar; duplo-clique para executar; roda do mouse para rolar;
  setas e Enter após clicar (quando canvas recebe foco de teclado via `onkeydown`)

### Alternativas consideradas
- **Manter combobox** — inadequado: 1 item visível por vez, sem densidade de informação.
- **Múltiplos botões empilhados** — não escala (rebuildable list não existe nativamente).
- **Listbox via widget Dialog nativo** — não existe na API Aseprite até API 21.

### Consequências
UI significativamente mais densa e usável. Toda a lógica de renderização e interação
fica em `ui.lua` — nenhuma mudança em outros módulos. Risco: `onkeydown` no canvas
só dispara após o usuário clicar na área (modelo de foco do Aseprite); documentado como
armadilha em CONTEXT.md. `ondblclick` disponível na API canvas conforme documentação.

---

## DEC-007 — Adoção do ASU (Atualizador Automático de Scripts) para edições de código
**Data:** 2026-07-01 · **Status:** aceita

### Contexto
O projeto tem INSTRUCTION_GUIDE.md e PROMPT_IA.md no Projeto desde a sessão inicial.
O KCM (Kit de Contexto) recebeu atualização formalizando o uso de ASU como padrão de
entrega de edições em arquivos existentes, substituindo a entrega de arquivos completos
para cada mudança pontual.

### Decisão
A partir de 2026-07-01: edições a arquivos existentes → instrução ASU (bloco yaml,
`type: "text"` + `replace_context_block` para Lua); arquivos novos → download direto.
CEREBRO.md atualizado com a seção "Saída de código via ASU" e "Recomendação de
configuração".

### Alternativas consideradas
- **Continuar entregando arquivos inteiros para toda edição** — válido, mas gera overhead
  de download e substituição para diffs de 3 linhas.

### Consequências
Edições pontuais (como FIX-001) seriam entregues como patch yaml em vez de arquivo
completo — mais rápido de aplicar e mais fácil de auditar. Requer que o ASU esteja
instalado e que `INSTRUCTION_GUIDE.md` seja consultado antes de emitir qualquer yaml.
