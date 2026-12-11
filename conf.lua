function love.conf(t)
 t.identity="profecia"
 t.version="11.5"
 t.window.title="Não Era Essa a Profecia!"
 t.window.width=1000
 t.window.height=720
 t.window.resizable=true
 t.window.minwidth=320
 t.window.minheight=420
 t.window.highdpi=true
 t.window.usedpiscale=true
 if love.system and (love.system.getOS()=="Android" or love.system.getOS()=="iOS") then
  t.window.width=0
  t.window.height=0
  t.window.fullscreen=true
  t.window.resizable=false
 end
end
