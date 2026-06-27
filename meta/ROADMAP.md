# ROADMAP.md — AseHub

## 🟢 F0 — Pesquisa e Documentação *(concluída)*
**Objetivo:** Validar o gap de mercado, definir a arquitetura e gerar documentação completa.
**Critério de conclusão:** Todos os 10 arquivos de contexto gerados; DEC-001 a DEC-005 registradas.
- Pesquisa: Script Launcher (StepOne, jul/2025) identificado como único concorrente parcial —
  cobre somente scripts avulsos, sem categorias, busca ou extensões
- Arquitetura V1 definida: scanner em dois estágios, Dialog não-modal, sidecar asehub.json

---

## 🟡 F1 — Proof of Concept: Scripts Launcher *(próxima)*
**Objetivo:** Extensão funcional que lista e executa todos os scripts .lua instalados.
**Critério de conclusão:** Listar scripts reais, executar qualquer um via clique, persistir
favoritos entre sessões do Aseprite.
- [ ] package.json + main.lua skeleton com init/exit e newCommand "asehub_open"
- [ ] scanner.lua: listar scripts via app.fs.listFiles; tratar modo degradado (sem full trust)
- [ ] ui.lua: Dialog não-modal com listbox simples, campo de busca, botão Executar
- [ ] config.lua: salvar/carregar favoritos via plugin.preferences
- [ ] Smoke test com 5+ scripts reais instalados no Aseprite do usuário
- [ ] README com instalação e instruções para configurar atalho de teclado

---

## 🔵 F2 — Extensões via Sidecar asehub.json *(futura)*
**Objetivo:** Extensões com sidecar aparecem no AseHub com comandos, categorias e
descrições; extensões PixelForge integradas.
**Critério de conclusão:** Variador Universal, Montador Modular e AnimDiff aparecem no
AseHub e são executáveis por lá.
- [ ] Spec pública do asehub.json publicada no README
- [ ] scanner.lua: scan de extensões instaladas; leitura lazy de asehub.json via io.open
- [ ] ui.lua: painel lateral com descrição, categoria e atalho sugerido
- [ ] Integrar asehub.json no Variador Universal, Montador Modular e AnimDiff
- [ ] Categorias pré-definidas (Geração Procedural · Variação de Cor · Composição ·
  Análise · Export · Utilidades) + categorias personalizadas do usuário

---

## 🔵 F3 — UI Polida e Features Avançadas *(futura)*
**Objetivo:** Experiência refinada; toda ferramenta acessível em menos de 3 segundos.
**Critério de conclusão:** Histórico funciona; modo mini-hub abre em < 0,5s; exportação
de config funciona.
- [ ] Aba "Recentes": histórico dos últimos 20 comandos com timestamp
- [ ] Modo mini-hub: Dialog compacta como segundo comando "asehub_quick"
- [ ] Exportação e importação de configuração (categorias + favoritos) em JSON
- [ ] Lembrete de atalho de teclado na primeira execução

---

## 🔵 F4 — Integração Completa com Ecossistema PixelForge *(futura)*
**Objetivo:** AseHub como ponto de entrada único para todas as ferramentas Lua e Python
do PixelForge.
**Critério de conclusão:** Um único atalho dá acesso a todas as ferramentas PixelForge
instaladas — Lua e Python.
- [ ] Launcher de ferramentas Python (PixelForge Core, PixBatch) via os.execute com
  caminho configurável em asehub-config.json
- [ ] Detecção heurística de IDs em extensões sem sidecar (experimental)
- [ ] Painel de status das ferramentas (versão, última execução)

---

## 🚫 Descartado desta visão
- **Gerenciador de instalação de extensões** — Edit > Preferences > Extensions já cobre;
  duplicar é manutenção desnecessária.
- **Editor de scripts integrado** — o Aseprite não expõe API de edição de texto.
