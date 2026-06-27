-- AseHub — core.lua
-- Orquestra scanner, UI e config. Mantém a variável `dlg` viva enquanto
-- a janela está aberta — armadilha clássica descrita em api-cheatsheet.md §9,
-- ponto 8: callbacks são coletados pelo GC se nenhuma referência existir.

local DIR     = debug.getinfo(1, "S").source:match("@?(.*[/\\])")
local Scanner = dofile(DIR .. "scanner.lua")
local UI      = dofile(DIR .. "ui.lua")
local Config  = dofile(DIR .. "config.lua")

local Core = {}
local dlg  = nil  -- CRÍTICO: vive em Core, não em local de função

--- Abre a janela do AseHub. Se já estiver aberta, não duplica.
---@param plugin table  instância do plugin Aseprite (acesso a plugin.preferences)
function Core.open(plugin)
  if dlg then return end  -- janela já aberta: ignora

  Config.load(plugin)

  local entries, trust = Scanner.scan()

  -- Avisa sobre modo degradado sem bloquear a abertura da janela.
  if not trust then
    app.alert{
      title = "AseHub — Permissão",
      text  = {
        "AseHub não conseguiu ler o sistema de arquivos.",
        "Scripts avulsos serão listados, mas extensões sem",
        "permissão de 'acesso total' não aparecem com detalhes.",
        "",
        "Para habilitar: execute novamente e conceda acesso",
        "quando o Aseprite solicitar."
      }
    }
  end

  dlg = UI.build(entries, {

    -- Executa o item selecionado.
    onRun = function(entry)
      local ok, err = pcall(function()
        if entry.type == "script" then
          -- api-cheatsheet.md §7: app.command para invocar comandos
          app.command.RunScript{ filename = entry.path }
        elseif entry.type == "command" then
          -- Só IDs declarados em asehub.json chegam aqui (DEC-004)
          app.command[entry.id]()
        end
      end)
      if not ok then
        app.alert{
          title = "AseHub — Erro",
          text  = { "Falha ao executar: " .. entry.label, tostring(err) }
        }
      end
    end,

    -- Define ou remove um favorito e persiste.
    onFavorite = function(entry, newState)
      Config.setFavorite(entry.key, newState, plugin)
    end,

    -- Consulta se o entry é favorito.
    isFavorite = function(entry)
      return Config.isFavorite(entry.key)
    end,

    -- Chamado pelo Dialog.onclose; limpa a referência para liberar memória.
    onClose = function()
      dlg = nil
    end
  })

  -- wait=false: Dialog não-modal, o artista continua trabalhando — DEC-002.
  dlg:show{ wait = false }
end

--- Fecha a janela programaticamente (chamado por exit() do main.lua).
function Core.close()
  if dlg then
    dlg:close()
    dlg = nil
  end
end

return Core
