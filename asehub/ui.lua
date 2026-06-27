-- AseHub — ui.lua
-- Constrói a Dialog não-modal: campo de busca, combobox de seleção e
-- painel de detalhe. V1 usa combobox por ser o widget de lista mais próximo
-- disponível na API do Aseprite (sem listbox nativo até API 21).
-- Referência: api-cheatsheet.md §5 (Dialog widgets) e §6 (Canvas).

local UI = {}

-- ── Utilitários de formatação ──────────────────────────────────────────────

--- Trunca uma string para no máximo n caracteres, adicionando "..." se cortou.
---@param  s   string
---@param  n   integer
---@return string
local function trunc(s, n)
  if not s or #s <= n then return s or "" end
  return s:sub(1, n - 3) .. "..."
end

--- Formata um entry para exibição no combobox.
--- Mantém largura fixa para alinhar a coluna de categoria.
---@param  e table  entry do scanner
---@return string
local function makeOpt(e)
  local lbl = trunc(e.label, 30)
  local cat = trunc(e.category, 20)
  return string.format("%-30s  [%s]", lbl, cat)
end

-- ── API pública ────────────────────────────────────────────────────────────

--- Constrói e retorna o Dialog do AseHub (não exibido ainda — core chama :show).
---@param entries   table[]  lista de entries do Scanner
---@param callbacks table    { onRun, onFavorite, isFavorite, onClose }
---@return Dialog
function UI.build(entries, callbacks)
  -- Estado da UI (capturado nos closures dos callbacks do Dialog).
  local filtered     = {}   -- entries visíveis após filtro de busca
  local optLabels    = {}   -- string de exibição de cada entry filtrado
  local dlg          = nil  -- referência forward; atribuída logo abaixo

  -- ── Filtro ──────────────────────────────────────────────────────────────

  --- Reconstrói filtered/optLabels com base no texto de busca.
  ---@param query string
  local function applyFilter(query)
    filtered  = {}
    optLabels = {}
    local q = (query or ""):lower():match("^%s*(.-)%s*$")  -- trim

    for _, e in ipairs(entries) do
      local hit = (q == "")
               or e.label:lower():find(q, 1, true)
               or e.category:lower():find(q, 1, true)
               or (e.description or ""):lower():find(q, 1, true)
      if hit then
        table.insert(filtered,  e)
        table.insert(optLabels, makeOpt(e))
      end
    end

    if #optLabels == 0 then
      -- Placeholder: não haverá entry correspondente (currentEntry retorna nil)
      table.insert(optLabels, "(nenhum resultado para \"" .. q .. "\")")
    end
  end

  --- Retorna o entry selecionado atualmente no combobox, ou nil.
  ---@return table|nil
  local function currentEntry()
    if not dlg then return nil end
    local sel = dlg.data.list
    for i, opt in ipairs(optLabels) do
      if opt == sel then return filtered[i] end  -- filtered[i] pode ser nil (placeholder)
    end
    return nil
  end

  -- ── Painel de detalhe ───────────────────────────────────────────────────

  --- Atualiza os labels de detalhe e o estado dos botões.
  ---@param entry table|nil
  local function updateDetail(entry)
    if not dlg then return end
    if entry then
      local typeStr = entry.type == "script"
                      and "Script avulso"
                      or  "Comando de extensão"
      dlg:modify{ id = "lbl_type", text = "Tipo:  " .. typeStr }
      dlg:modify{ id = "lbl_desc", text = trunc(entry.description or "(sem descrição)", 90) }
      dlg:modify{ id = "btn_run",  enabled = true }
      dlg:modify{ id = "btn_fav",  enabled = true }
      dlg:modify{
        id   = "btn_fav",
        text = callbacks.isFavorite(entry) and "[*] Desfavoritar" or "[ ] Favoritar"
      }
    else
      dlg:modify{ id = "lbl_type", text = "" }
      dlg:modify{
        id   = "lbl_desc",
        text = #entries == 0
               and "Nenhum script encontrado. Coloque arquivos .lua na pasta de scripts."
               or  "Selecione uma ferramenta acima."
      }
      dlg:modify{ id = "btn_run",  enabled = false }
      dlg:modify{ id = "btn_fav",  enabled = false }
      dlg:modify{ id = "btn_fav",  text = "[ ] Favoritar" }
    end
  end

  -- ── Construção do Dialog ─────────────────────────────────────────────────

  -- Inicializa o filtro com todos os entries.
  applyFilter("")

  dlg = Dialog{
    title   = "AseHub  —  Central de Ferramentas",
    onclose = callbacks.onClose   -- limpa Core.dlg quando o usuário fecha a janela
  }

  -- Campo de busca ─────────────────────────────────────────────────────────
  dlg:entry{
    id       = "search",
    label    = "Buscar:",
    text     = "",
    onchange = function()
      applyFilter(dlg.data.search)
      -- Atualiza as opções do combobox; reseta seleção para o primeiro item.
      -- Nota: se `option` não for suportado em modify, o combobox reseta
      -- automaticamente para o primeiro item quando `options` muda.
      dlg:modify{
        id      = "list",
        options = optLabels,
        option  = optLabels[1] or ""
      }
      updateDetail(currentEntry())
    end
  }

  -- Lista (combobox) ────────────────────────────────────────────────────────
  dlg:combobox{
    id       = "list",
    label    = "Ferramentas:",
    option   = optLabels[1] or "",
    options  = optLabels,
    onchange = function()
      updateDetail(currentEntry())
    end
  }

  dlg:separator{}

  -- Painel de detalhe ───────────────────────────────────────────────────────
  dlg:label{ id = "lbl_type", label = "", text = "" }
  dlg:label{
    id    = "lbl_desc",
    label = "",
    text  = #entries == 0
            and "Nenhum script encontrado. Coloque arquivos .lua na pasta de scripts."
            or  "Selecione uma ferramenta acima."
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
