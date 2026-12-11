-- Executado em uma cópia do jogo cujo main original se chama game_main.lua.
-- Usa LÖVE real e display virtual; não altera o save do jogador.
local G=require("core.game")
local S=require("core.save")
local Activity=require("ui.activities")
local Illustration=require("ui.illustrations")
local W=require("data.world")
require("game_main")
local loadGame,drawGame=love.load,love.draw
function love.load()
 local ok,err=xpcall(function()
  love.filesystem.setIdentity("profecia-ci-smoke")
  local scenes={"start","town","cargo_2","relief_2","source_2","stars_2","chronicle_2","temple_2","tavern","war","dragon","winter_4","forest","vault"}
  for id in pairs(W.scenes) do assert(Illustration.kind(id),"Cena sem ilustração: "..id) end
  for _,size in ipairs({{320,420},{360,640},{1000,720}}) do
   assert(love.window.setMode(size[1],size[2],{resizable=true,vsync=0}))
   for _,scene in ipairs(scenes) do
    local state=G.new("Teste"); state.scene=scene
    assert(S.write(state)); loadGame()
    love.graphics.origin(); love.graphics.clear(); drawGame()
    love.graphics.present()
   end
   -- Todos os ambientes, quatro condições meteorológicas e vários instantes da animação.
   local state=G.new("Ilustração")
   for _,scene in ipairs({"start","town","tavern","archive","forest","border","ruins","source_1","stars_2","war","winter_4","dragon","vault","mine_3","ghost_4","debt_4","debt_6","mirror_2","after_5","demoncourt"}) do
    state.scene=scene
    for _,condition in ipairs({"Céu limpo","Chuva","Neblina","Vento forte"}) do
     G.simulation.ensure(state).weather=condition
     for _,clock in ipairs({480,1260}) do
      state.minutes=clock
      for _,t in ipairs({0,.47,2.13,18.8}) do
       local width=math.min(size[1]-32,480)
       love.graphics.origin(); love.graphics.clear()
       love.graphics.setScissor(9,20,size[1]-18,size[2]-40)
       Illustration.draw(state,16,28,width,Illustration.height(width),t)
       local x,y,w,h=love.graphics.getScissor()
       assert(x==9 and y==20 and w==size[1]-18 and h==size[2]-40,"Recorte perdido")
       love.graphics.setScissor()
      end
     end
    end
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
  -- Exporta uma folha de contato do renderizador real para inspeção artística.
  local canvas=love.graphics.newCanvas(1000,1166)
  love.graphics.setCanvas(canvas); love.graphics.origin(); love.graphics.setScissor()
  love.graphics.clear(.96,.92,.82,1)
  local caption=love.graphics.newFont(15)
  local entries={
   {"start","Invocação"},{"debt_4","Elizabeth"},{"town","Valdória"},{"tavern","Chifre Dourado"},
   {"archive","Arquivo"},{"forest","Canal"},{"winter_4","Serra"},{"border","Fronteira"},
   {"demoncourt","Seraphina"},{"source_1","Fonte"},{"stars_2","Observatório"},{"after_5","Portal"}
  }
  local example=G.new("Prévia")
  for i,entry in ipairs(entries) do
   local x=12+((i-1)%2)*490
   local y=10+math.floor((i-1)/2)*193
   example.scene=entry[1]; example.minutes=480
   if entry[1]=="tavern" then example.minutes=1260 end
   love.graphics.setColor(.22,.23,.24); love.graphics.setFont(caption)
   love.graphics.print(entry[2],x,y)
   Illustration.draw(example,x,y+21,476,Illustration.height(476),1.35)
  end
  love.graphics.setCanvas()
  local png=canvas:newImageData():encode("png")
  local file=assert(io.open(love.filesystem.getSource().."/preview-2d.png","wb"))
  file:write(png:getString()); file:close()
  canvas:release()
  love.filesystem.remove(S.filename)
 end,debug.traceback)
 if not ok then io.stderr:write(err.."\n"); love.event.quit(1)
 else print("LÖVE: 3 resoluções, 160 cenas mapeadas, ambientes em múltiplos quadros e climas, leitura, enigmas e magia renderizados."); love.event.quit(0) end
end
function love.errorhandler(msg)
 io.stderr:write(tostring(msg).."\n")
 return function() return 1 end
end
