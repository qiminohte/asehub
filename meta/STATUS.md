# STATUS.md — AseHub

## Versão Atual
**0.1.0-dev** — 2026-06-25 — F1 em código; aguardando smoke test no Aseprite real

## ✅ Funcionando
- Documentação de contexto completa (todos os 10 arquivos)
- Pesquisa de mercado concluída; gap confirmado; DEC-001 a DEC-005 registradas
- Código F1 escrito (6 arquivos): package.json, main.lua, core.lua, scanner.lua,
  ui.lua, config.lua

## 🔧 Em Progresso
- Smoke test no Aseprite real: instalar a extensão, listar scripts reais,
  executar 1 com clique, verificar favorito persiste entre sessões

## ❌ Quebrado / Com Problema
- Nenhum (não testado ainda)

## 📋 Backlog (curto prazo)
- [ ] Smoke test completo (ver checklist abaixo)
- [ ] README.md da extensão (instalação, atalho de teclado, formato asehub.json)
- [ ] Validar comportamento sem full trust (modo degradado): negar permissão na
      primeira execução e confirmar que scripts ainda são listados

## Checklist de smoke test (F1)
- [ ] Extensão aparece em Edit > Preferences > Extensions após instalar
- [ ] Comando "AseHub — Central de Ferramentas" aparece em File > Scripts
- [ ] Dialog abre ao clicar no comando
- [ ] Scripts .lua da pasta de scripts aparecem na lista
- [ ] Campo de busca filtra a lista em tempo real
- [ ] "Executar" roda o script selecionado sem erro
- [ ] "Favoritar" marca/desmarca o item
- [ ] Favorito persiste ao fechar e reabrir o Aseprite
- [ ] Dialog permanece aberta após executar um script (não-modal confirmado)
- [ ] Fechar a janela e reabrir funciona sem duplicar

## 📁 Arquivos Críticos
- `asehub/core.lua` — mantém `dlg` viva contra GC; não mover a variável para local de função

## 💬 Última Sessão
**2026-06-25** — Documentação completa entregue + código F1 (6 arquivos da extensão)
escrito e entregue. Próximo passo: instalar no Aseprite (zip os 6 arquivos da pasta
`asehub/` como `asehub.aseprite-extension`) e executar o checklist de smoke test.
