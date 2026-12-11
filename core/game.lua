local W=require("data.world")
local G={}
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
 s.minutes=s.minutes+n
 s.food=clamp(s.food-n/45,0,100)
 s.energy=clamp(s.energy-n/60,0,100)
 if s.food==0 then s.hp=clamp(s.hp-n/60,0,s.maxhp) end
end
function G.available(s,c)
 return s.hp>0 and not s.combat and s.gold>=(c.cost or 0) and (not c.once or not s.flags[c.once])
end
function G.choose(s,index)
 local c=W.scenes[s.scene].choices[index]
 if not c or not G.available(s,c) then return false end
 s.gold=s.gold+(c.gold or 0)-(c.cost or 0)
 if c.item then G.add(s,c.item); G.note(s,"Recebeu: "..W.items[c.item].name) end
 if c.once then s.flags[c.once]=true end
 for id,v in pairs(c.relation or {}) do s.relations[id]=clamp((s.relations[id] or 0)+v,-100,100) end
 G.time(s,c.minutes or 5)
 s.energy=clamp(s.energy+(c.energy or 0),0,100)
 if c.rest then s.energy=100; s.hp=clamp(s.hp+30,0,s.maxhp); s.mana=20 end
 if c.to then s.scene=c.to end
 if c.enemy and s.hp>0 then s.combat={id=c.enemy,hp=W.enemies[c.enemy].hp} end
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
 if s.combat then G.retaliate(s) end
 return true
end
function G.unequip(s,slot)
 if s.combat or not s.gear[slot] then return false end
 G.add(s,s.gear[slot]); s.gear[slot]=nil; return true
end
function G.retaliate(s)
 local _,d=G.stats(s); local e=W.enemies[s.combat.id]
 local damage=math.max(1,e.attack-d)
 s.hp=clamp(s.hp-damage,0,s.maxhp); G.note(s,"Dano recebido: "..damage)
end
function G.fight(s,action,rng)
 if not s.combat or s.hp<=0 then return false end
 rng=rng or math.random
 if action=="flee" then s.combat=false; s.scene="town"; G.time(s,15); return true end
 if action~="attack" then return false end
 local a=G.stats(s); local damage=math.max(1,a+rng(1,6)-math.floor((100-s.energy)/35))
 s.combat.hp=s.combat.hp-damage; G.note(s,"Dano causado: "..damage)
 if s.combat.hp<=0 then
  local e=W.enemies[s.combat.id]; s.xp=s.xp+e.xp; s.gold=s.gold+e.gold
  while s.xp>=s.level*50 do s.xp=s.xp-s.level*50; s.level=s.level+1; s.str=s.str+1; s.maxhp=s.maxhp+10; s.hp=clamp(s.hp+10,0,s.maxhp) end
  s.combat=false; s.scene="victory"
 else G.retaliate(s) end
 G.time(s,5); return true
end
return G