-- AseHub — main.lua
-- Ponto de entrada da extensão. Registra "asehub_open" no menu
-- e carrega o núcleo sob demanda (lazy) para manter o init rápido.
-- Referência: api-cheatsheet.md §1 (ciclo de vida de extensão) e §4 (transações).

local DIR  = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local Core = nil  -- carregado na primeira invocação do comando

function init(plugin)
  -- Trava de versão de API: Dialog:modify requer >= 21.
  if app.apiVersion < 21 then
    app.alert{
      title = "AseHub",
      text  = {
        "AseHub requer Aseprite com API >= 21.",
        "Atualize o Aseprite e reinstale a extensão."
      }
    }
    return
  end

  plugin:newCommand{
    id    = "asehub_open",
    title = "AseHub — Central de Ferramentas",
    group = "file_scripts",

    -- Habilitado sempre que há um contexto de app aberto.
    onenabled = function() return true end,

    onclick = function()
      -- Lazy load: carrega core.lua só na primeira chamada,
      -- evitando custo de IO no init da extensão.
      if not Core then
        Core = dofile(DIR .. "core.lua")
      end
      Core.open(plugin)
    end
  }
end

function exit(plugin)
  -- Fecha a janela caso ainda esteja aberta ao desabilitar a extensão.
  if Core then
    Core.close()
    Core = nil
  end
end
