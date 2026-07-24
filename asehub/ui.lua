-- AseHub — ui.lua (V2)
-- Lista via canvas: exibe N itens visíveis com scroll, clique para selecionar,
-- duplo-clique para executar e navegação por setas após clicar na lista.
-- Substitui o combobox V1 (que mostrava apenas 1 item por vez).
-- Ref.: aseprite.org/api/graphicscontext · DEC-006.

local UI = {}

-- ── Constantes de layout ───────────────────────────────────────────────────
local ROWS     = 9               -- linhas visíveis simultaneamente
local ROW_H    = 24              -- altura de cada linha (px lógicos; autoscaling=true)
local SCROLL_W = 14              -- largura da barra de scroll à direita
local CANVAS_W = 460             -- largura total do canvas
local CANVAS_H = ROWS * ROW_H   -- = 216

-- ── Paleta de cores ────────────────────────────────────────────────────────
-- Tenta usar as cores do tema atual; cai back para hardcoded (tema escuro padrão).
local function tc(name, r, g, b)
  local ok, c = pcall(function() return app.theme.color[name] end)
  return (ok and c) or Color{r=r, g=g, b=b}
end

local C = {
  bg       = tc("face",           43,  43,  43),   -- fundo da lista
  text     = tc("text",          200, 200, 200),   -- texto normal
  selBg    = tc("selected",       40,  90, 175),   -- fundo da linha selecionada
  selText  = tc("selected_text", 255, 255, 255),   -- texto selecionado
  altRow   = Color{r=48,  g=48,  b=48 },           -- linhas alternadas
  scrollBg = Color{r=55,  g=55,  b=55 },           -- trilho do scroll
  scrollFg = Color{r=110, g=110, b=110},           -- thumb do scroll
  dotScript= Color{r= 80, g=140, b=255},           -- ponto azul: script .lua
  dotCmd   = Color{r=255, g=140, b= 60},           -- ponto laranja: comando de extensão
  star     = Color{r=255, g=200, b=  0},           -- indicador de favorito
  border   = Color{r= 80, g= 80, b= 80},           -- borda sutil ao redor da lista
}

-- ── Utilitários ────────────────────────────────────────────────────────────

--- Trunca a string para no máximo n caracteres.
---@param  s string
---@param  n integer
---@return string
local function trunc(s, n)
  if not s or #s <= n then return s or "" end
  return s:sub(1, n - 3) .. "..."
end

-- ── API pública ────────────────────────────────────────────────────────────

--- Constrói e retorna o Dialog do AseHub (não exibido ainda — core chama :show).
---@param entries   table[]  lista de entries do Scanner
---@param callbacks table    { onRun, onFavorite, isFavorite, onClose }
---@return Dialog
function UI.build(entries, callbacks)

  -- ── Estado da UI ──────────────────────────────────────────────────────
  local filtered  = {}   -- entries visíveis após filtro de busca
  local scrollOff = 0    -- índice 0-based do primeiro item visível
  local selIdx    = 0    -- índice 1-based do item selecionado (0 = nenhum)
  local dlg       = nil  -- forward-reference; atribuído logo abaixo

  -- ── Filtro ────────────────────────────────────────────────────────────

  --- Reconstrói a lista filtrada e auto-seleciona o primeiro resultado.
  ---@param query string
  local function rebuildFilter(query)
    filtered  = {}
    scrollOff = 0
    local q = (query or ""):lower():match("^%s*(.-)%s*$")

    for _, e in ipairs(entries) do
      if q == "" or e.label:lower():find(q, 1, true)
                 or e.category:lower():find(q, 1, true)
                 or (e.description or ""):lower():find(q, 1, true) then
        table.insert(filtered, e)
      end
    end

    -- Auto-seleciona o primeiro item para que o painel de detalhe
    -- já mostre informação ao digitar, sem precisar clicar.
    selIdx = #filtered > 0 and 1 or 0
  end

  --- Retorna o entry selecionado, ou nil se nenhum selecionado.
  ---@return table|nil
  local function currentEntry()
    return (selIdx >= 1 and selIdx <= #filtered) and filtered[selIdx] or nil
  end

  --- Ajusta scrollOff para garantir que selIdx esteja visível na janela.
  local function ensureVisible()
    selIdx = math.max(1, math.min(selIdx, #filtered))
    if selIdx < scrollOff + 1 then
      scrollOff = selIdx - 1
    elseif selIdx > scrollOff + ROWS then
      scrollOff = selIdx - ROWS
    end
    local maxOff = math.max(0, #filtered - ROWS)
    scrollOff = math.max(0, math.min(scrollOff, maxOff))
  end

  -- ── Painel de detalhe ─────────────────────────────────────────────────

  --- Atualiza os labels e botões abaixo da lista.
  ---@param entry table|nil
  local function updateDetail(entry)
    if not dlg then return end
    if entry then
      local typeStr = entry.type == "script" and "Script avulso" or "Comando de extensão"
      dlg:modify{ id = "lbl_type", text = "Tipo:  " .. typeStr }
      dlg:modify{ id = "lbl_desc", text = trunc(entry.description or "(sem descrição)", 90) }
      dlg:modify{ id = "btn_run",  enabled = true }
      dlg:modify{ id = "btn_fav",  enabled = true }
      dlg:modify{ id = "btn_fav",
        text = callbacks.isFavorite(entry) and "[*] Desfavoritar" or "[ ] Favoritar" }
    else
      dlg:modify{ id = "lbl_type", text = "" }
      local n = #filtered
      dlg:modify{ id = "lbl_desc",
        text = n > 0
               and "Selecione uma ferramenta acima.  (" .. n .. " disponíveis)"
               or  "Nenhum resultado para essa busca." }
      dlg:modify{ id = "btn_run",  enabled = false }
      dlg:modify{ id = "btn_fav",  enabled = false }
      dlg:modify{ id = "btn_fav",  text = "[ ] Favoritar" }
    end
  end

  -- ── Pintura do canvas ─────────────────────────────────────────────────

  --- Renderiza a lista completa no GraphicsContext recebido pelo onpaint.
  ---@param gc table  GraphicsContext do Aseprite
  local function paint(gc)
    local W = gc.width - SCROLL_W   -- largura da área de itens
    local H = gc.height

    -- Fundo da área de itens
    gc.color = C.bg
    gc:fillRect(Rectangle(0, 0, W, H))

    for row = 0, ROWS - 1 do
      local idx = row + scrollOff + 1
      if idx > #filtered then break end

      local e   = filtered[idx]
      local y   = row * ROW_H
      local sel = (idx == selIdx)

      -- Fundo da linha (selecionada ou alternada)
      if sel then
        gc.color = C.selBg
        gc:fillRect(Rectangle(0, y, W, ROW_H))
      elseif row % 2 == 1 then
        gc.color = C.altRow
        gc:fillRect(Rectangle(0, y, W, ROW_H))
      end

      -- Indicador de tipo: ponto colorido (azul=script, laranja=extensão)
      gc.color = (e.type == "script") and C.dotScript or C.dotCmd
      gc:fillRect(Rectangle(5, y + 8, 7, 8))

      -- Indicador de favorito (* em ASCII garante compatibilidade com fontes bitmap)
      if callbacks.isFavorite(e) then
        gc.color = C.star
        gc:fillText("*", 16, y + 5)
      end

      -- Label do item
      gc.color = sel and C.selText or C.text
      gc:fillText(trunc(e.label, 34), 28, y + 5)

      -- Categoria alinhada à direita
      local cat  = "[" .. trunc(e.category, 16) .. "]"
      local catW = gc:measureText(cat).width
      gc:fillText(cat, W - catW - 4, y + 5)
    end

    -- Estado vazio: nenhum resultado para o filtro atual
    if #filtered == 0 then
      gc.color = C.text
      local msg  = "Nenhum resultado."
      local msgW = gc:measureText(msg).width
      gc:fillText(msg, math.floor((W - msgW) / 2), math.floor(H / 2) - 6)
    end

    -- ── Scrollbar ───────────────────────────────────────────────────────
    -- Trilho (sempre visível)
    gc.color = C.scrollBg
    gc:fillRect(Rectangle(W, 0, SCROLL_W, H))

    -- Thumb (só quando a lista tem mais itens do que cabem na janela)
    if #filtered > ROWS then
      local thumbH = math.max(16, math.floor(H * ROWS / #filtered))
      local maxOff = #filtered - ROWS
      local thumbY = maxOff > 0
                     and math.floor((H - thumbH) * scrollOff / maxOff)
                     or  0
      gc.color = C.scrollFg
      gc:fillRect(Rectangle(W + 2, thumbY + 1, SCROLL_W - 4, thumbH - 2))
    end

    -- Borda ao redor da área de itens
    gc.color = C.border
    gc:strokeRect(Rectangle(0, 0, W, H))
  end

  -- ── Inicialização ─────────────────────────────────────────────────────
  rebuildFilter("")

  -- ── Construção do Dialog ──────────────────────────────────────────────
  dlg = Dialog{
    title   = "AseHub  —  Central de Ferramentas",
    onclose = callbacks.onClose
  }

  -- Campo de busca ─────────────────────────────────────────────────────────
  dlg:entry{
    id       = "search",
    label    = "Buscar:",
    text     = "",
    onchange = function()
      rebuildFilter(dlg.data.search)
      updateDetail(currentEntry())
      dlg:repaint()
    end
  }

  -- Lista (canvas) ──────────────────────────────────────────────────────────
  -- onkeydown definido → canvas recebe foco de teclado ao ser clicado (API Aseprite).
  dlg:canvas{
    id     = "list_canvas",
    width  = CANVAS_W,
    height = CANVAS_H,

    onpaint = function(ev)
      paint(ev.context)
    end,

    -- Clique simples: seleciona o item clicado
    onmousedown = function(ev)
      if ev.button ~= MouseButton.LEFT then return end
      local row = math.floor(ev.y / ROW_H)
      local idx = row + scrollOff + 1
      if idx >= 1 and idx <= #filtered then
        selIdx = idx
        updateDetail(currentEntry())
        dlg:repaint()
      end
    end,

    -- Duplo-clique: executa o item diretamente sem precisar clicar "Executar"
    ondblclick = function(ev)
      local entry = currentEntry()
      if entry then callbacks.onRun(entry) end
    end,

    -- Roda do mouse: rola a lista
    onwheel = function(ev)
      if ev.deltaY == 0 then return end
      local maxOff = math.max(0, #filtered - ROWS)
      scrollOff = math.max(0, math.min(scrollOff + (ev.deltaY > 0 and 1 or -1), maxOff))
      dlg:repaint()
    end,

    -- Setas: navega itens; Enter: executa (ativo após clicar no canvas)
    onkeydown = function(ev)
      if ev.key == "Up" then
        selIdx = selIdx - 1
        ensureVisible()
        updateDetail(currentEntry())
        dlg:repaint()
      elseif ev.key == "Down" then
        selIdx = selIdx + 1
        ensureVisible()
        updateDetail(currentEntry())
        dlg:repaint()
      elseif ev.key == "Return" then
        local entry = currentEntry()
        if entry then callbacks.onRun(entry) end
      end
    end
  }

  dlg:separator{}

  -- Painel de detalhe ───────────────────────────────────────────────────────
  dlg:label{ id = "lbl_type", label = "", text = "" }
  dlg:label{
    id    = "lbl_desc",
    label = "",
    text  = #entries > 0
            and "Clique na lista para selecionar.  (" .. #entries .. " itens)"
            or  "Nenhum script encontrado. Coloque arquivos .lua na pasta de scripts."
  }

  dlg:separator{}

  -- Botões de ação ──────────────────────────────────────────────────────────
  dlg:button{
    id      = "btn_run",
    text    = "Executar",
    enabled = false,
    onclick = function()
      local entry = currentEntry()
      if entry then callbacks.onRun(entry) end
    end
  }

  dlg:button{
    id      = "btn_fav",
    text    = "[ ] Favoritar",
    enabled = false,
    onclick = function()
      local entry = currentEntry()
      if not entry then return end
      local nowFav = not callbacks.isFavorite(entry)
      callbacks.onFavorite(entry, nowFav)
      dlg:modify{
        id   = "btn_fav",
        text = nowFav and "[*] Desfavoritar" or "[ ] Favoritar"
      }
      -- Repinta a lista para atualizar a estrela inline
      dlg:repaint()
    end
  }

  dlg:button{
    id      = "btn_close",
    text    = "Fechar",
    onclick = function() dlg:close() end
  }

  return dlg
end

return UI
