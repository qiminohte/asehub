# IDEAS.md — AseHub

## 💡 Ideias Ativas — Usuário

### 2026-06 — AseHub como hub central do ecossistema PixelForge
Todas as ferramentas Lua do PixelForge (Variador Universal, Montador Modular, AnimDiff e
futuros scripts) incluem asehub.json desde o início. O AseHub vira o ponto de entrada
único para o ecossistema inteiro — o artista não precisa saber onde cada comando ficou
no menu.

### 2026-06 — Categorias padrão alinhadas ao PixelForge
O AseHub nasce com categorias pré-definidas que refletem as áreas do ecossistema:
"Geração Procedural", "Variação de Cor", "Composição Modular", "Análise", "Export em Lote",
"Utilidades". O usuário pode criar e renomear categorias extras.

---

## 🤖 Ideias Ativas — Assistente

### 2026-06-25 — Atalho configurável com lembrete na primeira execução
Na primeira execução do AseHub, exibir um alerta sugerindo ao usuário que acesse
Edit > Keyboard Shortcuts e associe um atalho ao comando "asehub_open" (sugestão:
Ctrl+Shift+H). Salvar em plugin.preferences que o lembrete já foi exibido.

### 2026-06-25 — Modo "mini-hub" (Dialog compacta)
Uma Dialog minúscula (só searchbox + lista de 5 itens) para usuários que já sabem o que
querem: abre, digita 2 letras, Enter. Mais rápido do que a Dialog completa. Implementado
como segundo comando "asehub_quick".

### 2026-06-25 — Histórico de execuções
Registrar os últimos 20 comandos executados (com timestamp) em plugin.preferences.
Uma aba "Recentes" no AseHub mostra o histórico e permite re-executar qualquer item
com um clique.

### 2026-06-25 — Detecção heurística de IDs em extensões sem sidecar
Para extensões sem asehub.json, parsear o main.lua buscando o padrão
`newCommand{ id="..."` com regex simples de Lua. Listar os IDs encontrados como
"comandos detectados (não verificados)" — com aviso visual. Exploratório, para V3.

### 2026-06-25 — Launcher de ferramentas Python externas (PixelForge Core, PixBatch)
Para ferramentas Python do ecossistema, o AseHub pode lançar um processo externo via
os.execute() (requer full trust e caminho configurável). Um botão "Abrir no Terminal"
abre o CLI do PixelForge Core. O caminho do Python e do projeto é configurado em
asehub-config.json.

### 2026-06-25 — Publicar spec asehub.json como protocolo aberto
Documentar o formato asehub.json no README e submeter para a Aseprite Community.
Se outras extensões da comunidade adotarem, o AseHub vira a central de toda a
comunidade, não só do PixelForge.

### 2026-06-25 — Export/import de configuração
Exportar categorias + favoritos do usuário como JSON para compartilhar entre máquinas
ou com outros artistas do time.

### 2026-06-25 — Preview thumbnail de geradores
Para scripts que geram imagens (Variador Universal, etc.), o script salva um thumbnail
(PNG 32×32 base64) em plugin.preferences após a última execução. O AseHub exibe esse
thumbnail ao selecionar o item.

---

## ✅ Concluídas
- Pesquisa de mercado: gap confirmado; Script Launcher (StepOne) mapeado como
  concorrente parcial — 2026-06-25

---

## 🚫 Descartadas
- **Reflection via debug.getinfo para listar comandos de outras extensões** — o ambiente
  Lua do Aseprite não expõe isso publicamente; frágil e propenso a quebrar com atualizações.
- **Substituir File > Scripts nativo** — fora de escopo; o AseHub é complementar.
- **Gerenciar instalação/update de extensões** — Edit > Preferences > Extensions já cobre;
  duplicar seria manutenção sem valor agregado.
