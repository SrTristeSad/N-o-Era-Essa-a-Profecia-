local W=require("data.world")
local Sim=require("core.simulation")
local G={}
G.simulation=Sim
local function clamp(x,a,b) return math.max(a,math.min(b,x)) end
function G.new(name)
 return {version=1,name=name or "",scene="start",minutes=480,hp=100,maxhp=100,mana=20,food=85,energy=90,gold=0,level=1,xp=0,str=5,int=6,cha=7,luck=2,bag={bread=1,clothes=1},gear={},relations={},flags={},log={},combat=false}
end
function G.note(s,msg)
 table.insert(s.log,1,msg)
 if #s.log>30 then table.remove(s.log) end
end
function G.add(s,id,n) assert(W.items[id]); s.bag[id]=(s.bag[id] or 0)+(n or 1) end
function G.stats(s)
 local a,d=s.str,0
 for _,id in pairs(s.gear) do local i=W.items[id]; a=a+(i.attack or 0); d=d+(i.defense or 0) end
 return a,d
end
function G.time(s,n)
 local old=s.minutes; Sim.ensure(s)
 s.minutes=s.minutes+n
 s.food=clamp(s.food-n/45,0,100)
 s.energy=clamp(s.energy-n/60,0,100)
 if s.food==0 then s.hp=clamp(s.hp-n/60,0,s.maxhp) end
 Sim.advance(s,old,G.note)
end
function G.cost(s,c)
 return c.price and Sim.price(s,c.price) or c.cost or 0
end
function G.reason(s,c)
 if s.hp<=0 or s.combat then return "Indisponível agora" end
 if c.once and s.flags[c.once] then return "Já realizado" end
 if s.gold<G.cost(s,c) then return "Ouro insuficiente" end
 if c.consume and (s.bag[c.consume] or 0)<1 then return "Falta "..W.items[c.consume].name end
 for k,v in pairs(c.requires or {}) do if s.flags[k]~=v then return "Investigue mais pistas" end end
 if c.minInt and s.int<c.minInt then return "Inteligência insuficiente" end
 if c.period and Sim.period(s)~=c.period then return "Disponível: "..c.period end
 if c.collect and (Sim.ensure(s).tavernProfit or 0)==0 then return "Sem lucros acumulados" end
end
function G.available(s,c) return G.reason(s,c)==nil end
function G.gainXP(s,n)
 s.xp=s.xp+n
 while s.xp>=s.level*50 do
  s.xp=s.xp-s.level*50; s.level=s.level+1; s.str=s.str+1; s.maxhp=s.maxhp+10
  s.hp=clamp(s.hp+10,0,s.maxhp); G.note(s,"Nível "..s.level.." alcançado!")
 end
end
function G.choose(s,index)
 local c=W.scenes[s.scene].choices[index]
 if not c or not G.available(s,c) then return false end
 s.gold=s.gold+(c.gold or 0)-G.cost(s,c)
 if c.consume then s.bag[c.consume]=s.bag[c.consume]-1 end
 if c.item then G.add(s,c.item); G.note(s,"Recebeu: "..W.items[c.item].name) end
 if c.once and not c.enemy then s.flags[c.once]=true end
 for k,v in pairs(c.set or {}) do s.flags[k]=v end
 for k,v in pairs(c.stat or {}) do s[k]=s[k]+v end
 local w=Sim.ensure(s)
 for k,v in pairs(c.faction or {}) do w.factions[k]=clamp((w.factions[k] or 0)+v,-100,100) end
 if c.xp and (not c.xpOnce or not s.flags[c.xpOnce]) then
  G.gainXP(s,c.xp); if c.xpOnce then s.flags[c.xpOnce]=true end
 end
 if c.collect then local amount=w.tavernProfit or 0; s.gold=s.gold+amount; w.tavernProfit=0; G.note(s,"Lucros retirados: "..amount.." ouro.") end
 for id,v in pairs(c.relation or {}) do s.relations[id]=clamp((s.relations[id] or 0)+v,-100,100) end
 G.time(s,c.minutes or 5)
 s.energy=clamp(s.energy+(c.energy or 0),0,100)
 s.food=clamp(s.food+(c.food or 0),0,100)
 if c.rest then s.energy=100; s.hp=clamp(s.hp+30,0,s.maxhp); s.mana=20 end
 if c.to then s.scene=c.to end
 if c.enemy and s.hp>0 then s.combat={id=c.enemy,hp=W.enemies[c.enemy].hp,turn=1,focus=0,win=c.win or "victory",flee=c.flee or "town",once=c.once} end
 w.visits[s.scene]=(w.visits[s.scene] or 0)+1
 return true
end
function G.use(s,id)
 local i=W.items[id]
 if not i or (s.bag[id] or 0)<1 or s.hp<=0 then return false end
 if i.slot then
  if s.combat then return false end
  local old=s.gear[i.slot]
  if old then G.add(s,old) end
  s.gear[i.slot]=id
 elseif i.food then s.food=clamp(s.food+i.food,0,100)
 elseif i.heal then s.hp=clamp(s.hp+i.heal,0,s.maxhp)
 else return false end
 s.bag[id]=s.bag[id]-1
 if s.combat then G.retaliate(s); G.time(s,5) end
 return true
end
function G.unequip(s,slot)
 if s.combat or not s.gear[slot] then return false end
 G.add(s,s.gear[slot]); s.gear[slot]=nil; return true
end
function G.intent(s)
 local c=s.combat; if not c then return nil end
 local e=W.enemies[c.id]; local p=e.pattern or {"attack"}
 return p[((c.turn or 1)-1)%#p+1]
end
function G.retaliate(s,guard)
 local c=s.combat; local _,d=G.stats(s); local e=W.enemies[c.id]
 local intent=G.intent(s)
 if intent=="guard" then G.note(s,e.name.." assume posição defensiva.")
 else
  local damage=math.max(1,e.attack+(intent=="heavy" and 7 or 0)-d)
  if guard then damage=math.max(1,math.floor(damage*.3)) end
  s.hp=clamp(s.hp-damage,0,s.maxhp)
  G.note(s,e.name..": "..damage.." de dano recebido.")
 end
 c.turn=(c.turn or 1)+1
end
function G.canFight(s,action)
 if not s.combat or s.hp<=0 then return false end
 if action=="magic" then return s.mana>=5 end
 if action=="heavy" then return s.energy>=8 end
 return action=="attack" or action=="guard" or action=="focus" or action=="flee"
end
function G.fight(s,action,rng)
 if not G.canFight(s,action) then return false end
 rng=rng or math.random
 local c=s.combat; local e=W.enemies[c.id]
 if action=="flee" then s.scene=c.flee or "town"; s.combat=false; G.time(s,15); return true end
 if action=="guard" then
  G.note(s,"Você protege os pontos vitais."); G.retaliate(s,true)
 elseif action=="focus" then
  c.focus=math.min(2,(c.focus or 0)+1); s.mana=clamp(s.mana+4,0,20)
  G.note(s,"Você analisa a guarda inimiga e concentra mana."); G.retaliate(s)
 else
  local a=G.stats(s); local defense=e.defense or 0
  local damage=a+rng(1,6)-math.floor((100-s.energy)/35)
  if action=="heavy" then damage=damage+7; s.energy=clamp(s.energy-8,0,100) end
  if action=="magic" then
   local weapon=s.gear.weapon and W.items[s.gear.weapon]
   damage=s.int+5+(weapon and weapon.magic or 0)+rng(1,6); defense=0; s.mana=s.mana-5
  end
  damage=math.max(1,damage-defense+(c.focus or 0)*4)
  c.focus=0
  if G.intent(s)=="guard" and action~="magic" then damage=math.max(1,math.floor(damage*.45)) end
  c.hp=c.hp-damage; G.note(s,"Você causou "..damage.." de dano.")
  if c.hp<=0 then
   G.gainXP(s,e.xp); s.gold=s.gold+e.gold
   if c.once then s.flags[c.once]=true end
   s.scene=c.win or "victory"; s.combat=false
   G.note(s,"Vitória: "..e.gold.." ouro e "..e.xp.." XP.")
  else G.retaliate(s) end
 end
 G.time(s,5); return true
end
return G
