local utf8=require("utf8")
local G=require("core.game")
local S=require("core.save")
local W=require("data.world")
local Activity=require("ui.activities")
local Illustration=require("ui.illustrations")
local artTime=0
local artPaused=false
local magicState,magicRect
local spellMenu=false
local focused,visible=true,true
local s,fonts,notice,selected
local naming=false
local nameInput=""
local function heroName() return s.name and s.name~="" and s.name or "Herói" end
local function personalize(t) return (t:gsub("{hero}",function() return heroName() end)) end
local mobilePanel=false
local sheetSection=nil
local sheetY=1
local sheetTarget=1
local sheetHandle=nil
local offsets={story=0,info=0}
local limits={story=0,info=0}
local regions,hits={},{}
local C={paper={.98,.96,.92},ink={.19,.16,.13},muted={.45,.40,.34},rule={.86,.82,.75},accent={.48,.25,.12},panel={.94,.91,.85},hover={.91,.87,.79}}
local function color(c) love.graphics.setColor(c[1],c[2],c[3],1) end
local function fill(x,y,w,h,c,r)
 color(c); love.graphics.rectangle("fill",x,y,w,h,r or 0,r or 0)
end
local function rule(x,y,w) fill(x,y,w,1,C.rule) end
local function txt(t,x,y,w,f,c)
 f=f or fonts.body
 love.graphics.setFont(f); color(c or C.ink)
 love.graphics.printf(t,x,y,w)
 local _,lines=f:getWrap(t,w)
 return math.max(1,#lines)*f:getHeight()*f:getLineHeight()
end
local function save()
 local ok,err=S.write(s)
 notice=ok and "Salvo automaticamente" or ("Erro ao salvar: "..tostring(err))
end
local function requestName()
 naming=true; nameInput=""
 love.keyboard.setTextInput(true)
end
local function acceptName()
 local name=nameInput:match("^%s*(.-)%s*$")
 if not name or name=="" then return end
 s.name=name
 naming=false
 love.keyboard.setTextInput(false)
 save()
end
local function change(fn,story)
 if fn() then
  if story then offsets.story=0; selected=nil end
  if not s.combat then spellMenu=false end
  save()
 end
end
local function hit(x,y,w,h,fn,region)
 hits[#hits+1]={x=x,y=y,w=w,h=h,fn=fn,region=region}
end
local function inside(x,y,r)
 return x>=r.x and x<r.x+r.w and y>=r.y and y<r.y+r.h
end
local function link(label,x,y,w,fn,enabled,region,font)
 font=font or fonts.small
 local _,lines=font:getWrap(label,w-14)
 local h=math.max(32,#lines*font:getHeight()*font:getLineHeight()+10)
 local mx,my=love.mouse.getPosition()
 local r={x=x,y=y,w=w,h=h}
 if enabled and inside(mx,my,r) and (not region or inside(mx,my,regions[region])) then
  fill(x-4,y,w+8,h,C.hover,4)
 end
 txt(label,x+2,y+5,w-8,font,enabled and C.accent or C.muted)
 if enabled then hit(x,y,w,h,fn,region) end
 return h
end
local function beginRegion(name,x,y,w,h)
 regions[name]={x=x,y=y,w=w,h=h}
 love.graphics.setScissor(x,y,w,h)
 return y-offsets[name]
end
local function endRegion(name,y)
 local r=regions[name]
 limits[name]=math.max(0,y+offsets[name]-r.y-r.h+16)
 offsets[name]=math.min(offsets[name],limits[name])
 love.graphics.setScissor()
end
local function meter(label,value,max,x,y,w,tint)
 txt(label.."  "..math.floor(value).."/"..max,x,y,w,fonts.small)
 fill(x,y+22,w,5,C.rule,2)
 fill(x,y+22,w*math.max(0,math.min(1,value/max)),5,tint,2)
 return y+36
end
local function sortedKeys(t)
 local a={}; for k in pairs(t) do a[#a+1]=k end
 table.sort(a); return a
end
local function story(x,top,w,h)
 local y=beginRegion("story",x,top,w,h)+22
 local pad=math.min(30,math.floor(w*.055))
 x=x+pad; w=w-pad*2
 local scene=W.scenes[s.scene]
 local function paragraph(t,f,c,space)
  y=y+txt(personalize(t),x,y,w,f,c)+(space or 14)
 end
 local function choice(label,fn,ok)
  y=y+link("›  "..label,x,y,w,fn,ok~=false,"story",fonts.choice)+3
 end
 paragraph("NÃO ERA ESSA A PROFECIA!",fonts.tiny,C.muted,18)
 paragraph(scene.title,fonts.title,C.ink,16)
 if not s.combat and s.hp>0 and Illustration.kind(s.scene) then
  local aw=math.min(w,480)
  local ah=Illustration.height(aw)
  if y+ah>top and y<top+h then
   local ax=x+(w-aw)/2
   Illustration.draw(s,ax,y,aw,ah,artTime)
   hit(ax,y,aw,ah,function() artPaused=not artPaused; notice=artPaused and "Ilustrações pausadas" or "Ilustrações animadas" end,"story")
  end
  y=y+ah+20
 end
 if s.scene=="town" or s.scene=="market" or s.scene=="border" then paragraph(G.simulation.context(s),fonts.small,C.muted,18) end
 local narrative=G.blocks(s,scene)
 if not s.combat and narrative then
  for _,block in ipairs(narrative) do
   local speaker=block.speaker and W.speakers[block.speaker]
   if speaker then
    local hero=block.speaker=="hero"
    paragraph("- "..block.text,fonts.body,hero and speaker.color or C.ink,17)
   else
    paragraph(block.text,fonts.body,C.ink,18)
   end
  end
 elseif not s.combat then
  paragraph(scene.text or "",fonts.body,C.ink,30)
 end
 if not s.combat then
  for _,variant in ipairs(scene.variants or {}) do
   if G.meets(s,variant.requires) then paragraph(variant.text,fonts.body,C.ink,17) end
  end
 end
 rule(x,y,w); y=y+17
 if s.hp<=0 then
  paragraph("Sua aventura terminou.",fonts.choice)
  choice("Começar uma nova aventura",function() s=G.new(heroName()); selected=nil; offsets={story=0,info=0}; save() end)
 elseif s.combat then
  local e=W.enemies[s.combat.id]
  paragraph(e.name,fonts.heading)
  y=meter("Vida do inimigo",s.combat.hp,e.hp,x,y,w,{.65,.29,.26})
  local intents={attack="Prepara um ataque.",heavy="Ergue a arma para um golpe pesado. Defender pode ser decisivo.",guard="Protege-se. Magia atravessa a guarda.",magic="As runas do inimigo começam a brilhar. Prepare uma barreira ou interrompa a conjuração."}
  paragraph("Turno "..(s.combat.turn or 1).." · "..intents[G.intent(s)],fonts.small,C.muted,14)
  for i=math.min(2,#s.log),1,-1 do paragraph(s.log[i],fonts.small,C.muted,5) end
  local moves={{"attack","Ataque normal"},{"heavy","Golpe pesado (-8 energia)"},{"guard","Defender"},{"focus","Analisar e recuperar mana"},{"flee","Recuar"}}
  for _,m in ipairs(moves) do
   local action=m[1]
   choice(m[2],function() spellMenu=false; change(function() return G.fight(s,action) end,true) end,G.canFight(s,action))
  end
  choice(spellMenu and "Ocultar grimório" or "Conjurar magia",function() spellMenu=not spellMenu end)
  if spellMenu then
   for _,id in ipairs(G.magic.order) do
    local key=id; local d=G.magic.spells[key]
    local ok,reason=G.canCast(s,key)
    choice(d.name.." ("..d.cost.." mana)"..(reason and " · "..reason or ""),function()
     magicState=G.magic.new(key,s.int); magicRect=nil; spellMenu=false
    end,ok)
    paragraph(d.description,fonts.tiny,C.muted,8)
   end
  end
 else
  if scene.puzzle then
   local p,d=G.puzzles.get(s,scene.puzzle)
   y=Activity.puzzle(p,d,x,y,w,fonts,function(action,index)
    local old=s.scene
    local ok=G.puzzleAction(s,action,index)
    if ok then
     if s.scene~=old then offsets.story=0 end
     save()
    end
   end,function(px,py,pw,ph,fn) hit(px,py,pw,ph,fn,"story") end)
   rule(x,y,w); y=y+15
  end
  paragraph("O que você faz?",fonts.heading,C.muted,8)
  for i,c in ipairs(scene.choices) do
   local index=i
   if G.visible(s,c) then
    local label=c.label
    if c.price then label=label.." ("..G.cost(s,c).." ouro)" end
    local reason=G.reason(s,c)
    if reason then label=label.." · "..reason end
    choice(label,function() change(function() return G.choose(s,index) end,true) end,not reason)
   end
  end
 end
 endRegion("story",y)
end
local function detail(i)
 if i.attack then return "Ataque +"..i.attack..(i.magic and " · Magia +"..i.magic or "") end
 if i.defense then return "Defesa +"..i.defense end
 if i.food then return "Saciedade +"..i.food end
 if i.heal then return "Vida +"..i.heal end
 return "Item de investigação"
end
local function info(x,top,w,h,section)
 fill(x,top,w,h,C.panel)
 local y=beginRegion("info",x,top,w,h)+16
 x=x+18; w=w-36
 local function line(t,f,c,gap) y=y+txt(t,x,y,w,f,c)+(gap or 6) end
 local function heading(t)
  y=y+10; rule(x,y,w); y=y+12
  line(t,fonts.heading,C.ink,9)
 end
 local function row(label,fn)
  y=y+link(label,x,y,w,fn,true,"info",fonts.small)
 end
 local a,d=G.stats(s)
 if not section or section=="Status" then
 line(heroName().."  ·  Nível "..s.level,fonts.heading,C.ink,12)
 y=meter("Vida",s.hp,s.maxhp,x,y,w,{.66,.32,.29})
 y=meter("Mana",s.mana,20,x,y,w,{.33,.46,.65})
 y=meter("Saciedade",s.food,100,x,y,w,{.65,.49,.25})
 y=meter("Energia",s.energy,100,x,y,w,{.38,.53,.34})
 y=meter("Experiência",s.xp,s.level*50,x,y,w,{.57,.46,.65})
 line("Ouro: "..s.gold,fonts.small)
 line("Força "..s.str.."   Inteligência "..s.int.."\nCarisma "..s.cha.."   Sorte "..s.luck.."\nAtaque "..a.."   Defesa "..d,fonts.small)
 end
 if not section or section=="Equipamentos" then
 heading("Equipamentos")
 for _,slot in ipairs({"weapon","body","offhand"}) do
  local key=slot; local id=s.gear[slot]
  local label=(slot=="weapon" and "Arma" or slot=="offhand" and "Mão secundária" or "Corpo")..": "..(id and W.items[id].name or "Vazio")
  if id then
   row(label,function() if selected=="gear:"..key then selected=nil else selected="gear:"..key end end)
   if selected=="gear:"..key then
    line(detail(W.items[id]),fonts.tiny,C.muted)
    y=y+link("Desequipar",x+8,y,w-8,function() change(function() return G.unequip(s,key) end); selected=nil end,not s.combat,"info")
   end
  else line(label,fonts.small,C.muted) end
 end
 end
 if not section or section=="Mochila" then
 heading("Mochila")
 local count=0
 for _,id in ipairs(sortedKeys(W.items)) do
  local key=id; local i=W.items[id]; local n=s.bag[id] or 0
  if n>0 then
   count=count+n
   row(i.name.."  ×"..n,function() if selected=="bag:"..key then selected=nil else selected="bag:"..key end end)
   if selected=="bag:"..key then
    line(detail(i),fonts.tiny,C.muted)
    if i.slot or i.food or i.heal then
     y=y+link(i.slot and "Equipar" or "Usar",x+8,y,w-8,function() change(function() return G.use(s,key) end); selected=nil end,s.hp>0 and not (s.combat and i.slot),"info")
    end
   end
  end
 end
 if count==0 then line("Vazia",fonts.small,C.muted) end
 end
 if not section or section=="Status" then
 heading("Relacionamentos")
 for _,id in ipairs(sortedKeys(W.people)) do line(W.people[id]..": "..(s.relations[id] or 0),fonts.small,C.muted) end
 end
 if not section or section=="Diário" then
 heading("Diário")
 heading("Objetivo atual")
 line(G.objective(s),fonts.small)
 heading("Situação de Eldória")
 local world=G.simulation.ensure(s)
 line("Tensão da guerra: "..world.threat.."% · Prosperidade: "..world.prosperity.."%",fonts.small,C.muted)
 line("Coroa: "..world.factions.crown.." · Demônios: "..world.factions.demons.." · Guilda: "..world.factions.guild,fonts.small,C.muted)
 for _,msg in ipairs(world.news) do line(msg,fonts.tiny,C.muted) end
 heading("Pistas")
 local clues={{"canal_clue","Registro do canal exterior"},{"engineer_note","Desenho técnico da engenheira"},{"letter","Carta da fronteira"},{"distribution_proof","Comprovantes de distribuição"},{"ledger","Contas de transporte"},{"clue","Ordem: água, fogo e vento"},{"passage","Rota de manutenção da serra"},{"seal","Selo do primeiro acordo"},{"chronicle_evidence","Cronologia certificada"},{"temple_payments","Pagamentos do templo"},{"mine_order","Ordem de extração"},{"source_plan","Plano de distribuição conjunta"},{"protected","Rota de retirada dos civis"}}
 local found=false
 for _,v in ipairs(clues) do if s.flags[v[1]] then line(v[2],fonts.small); found=true end end
 if not found then line("Nenhuma pista registrada.",fonts.tiny,C.muted) end
 heading("Eventos")
 if #s.log==0 then line("Sem registros.",fonts.small,C.muted) end
 for _,msg in ipairs(s.log) do line(msg,fonts.tiny,C.muted) end
 end
 endRegion("info",y)
end
function love.load()
 fonts={title=love.graphics.newFont(30),heading=love.graphics.newFont(19),body=love.graphics.newFont(20),choice=love.graphics.newFont(17),small=love.graphics.newFont(15),tiny=love.graphics.newFont(13)}
 fonts.body:setLineHeight(1.48)
 s=S.read() or G.new(S.previousName()); notice=""; love.graphics.setBackgroundColor(C.paper)
 if not s.name or s.name=="" then requestName() end
end
local function openPanel(name)
 if mobilePanel==name then mobilePanel=false; sheetTarget=1
 else mobilePanel=name; sheetSection=name; sheetTarget=0; offsets.info=0; selected=nil end
end
local function closePanel() mobilePanel=false; sheetTarget=1; selected=nil end
function love.update(dt)
 -- Relógio exclusivamente visual: ler ou pausar não altera a simulação.
 if focused and visible and not naming and not magicState and not sheetSection and not artPaused then
  artTime=artTime+math.min(dt,.05)
 end
 if magicState then
  if focused and visible then G.magic.update(magicState,dt) end
  if magicState.done then
   if focused and visible then magicState.finishDelay=(magicState.finishDelay or 0)+dt end
   if (magicState.finishDelay or 0)>=.8 then
    local a=magicState; magicState=nil; magicRect=nil
    change(function() return G.cast(s,a.id,G.magic.result(a)) end,true)
   end
  end
 end
 sheetY=sheetY+(sheetTarget-sheetY)*math.min(1,dt*15)
 if not mobilePanel and sheetY>.995 then sheetY=1; sheetSection=nil end
end
local function miniMeter(label,value,max,x,y,w,tint)
 txt(label.." "..math.floor(value/max*100).."%",x,y,w,fonts.tiny)
 fill(x,y+18,w-5,4,C.rule,2)
 fill(x,y+18,(w-5)*math.max(0,math.min(1,value/max)),4,tint,2)
end
local function drawName(w,h)
 hits={}; regions={}; sheetHandle=nil
 local width=math.min(400,w-36)
 local x=(w-width)/2
 local y=math.max(24,math.min(100,h*.16))
 y=y+txt("Não Era Essa a Profecia!",x,y,width,fonts.title)+24
 y=y+txt("Qual é o seu nome, herói?",x,y,width,fonts.body)+16
 local fieldY=y
 local _,lines=fonts.body:getWrap(nameInput,width-20)
 local fieldHeight=math.max(48,#lines*fonts.body:getHeight()*fonts.body:getLineHeight()+20)
 fill(x,fieldY,width,fieldHeight,C.panel,5)
 txt(nameInput=="" and "Digite seu nome" or nameInput,x+10,fieldY+10,width-20,fonts.body,nameInput=="" and C.muted or C.ink)
 hit(x,fieldY,width,fieldHeight,function() love.keyboard.setTextInput(true,x,fieldY,width,fieldHeight) end,nil)
 y=fieldY+fieldHeight+10
 link("Começar aventura ›",x,y,width,acceptName,nameInput:match("%S")~=nil,nil,fonts.choice)
end
function love.draw()
 local w,h=love.graphics.getDimensions()
 if naming then drawName(w,h); return end
 if magicState then hits={}; regions={}; magicRect=Activity.magic(magicState,w,h,fonts); return end
 local os=love.system.getOS()
 local desktop=w>=840 and os~="Android" and os~="iOS"
 local top,bottom=desktop and 70 or 76, h-(desktop and 25 or 58)
 hits={}; regions={}; sheetHandle=nil
 local day=math.floor(s.minutes/1440)+1
 local clock=string.format("%02d:%02d",math.floor(s.minutes/60)%24,s.minutes%60)
 fill(0,0,w,top,C.paper)
 txt("Dia "..day.."  ·  "..clock,14,9,w*.55,fonts.small,C.muted)
 love.graphics.setFont(fonts.small); color(C.accent)
 love.graphics.printf("Ouro: "..s.gold,w*.55,9,w*.45-14,"right")
 if desktop then
  txt("Vida "..math.floor(s.hp).."/"..s.maxhp,14,35,w-28,fonts.small)
 else
  local bw=(w-28)/4
  miniMeter("Vida",s.hp,s.maxhp,14,37,bw,{.66,.32,.29})
  miniMeter("Mana",s.mana,20,14+bw,37,bw,{.33,.46,.65})
  miniMeter("Fome",s.food,100,14+bw*2,37,bw,{.65,.49,.25})
  miniMeter("Energia",s.energy,100,14+bw*3,37,bw,{.38,.53,.34})
 end
 rule(0,top-1,w)
 if desktop then
  local side=math.max(260,math.min(310,math.floor(w*.29)))
  local sw=math.min(w-side-32,800)
  story((w-side-sw)/2,top,sw,bottom-top)
  info(w-side,top,side,bottom-top)
  fill(w-side,top,1,bottom-top,C.rule)
  fill(0,bottom,w,25,C.paper); rule(0,bottom,w)
  txt(notice,12,bottom+5,w-24,fonts.tiny,C.muted)
 else
  story(0,top,w,bottom-top)
  if sheetSection then
   hits={}; regions={}
   local height=math.min(bottom-top-8,math.floor(h*.72))
   local sy=bottom-height*(1-sheetY)
   local visible=bottom-sy
   if visible>44 then
    love.graphics.setColor(0,0,0,.20); love.graphics.rectangle("fill",0,top,w,bottom-top)
    fill(0,sy,w,visible,C.panel,10)
    sheetHandle={x=0,y=sy,w=w,h=44}
    fill(w/2-20,sy+5,40,4,C.muted,2)
    txt(sheetSection,16,sy+16,w-72,fonts.heading)
    link("×",w-46,sy+9,36,closePanel,true,nil,fonts.heading)
    info(0,sy+44,w,visible-44,sheetSection)
   end
  end
  fill(0,bottom,w,58,C.paper); rule(0,bottom,w)
  local labels={"Status","Mochila","Equip.","Diário"}
  local sections={"Status","Mochila","Equipamentos","Diário"}
  for i,name in ipairs(labels) do
   local key=sections[i]; local bw=w/4; local x=(i-1)*bw
   if mobilePanel==key then fill(x+5,bottom+3,bw-10,3,C.accent,2) end
   love.graphics.setFont(fonts.tiny); color(mobilePanel==key and C.accent or C.muted)
   local cx=x+bw/2; local cy=bottom+17
   love.graphics.setLineWidth(1.6)
   if i==1 then
    love.graphics.circle("line",cx,cy-4,4)
    love.graphics.arc("line","open",cx,cy+9,8,math.pi,2*math.pi)
   elseif i==2 then
    love.graphics.rectangle("line",cx-7,cy-6,14,14,3,3)
    love.graphics.rectangle("line",cx-3,cy-9,6,3,1,1)
    love.graphics.line(cx-5,cy+2,cx+5,cy+2)
   elseif i==3 then
    love.graphics.line(cx-7,cy-7,cx+7,cy+7)
    love.graphics.line(cx+7,cy-7,cx-7,cy+7)
    love.graphics.line(cx-6,cy+2,cx-2,cy+6)
    love.graphics.line(cx+2,cy+6,cx+6,cy+2)
   else
    love.graphics.rectangle("line",cx-7,cy-8,14,16,2,2)
    love.graphics.line(cx-3,cy-3,cx+4,cy-3)
    love.graphics.line(cx-3,cy+1,cx+4,cy+1)
   end
   love.graphics.printf(name,x+2,bottom+34,bw-4,"center")
   hit(x,bottom,bw,58,function() openPanel(key) end,nil)
  end
 end
end
local function regionAt(x,y)
 for name,r in pairs(regions) do if inside(x,y,r) then return name end end
end
local function click(x,y)
 for i=#hits,1,-1 do
  local b=hits[i]
  if inside(x,y,b) and (not b.region or regions[b.region] and inside(x,y,regions[b.region])) then b.fn(); return end
 end
end
local function move(name,dy)
 if name then offsets[name]=math.max(0,math.min(limits[name],offsets[name]+dy)) end
end
local function begin(x,y) return {x=x,y=y,region=regionAt(x,y),drag=false,handle=sheetHandle and inside(x,y,sheetHandle)} end
local function motion(p,x,y,dy)
 if not p then return end
 if math.abs(x-p.x)>8 or math.abs(y-p.y)>8 then p.drag=true end
 if p.drag and p.handle and y-p.y>35 then closePanel()
 elseif p.drag and not p.handle then move(p.region,-dy) end
end
local function magicTap(x,y)
 if not magicState then return false end
 if magicRect and focused and visible then
  G.magic.tap(magicState,(x-magicRect.x)/magicRect.size,(y-magicRect.y)/magicRect.size)
 end
 return true
end
local down
function love.mousepressed(x,y,b,touch)
 if b==1 and not touch then
  if magicTap(x,y) then down=nil else down=begin(x,y) end
 end
end
function love.mousemoved(x,y,dx,dy,touch) if not touch then motion(down,x,y,dy) end end
function love.mousereleased(x,y,b,touch)
 if b==1 and not touch then if down and not down.drag then click(x,y) end; down=nil end
end
local fingers={}
function love.touchpressed(id,x,y) if magicTap(x,y) then fingers[id]=nil else fingers[id]=begin(x,y) end end
function love.touchmoved(id,x,y,dx,dy) motion(fingers[id],x,y,dy) end
function love.touchreleased(id,x,y)
 local f=fingers[id]; if f and not f.drag then click(x,y) end; fingers[id]=nil
end
function love.wheelmoved(x,y)
 local mx,my=love.mouse.getPosition(); move(regionAt(mx,my),-y*55)
end
function love.textinput(t)
 if not naming then return end
 t=t:gsub("[%c]","")
 local combined=nameInput..t
 local n=utf8.len(combined)
 if n and n<=24 then nameInput=combined end
end
function love.keypressed(k)
 if naming then
  if k=="backspace" then
   local p=utf8.offset(nameInput,-1)
   if p then nameInput=nameInput:sub(1,p-1) end
  elseif k=="return" or k=="kpenter" then acceptName()
  end
  return
 end
 if magicState then return end
 if k=="f5" then save()
 elseif k=="f6" then artPaused=not artPaused; notice=artPaused and "Ilustrações pausadas" or "Ilustrações animadas"
 elseif k=="f9" then local v=S.read(); if v then s=v; selected=nil; offsets={story=0,info=0}; notice="Progresso carregado"; if not s.name or s.name=="" then requestName() end end
 elseif k=="escape" then closePanel() end
end
function love.resize() offsets={story=0,info=0}; magicRect=nil end
function love.focus(f) focused=f end
function love.visible(v) visible=v end
