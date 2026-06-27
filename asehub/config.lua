-- AseHub — config.lua
-- Persistência de favoritos via plugin.preferences.
-- plugin.preferences é uma tabela Lua serializada automaticamente pelo
-- Aseprite entre sessões — não requer full trust nem acesso ao filesystem.
-- Referência: api-cheatsheet.md §1 ("plugin.preferences é uma tabela persistida").

local Config  = {}
local _favs   = {}  -- cache em memória: { [key] = true }

-- ── API pública ────────────────────────────────────────────────────────────

--- Carrega favoritos de plugin.preferences para o cache em memória.
--- Deve ser chamado uma vez no Core.open, antes de construir a UI.
---@param plugin table  instância do plugin Aseprite
function Config.load(plugin)
  _favs = {}
  -- Favoritos são armazenados como array de strings em plugin.preferences.favorites.
  local saved = plugin.preferences.favorites
  if type(saved) == "table" then
    for _, k in ipairs(saved) do
      if type(k) == "string" then
        _favs[k] = true
      end
    end
  end
end

--- Retorna true se a chave está nos favoritos.
---@param  key string  chave única do entry (ex: "script:Variador.lua")
---@return boolean
function Config.isFavorite(key)
  return _favs[key] == true
end

--- Define ou remove um favorito e persiste imediatamente em plugin.preferences.
---@param key    string   chave única do entry
---@param state  boolean  true = favoritar, false = desfavoritar
---@param plugin table    instância do plugin (necessária para salvar)
function Config.setFavorite(key, state, plugin)
  if state then
    _favs[key] = true
  else
    _favs[key] = nil
  end

  -- Serializa o mapa como array ordenado de chaves.
  -- Ordenar garante que plugin.preferences não muda entre sessões
  -- apenas por diferença de ordem, facilitando eventual controle de versão.
  local list = {}
  for k in pairs(_favs) do
    table.insert(list, k)
  end
  table.sort(list)

  plugin.preferences.favorites = list
end

return Config
