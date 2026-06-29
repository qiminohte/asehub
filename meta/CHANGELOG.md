# CHANGELOG — AseHub

## [Não lançado]
### Planejado
- README.md da extensão (instalação, atalho de teclado, formato asehub.json)
- Smoke test completo e correções pós-teste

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
- `asehub/ui.lua` — Dialog não-modal com entry de busca, combobox de seleção,
  painel de detalhe (tipo + descrição) e botões Executar / Favoritar / Fechar
- `asehub/config.lua` — persistência de favoritos via plugin.preferences
  (serialização como array ordenado de chaves)

---

## [0.0.1] — 2026-06-25
### Adicionado
- Sessão inaugural: pesquisa de mercado, conceito do AseHub, arquitetura V1
- Documentação de contexto completa (CONTEXT, STATUS, DECISIONS, IDEAS, ROADMAP,
  GLOSSARY, HISTORICO, logs/2026-06-25.md)
- Decisões DEC-001 a DEC-005 registradas
