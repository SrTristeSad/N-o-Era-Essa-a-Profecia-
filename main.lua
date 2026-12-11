local G=require("core.game")
local S=require("core.save")
local W=require("data.world")
local s,tab,scroll,limit,buttons,fonts,notice
local function save()
 local ok,err=S.write(s)
 notice=ok and "Progresso salvo" or tostring(err)
end
local function change(fn)
 if fn() then scroll=0; save() end
end
local function color(r,g,b) love.graphics.setColor(r,g,b,1) end
local function rect(x,y,w,h,r,g,b)
 color(r,g,b); love.graphics.rectangle("fill",x,y,w,h,5,5)
end
local function text(t,x,y,w,font)
 love.graphics.setFont(font or fonts.body); color(.19,.15,.12)
 love.graphics.printf(t,x,y,w)
 local _,lines=love.graphics.getFont():getWrap(t,w)
 return #lines*love.graphics.getFont():getHeight()*love.graphics.getFont():getLineHeight()
end
local function button(label,x,y,w,h,fn,enabled,header)
 if enabled==nil then enabled=true end
 rect(x,y,w,h,enabled and .91 or .85,enabled and .85 or .83,enabled and .73 or .80)
 love.graphics.setFont(fonts.small); color(.19,.15,.12)
 love.graphics.printf(label,x+8,y+7,w-16,"center")
 if enabled then buttons[#buttons+1]={x=x,y=y,w=w,h=h,fn=fn,header=header} end
end
local function action(label,x,y,w,fn,enabled)
 local _,lines=fonts.small:getWrap(label,w-16)
 local h=math.max(44,#lines*fonts.small:getHeight()+16)
 button(label,x,y,w,h,fn,enabled,false)
 return y+h+9
end
function love.load()
 fonts={title=love.graphics.newFont(25),body=love.graphics.newFont(19),small=love.graphics.newFont(15)}
 fonts.body:setLineHeight(1.35)
 s=S.read() or G.new(); tab="Livro"; scroll=0; limit=0; notice=""
 love.graphics.setBackgroundColor(.96,.93,.87)
end
function love.draw()
 local w,h=love.graphics.getDimensions()
 local width=math.min(w-32,760); local x=(w-width)/2
 buttons={}
 local day=math.floor(s.minutes/1440)+1
 local clock=string.format("%02d:%02d",math.floor(s.minutes/60)%24,s.minutes%60)
 text("Dia "..day.."  •  "..clock.."  |  Vida "..math.floor(s.hp).."/"..s.maxhp.."  |  Ouro "..s.gold,x,12,width,fonts.small)
 local tabs={"Livro","Status","Mochila","Equip.","Diário"}
 for i,name in ipairs(tabs) do
  local n=name
  button((tab==n and "• " or "")..n,x+(i-1)*width/5,38,width/5-3,36,function() tab=n; scroll=0 end,true,true)
 end
 local top,bottom=86,h-34
 love.graphics.setScissor(0,top,w,bottom-top)
 local y=top+12-scroll
 local function line(t,f) y=y+text(t,x,y,width,f)+12 end
 local function act(t,fn,enabled) y=action(t,x,y,width,fn,enabled) end
 if tab=="Livro" then
  local scene=W.scenes[s.scene]
  line(scene.title,fonts.title); line(scene.text)
  if s.hp<=0 then
   line("Sua aventura terminou.")
   act("Começar uma nova aventura",function() s=G.new(); scroll=0; save() end)
  elseif s.combat then
   line(W.enemies[s.combat.id].name.." — Vida: "..s.combat.hp)
   act("Atacar",function() change(function() return G.fight(s,"attack") end) end)
   act("Fugir",function() change(function() return G.fight(s,"flee") end) end)
   line("Você pode usar consumíveis na mochila.",fonts.small)
  else
   for i,c in ipairs(scene.choices) do
    local index=i
    act(c.label,function() change(function() return G.choose(s,index) end) end,G.available(s,c))
   end
  end
 elseif tab=="Status" then
  line("Alex • Nível "..s.level,fonts.title)
  local a,d=G.stats(s)
  line("Vida: "..math.floor(s.hp).."/"..s.maxhp.."\nMana: "..s.mana.."/20\nSaciedade: "..math.floor(s.food).."%\nEnergia: "..math.floor(s.energy).."%\nExperiência: "..s.xp.."/"..s.level*50.."\nForça: "..s.str.."\nInteligência: "..s.int.."\nCarisma: "..s.cha.."\nSorte: "..s.luck.."\nAtaque: "..a.."\nDefesa: "..d)
  line("Relacionamentos",fonts.title)
  for id,name in pairs(W.people) do line(name..": "..(s.relations[id] or 0),fonts.small) end
 elseif tab=="Mochila" then
  line("Mochila",fonts.title)
  local count=0
  for id,item in pairs(W.items) do
   local key=id; local n=s.bag[id] or 0
   if n>0 then
    count=count+n
    local desc=item.slot and "Equipar" or "Usar"
    local detail=item.attack and " | Ataque +"..item.attack or item.defense and " | Defesa +"..item.defense or item.food and " | Saciedade +"..item.food or item.heal and " | Vida +"..item.heal or ""
    line(item.name.." ×"..n..detail)
    act(desc,function() change(function() return G.use(s,key) end) end,s.hp>0 and not (s.combat and item.slot))
   end
  end
  if count==0 then line("Sua mochila está vazia.") end
 elseif tab=="Equip." then
  line("Equipamentos",fonts.title)
  for _,slot in ipairs({"weapon","body"}) do
   local key=slot
   line((slot=="weapon" and "Arma" or "Corpo")..": "..(s.gear[slot] and W.items[s.gear[slot]].name or "Vazio"))
   if s.gear[slot] then act("Desequipar",function() change(function() return G.unequip(s,key) end) end,not s.combat) end
  end
 else
  line("Diário",fonts.title)
  if #s.log==0 then line("Nenhum acontecimento registrado.") end
  for _,msg in ipairs(s.log) do line(msg,fonts.small) end
  act("Salvar progresso",save)
  act("Carregar progresso",function() local v=S.read(); if v then s=v; scroll=0; notice="Progresso carregado" end end)
 end
 limit=math.max(0,y+scroll-bottom+10)
 love.graphics.setScissor()
 rect(0,bottom,w,34,.92,.88,.80)
 text(notice,x,bottom+8,width,fonts.small)
end
local function click(x,y)
 local _,h=love.graphics.getDimensions()
 for _,b in ipairs(buttons) do
  if (b.header or (y>=86 and y<h-34)) and x>=b.x and x<=b.x+b.w and y>=b.y and y<=b.y+b.h then b.fn(); return end
 end
end
local down,drag
function love.mousepressed(x,y,b,touch)
 if b==1 and not touch then down={x=x,y=y}; drag=false end
end
function love.mousemoved(x,y,dx,dy,touch)
 if down and not touch and down.y>=86 then
  if math.abs(y-down.y)>8 then drag=true end
  if drag then scroll=math.max(0,math.min(limit,scroll-dy)) end
 end
end
function love.mousereleased(x,y,b,touch)
 if b==1 and not touch then if down and not drag then click(x,y) end; down=nil end
end
local fingers={}
function love.touchpressed(id,x,y) fingers[id]={y=y,drag=false} end
function love.touchmoved(id,x,y,dx,dy)
 local f=fingers[id]; if f and f.y>=86 then
  if math.abs(y-f.y)>8 then f.drag=true end
  if f.drag then scroll=math.max(0,math.min(limit,scroll-dy)) end
 end
end
function love.touchreleased(id,x,y)
 local f=fingers[id]; if f and not f.drag then click(x,y) end; fingers[id]=nil
end
function love.wheelmoved(x,y) scroll=math.max(0,math.min(limit,scroll-y*55)) end
function love.keypressed(k)
 if k=="f5" then save() elseif k=="f9" then local v=S.read(); if v then s=v; scroll=0 end end
end
function love.resize() scroll=0 end
