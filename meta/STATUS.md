# STATUS.md — AseHub

## Versão Atual
**0.1.0-dev** — 2026-06-27 — FIX-001 aplicado; smoke test reiniciado

## ✅ Funcionando
- Documentação de contexto completa (todos os 10 arquivos)
- Pesquisa de mercado concluída; gap confirmado; DEC-001 a DEC-005 registradas
- Código F1 escrito (6 arquivos): package.json, main.lua, core.lua, scanner.lua,
  ui.lua, config.lua
- Extensão instalada com sucesso em `%APPDATA%\Roaming\Aseprite\extensions\asehub`
- FIX-001 aplicado: `app.fs.userScriptsPath` agora acessado via pcall em `scriptsFolder`

## 🔧 Em Progresso
- Smoke test no Aseprite real: reiniciar com scanner.lua corrigido e executar checklist

## ❌ Quebrado / Com Problema
- Nenhum (FIX-001 corrige o único erro encontrado no smoke test)

## 📋 Backlog (curto prazo)
- [ ] Smoke test completo (ver checklist abaixo)
- [ ] README.md da extensão (instalação, atalho de teclado, formato asehub.json)
- [ ] Validar comportamento sem full trust (modo degradado): negar permissão na
      primeira execução e confirmar que scripts ainda são listados

## Checklist de smoke test (F1)
- [x] Extensão aparece em Edit > Preferences > Extensions após instalar
- [x] Comando "AseHub — Central de Ferramentas" aparece em File > Scripts
- [ ] Dialog abre ao clicar no comando  ← reiniciar após FIX-001
- [ ] Scripts .lua da pasta de scripts aparecem na lista
- [ ] Campo de busca filtra a lista em tempo real
- [ ] "Executar" roda o script selecionado sem erro
- [ ] "Favoritar" marca/desmarca o item
- [ ] Favorito persiste ao fechar e reabrir o Aseprite
- [ ] Dialog permanece aberta após executar um script (não-modal confirmado)
- [ ] Fechar a janela e reabrir funciona sem duplicar

## 📁 Arquivos Críticos
- `asehub/core.lua` — mantém `dlg` viva contra GC; não mover a variável para local de função
- `asehub/scanner.lua` — campos de `app.fs` adicionados em versões novas devem ser
  acessados via `pcall`; ver FIX-001 em DECISIONS.md

## 💬 Última Sessão
**2026-06-27** — Smoke test revelou FIX-001: `app.fs.userScriptsPath` não existe no
Aseprite 1.3.17.2 e levanta erro ao ser acessado diretamente. Corrigido com pcall em
`scriptsFolder`. Próximo passo: substituir `scanner.lua` e retomar o checklist.
