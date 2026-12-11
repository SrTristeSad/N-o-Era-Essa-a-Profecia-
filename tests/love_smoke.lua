-- Executado em uma cópia do jogo cujo main original se chama game_main.lua.
-- Usa LÖVE real e display virtual; não altera o save do jogador.
local G=require("core.game")
local S=require("core.save")
local Activity=require("ui.activities")
require("game_main")
local loadGame,drawGame=love.load,love.draw
function love.load()
 local ok,err=xpcall(function()
  love.filesystem.setIdentity("profecia-ci-smoke")
  local scenes={"start","town","cargo_2","relief_2","source_2","stars_2","chronicle_2","temple_2"}
  for _,size in ipairs({{320,420},{360,640},{1000,720}}) do
   assert(love.window.setMode(size[1],size[2],{resizable=true,vsync=0}))
   for _,scene in ipairs(scenes) do
    local state=G.new("Teste"); state.scene=scene
    assert(S.write(state)); loadGame()
    love.graphics.origin(); love.graphics.clear(); drawGame()
    love.graphics.present()
   end
   local state=G.new("Teste"); state.scene="forest"; assert(G.choose(state,1))
   assert(S.write(state)); loadGame(); love.graphics.clear(); drawGame(); love.graphics.present()
   local fonts={title=love.graphics.newFont(30),heading=love.graphics.newFont(19),small=love.graphics.newFont(15)}
   local ritual=G.magic.new("bolt",6)
   G.magic.update(ritual,.9)
   love.graphics.clear()
   local area=Activity.magic(ritual,size[1],size[2],fonts)
   assert(area.size>0)
   love.graphics.present()
  end
  love.filesystem.remove(S.filename)
 end,debug.traceback)
 if not ok then io.stderr:write(err.."\n"); love.event.quit(1)
 else print("LÖVE: 3 resoluções, leitura, seis enigmas, combate e arena de magia renderizados."); love.event.quit(0) end
end
function love.errorhandler(msg)
 io.stderr:write(tostring(msg).."\n")
 return function() return 1 end
end
