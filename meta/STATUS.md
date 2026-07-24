# STATUS.md — AseHub

## Versão Atual
**0.1.0-dev** — 2026-07-01 — UI V2 (canvas) escrita; aguardando smoke test V2

## ✅ Funcionando
- Documentação de contexto completa (todos os 10 arquivos)
- Pesquisa de mercado concluída; gap confirmado; DEC-001 a DEC-007 registradas
- Código F1 base (6 arquivos): package.json, main.lua, core.lua, scanner.lua,
  ui.lua V1, config.lua
- Extensão instalada em `%APPDATA%\Roaming\Aseprite\extensions\asehub`
- FIX-001 aplicado: `app.fs.userScriptsPath` via pcall em `scriptsFolder`
- Smoke test V1 parcialmente confirmado pela screenshot:
  - [x] Dialog abre ao clicar no comando
  - [x] Scripts .lua aparecem na lista (Create test parts, Sword builder poc)
- CEREBRO.md atualizado com KCM: seções ASU e Recomendação de configuração
- ASU adotado para edições futuras (DEC-007)

## 🔧 Em Progresso
- ui.lua V2 (canvas) escrita — aguardando instalação e smoke test

## ❌ Quebrado / Com Problema
- Nenhum

## 📋 Backlog (curto prazo)
- [ ] Instalar ui.lua V2: substituir em `%APPDATA%\Roaming\Aseprite\extensions\asehub\`
- [ ] Smoke test V2 completo (checklist abaixo)
- [ ] Se `onkeydown` não disparar no canvas: investigar modelo de foco do Aseprite
- [ ] Se `ondblclick` não existir na versão instalada: implementar double-click via
      timer em `onmousedown` como fallback
- [ ] README.md da extensão (instalação, atalho, formato asehub.json)
- [ ] Validar modo degradado (sem full trust)
- [ ] Atualizar CONTEXT.md com armadilha canvas/foco de teclado

## Checklist de smoke test V2 (canvas)
- [ ] Dialog abre sem erro (nenhum traceback na console)
- [ ] Lista exibe 9 linhas visíveis com scripts reais
- [ ] Ponto azul aparece à esquerda de cada script
- [ ] Clique simples seleciona o item e atualiza painel de detalhe
- [ ] Duplo-clique executa o script diretamente
- [ ] Roda do mouse rola a lista
- [ ] Seta ↑/↓ navega após clicar no canvas (foco de teclado)
- [ ] Enter executa o item selecionado pelo teclado
- [ ] Busca filtra em tempo real e auto-seleciona primeiro resultado
- [ ] Estrela aparece na linha do item favoritado
- [ ] Favorito persiste ao fechar e reabrir o Aseprite
- [ ] Dialog permanece aberta após executar um script

## 📁 Arquivos Críticos
- `asehub/core.lua` — mantém `dlg` viva contra GC; não mover a variável para local de função
- `asehub/scanner.lua` — campos de `app.fs` novos sempre via `pcall`; ver FIX-001
- `asehub/ui.lua` — V2: renderização via canvas; `ensureVisible()` depende de `#filtered > 0`

## 💬 Última Sessão
**2026-07-01** — Screenshot confirmou V1 funcional (dialog abre, scripts listados). Pedido
de melhoria de UI → ui.lua V2 implementada via canvas: 9 linhas visíveis, scrollbar, clique,
duplo-clique, setas, roda do mouse, estrela de favorito inline. CEREBRO.md atualizado com
KCM (ASU + config). Próximo passo: substituir ui.lua e rodar smoke test V2.
