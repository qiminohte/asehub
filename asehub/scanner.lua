-- AseHub — scanner.lua
-- Descobre scripts avulsos (.lua) e extensões com sidecar asehub.json.
-- V1: duas fontes — pasta de scripts (sem full trust) e extensões (com full trust).
-- Armadilha lembrada: app.fs.listFiles não requer full trust; io.open sim (DEC-001).

local Scanner = {}

-- ── Utilitários internos ───────────────────────────────────────────────────

--- Testa se full trust foi concedido tentando abrir um arquivo inexistente.
--- Resultado: se o erro for de permissão → false; se for "não encontrado" → true.
---@return boolean
local function hasFullTrust()
  local probe  = app.fs.userConfigPath .. "/__asehub_probe__"
  local _, msg = io.open(probe, "r")
  if msg then
    local m = msg:lower()
    -- Erro de permissão indica trust negado; "no such file" indica trust ok.
    if m:find("permission") or m:find("acesso negado") or m:find("access") then
      return false
    end
    return true  -- "no such file or directory" = trust ok, arquivo só ausente
  end
  return false  -- nil sem mensagem = situação inesperada; assume negado
end

--- Lê o conteúdo de um arquivo de texto ou retorna nil se não conseguir.
---@param  path string
---@return string|nil
local function readFile(path)
  local f = io.open(path, "r")
  if not f then return nil end
  local content = f:read("*a")
  f:close()
  return content
end

--- Extrai o valor de um campo string de um fragmento JSON simples (não aninhado).
--- Não é um parser JSON completo; serve para os campos planos do asehub.json.
---@param  json  string  conteúdo JSON bruto
---@param  field string  nome do campo
---@return string|nil
local function jsonStr(json, field)
  return json:match('"' .. field .. '"%s*:%s*"([^"]*)"')
end

--- Capitaliza a primeira letra de uma string.
---@param  s string
---@return string
local function capitalize(s)
  if not s or s == "" then return s end
  return s:sub(1, 1):upper() .. s:sub(2)
end

-- ── Fonte 1: Scripts avulsos ───────────────────────────────────────────────

--- Retorna o caminho da pasta de scripts do Aseprite.
--- Tenta userScriptsPath (API mais nova) via pcall — o campo não existe em
--- versões mais antigas (ex.: 1.3.17.2) e levanta erro se acessado diretamente.
--- Cai back em userConfigPath/scripts quando o campo é ausente ou vazio (FIX-001).
---@return string
local function scriptsFolder()
  local ok, p = pcall(function() return app.fs.userScriptsPath end)
  if ok and p and p ~= "" then return p end
  return app.fs.userConfigPath .. "/scripts"
end

--- Varre a pasta de scripts e retorna entries do tipo "script".
---@return table[]
local function scanScripts()
  local entries = {}
  local folder  = scriptsFolder()

  local ok, files = pcall(app.fs.listFiles, folder)
  if not ok or not files then return entries end

  for _, name in ipairs(files) do
    -- Somente .lua; ignora o próprio AseHub para não criar loop.
    if name:match("%.lua$") and not name:lower():match("asehub") then
      -- Gera label legível a partir do nome de arquivo.
      local label = name:gsub("%.lua$", ""):gsub("[_%-]+", " ")
      label = capitalize(label)

      table.insert(entries, {
        type        = "script",
        key         = "script:" .. name,
        label       = label,
        filename    = name,
        path        = folder .. "/" .. name,
        category    = "Scripts",
        description = "Script avulso: " .. name
      })
    end
  end

  table.sort(entries, function(a, b) return a.label:lower() < b.label:lower() end)
  return entries
end

-- ── Fonte 2: Extensões com sidecar asehub.json ────────────────────────────

--- Varre extensões instaladas buscando asehub.json.
--- Requer full trust; retorna {} se ausente.
---@return table[]
local function scanExtensions()
  local entries = {}
  local extBase = app.fs.userConfigPath .. "/extensions"

  local ok, dirs = pcall(app.fs.listFiles, extBase)
  if not ok or not dirs then return entries end

  for _, dirName in ipairs(dirs) do
    local sidecar = extBase .. "/" .. dirName .. "/asehub.json"
    local content = readFile(sidecar)
    if content then
      local category = jsonStr(content, "category") or "Extensões"

      -- Extrai blocos de objeto { ... } do array "commands".
      -- Tolerante a ordem de campos variada dentro de cada objeto.
      for block in content:gmatch("{[^{}]+}") do
        local id    = jsonStr(block, "id")
        local label = jsonStr(block, "label")
        local desc  = jsonStr(block, "description")
        if id and label then
          table.insert(entries, {
            type        = "command",
            key         = "cmd:" .. id,
            label       = label,
            id          = id,
            category    = category,
            description = desc or "(sem descrição)"
          })
        end
      end
    end
  end

  table.sort(entries, function(a, b) return a.label:lower() < b.label:lower() end)
  return entries
end

-- ── API pública ────────────────────────────────────────────────────────────

--- Ponto de entrada: executa as duas fontes e retorna a lista mesclada.
--- Comandos de extensão aparecem antes dos scripts (mais contexto visual).
---@return table[], boolean  entries, trust
function Scanner.scan()
  local trust   = hasFullTrust()
  local scripts = scanScripts()
  local cmds    = trust and scanExtensions() or {}

  local all = {}
  for _, e in ipairs(cmds)    do table.insert(all, e) end
  for _, e in ipairs(scripts) do table.insert(all, e) end

  return all, trust
end

return Scanner
