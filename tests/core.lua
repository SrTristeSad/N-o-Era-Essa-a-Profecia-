local G=require("core.game")
local S=require("core.save")
local s=G.new()
assert(G.choose(s,1) and s.gold==20)
assert(G.choose(s,1) and s.bag.sword==1)
assert(not G.choose(s,1))
assert(G.use(s,"sword") and s.gear.weapon=="sword")
assert(G.stats(s)==11)
assert(G.use(s,"clothes"))
assert(G.choose(s,2))
assert(G.choose(s,2) and s.gold==17)
assert(G.use(s,"bread"))
assert(G.choose(s,6))
assert(G.choose(s,1))
while s.combat do assert(G.fight(s,"attack",function() return 6 end)) end
assert(s.scene=="victory" and s.xp==30)
local copy=S.unpack(S.pack(s))
assert(copy.gold==s.gold and copy.gear.weapon=="sword")
assert(not S.unpack("broken"))
print("Core tests OK")
-- Todas as transições e referências devem existir.
local W=require("data.world")
local count=0
for id,scene in pairs(W.scenes) do
 count=count+1
 assert(scene.text or scene.blocks,id.." sem narrativa")
 for _,b in ipairs(scene.blocks or {}) do
  assert(not b.speaker or W.speakers[b.speaker],id.." interlocutor desconhecido")
 end
 for _,choice in ipairs(scene.choices) do
  for _,field in ipairs({"to","win","flee"}) do
   assert(not choice[field] or W.scenes[choice[field]],id.." destino inválido")
  end
  assert(not choice.enemy or W.enemies[choice.enemy],id.." inimigo desconhecido")
  assert(not choice.item or W.items[choice.item],id.." item desconhecido")
 end
end
assert(count>=30)
local sim=G.new("Teste")
G.simulation.ensure(sim)
sim.flags.tavern_owner=true
G.time(sim,1440)
assert(sim.world.day==2 and sim.world.threat==5 and sim.world.tavernProfit>0)
local before=sim.world.threat
sim.flags.war_resolved=true
G.time(sim,1440)
assert(sim.world.threat==before)
sim.scene="tavern_profit"
local profit=sim.world.tavernProfit
assert(G.choose(sim,1) and sim.gold==profit and sim.world.tavernProfit==0)
local p=G.new("Investigador")
p.scene="puzzle1"
assert(G.choose(p,2) and p.scene=="puzzle_fail")
assert(G.choose(p,1) and p.scene=="puzzle1")
assert(G.choose(p,1) and p.scene=="puzzle2")
assert(G.choose(p,2) and p.scene=="puzzle3")
assert(G.choose(p,3) and p.scene=="vault" and p.flags.puzzle_solved)
local xp,level=p.xp,p.level
p.scene="puzzle3"
assert(G.choose(p,3) and p.xp==xp and p.level==level)
local t=G.new("Tático")
t.scene="road"
assert(G.choose(t,1))
assert(t.combat.id=="bandit" and G.intent(t)=="attack")
local hp=t.hp
assert(G.fight(t,"guard") and hp-t.hp<=3)
assert(G.intent(t)=="guard")
local mana=t.mana
assert(G.fight(t,"magic",function() return 6 end) and t.mana==mana-5)
assert(G.intent(t)=="heavy")
assert(G.fight(t,"flee") and not t.flags.bandit and t.scene=="town")
local restored=S.unpack(S.pack(sim))
assert(restored.world.day==sim.world.day and restored.name=="Teste")
print(count.." cenas verificadas; simulação, enigmas e combate OK")
