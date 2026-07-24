# CHANGELOG — AseHub

## [Não lançado]
### Planejado
- README.md da extensão (instalação, atalho de teclado, formato asehub.json)
- Smoke test V2 e correções pós-teste
- Atualização de CONTEXT.md com armadilhas do canvas

---

## [0.1.0-dev] — 2026-07-01
### Modificado
- `asehub/ui.lua` — V2: substituído combobox por canvas customizado com 9 linhas
  visíveis, scrollbar proporcional, ponto de tipo colorido, estrela de favorito inline,
  clique simples/duplo-clique, roda do mouse e navegação por setas + Enter (DEC-006)
- `meta/CEREBRO.md` — adicionadas seções "Saída de código via ASU" e "Recomendação
  de configuração" (atualização KCM)

### Adicionado
- DEC-006: decisão de usar canvas em vez de combobox para a lista principal
- DEC-007: adoção formal do ASU para edições de arquivos existentes

---

## [0.1.0-dev] — 2026-06-27
### Corrigido
- `asehub/scanner.lua` — FIX-001: `app.fs.userScriptsPath` acessado via `pcall` para
  compatibilidade com Aseprite 1.3.17.2, onde o campo não existe e levanta erro ao ser
  lido diretamente; fallback para `userConfigPath/scripts` agora funciona corretamente

---

## [0.1.0-dev] — 2026-06-25
### Adicionado
- `asehub/package.json` — manifesto da extensão (nome, versão, entry point)
- `asehub/main.lua` — init/exit + newCommand "asehub_open" com lazy load do core
- `asehub/core.lua` — orquestrador; mantém referência do Dialog viva contra GC
- `asehub/scanner.lua` — descobre scripts .lua avulsos; detecta full trust;
  lê asehub.json de extensões (V1) com parser JSON mínimo para campos planos
- `asehub/ui.lua` — Dialog não-modal V1 com entry de busca, combobox de seleção,
  painel de detalhe e botões Executar / Favoritar / Fechar
- `asehub/config.lua` — persistência de favoritos via plugin.preferences

---

## [0.0.1] — 2026-06-25
### Adicionado
- Sessão inaugural: pesquisa de mercado, conceito do AseHub, arquitetura V1
- Documentação de contexto completa (CONTEXT, STATUS, DECISIONS, IDEAS, ROADMAP,
  GLOSSARY, HISTORICO, logs/2026-06-25.md)
- Decisões DEC-001 a DEC-005 registradas
