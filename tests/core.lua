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
assert(count>=150)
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
assert(G.cast(t,"bolt",.7) and t.mana==mana-5)
assert(G.intent(t)=="heavy")
assert(G.fight(t,"flee") and not t.flags.bandit and t.scene=="town")
local restored=S.unpack(S.pack(sim))
assert(restored.world.day==sim.world.day and restored.name=="Teste")
print(count.." cenas verificadas; simulação, enigmas e combate OK")

-- Testes dos seis tabuleiros e dos efeitos de magia.
local P,M=G.puzzles,G.magic
local puzzles={
 cargo={scene="cargo_2",solution={1,2,1,1,2}},
 relief={scene="relief_2",solution={2,2,2,1,2,1}},
 conduit={scene="source_2",solution={10,10,12,6,10,9,3,10,10}},
 mosaic={scene="stars_2",solution={1,2,3,4,5,6,7,8,0}},
 chronicle={scene="chronicle_2",solution={"Tratado","Retirada","Escassez","Mobilização"}},
 seals={scene="temple_2",solution={"Chave","Sol","Lua","Coroa"}}
}
for id,case in pairs(puzzles) do
 local state=G.new("Teste"); state.scene=case.scene
 local board,def=P.get(state,id)
 assert(W.scenes[def.win] and W.scenes[state.scene].puzzle==id)
 assert(not P.solved(def,board),id.." começa resolvido")
 local ok,solved=G.puzzleAction(state,"check")
 assert(ok and not solved and state.scene==case.scene)
 board.tiles=case.solution
 assert(P.solved(def,board),id.." sem solução")
 assert(G.puzzleAction(state,"check"))
 assert(state.scene==def.win and state.flags[def.flag])
 local xp,level=state.xp,state.level
 state.scene=case.scene
 assert(G.puzzleAction(state,"check") and xp==state.xp and level==state.level)
end
-- Ações reais nas peças, não apenas injeção da solução.
local p2=G.new("Peças"); p2.scene="stars_2"
assert(not G.puzzleAction(p2,"tile",1))
assert(G.puzzleAction(p2,"tile",8))
assert(G.puzzleAction(p2,"tile",9))
assert(G.puzzleAction(p2,"check") and p2.scene=="mosaic_open")
local p3=G.new(); p3.scene="chronicle_2"
assert(G.puzzleAction(p3,"tile",1)); assert(G.puzzleAction(p3,"tile",3))
assert(G.puzzleAction(p3,"tile",2)); assert(G.puzzleAction(p3,"tile",4))
assert(G.puzzleAction(p3,"check") and p3.scene=="chronicle_proof")
local m=M.new("bolt",6,function() return 5 end)
for i=1,#m.notes do local n=M.current(m); M.update(m,n.at-m.time); assert(M.tap(m,n.x,n.y)) end
assert(m.done and m.perfect==4 and M.result(m)==1)
local miss=M.new("bolt",6); M.update(miss,100)
assert(miss.done and miss.miss==4 and M.result(miss)==0)
local mage=G.new(); mage.scene="forest"; assert(G.choose(mage,1))
local eHp=mage.combat.hp; local oldMana=mage.mana
assert(G.cast(mage,"bolt",0) and mage.combat.hp==eHp and mage.mana==oldMana-5)
assert(not G.cast(mage,"flame",1))
assert(G.cast(mage,"bolt",1))
assert(not mage.combat or mage.combat.hp<eHp)
-- Grafo narrativo: todas as cenas devem ser acessíveis pelo grafo,
-- ignorando condições de jogo para a checagem estrutural.
local seen={}; local stack={"start"}
while #stack>0 do
 local id=table.remove(stack)
 if not seen[id] then
  seen[id]=true; local scene=assert(W.scenes[id])
  if scene.puzzle then stack[#stack+1]=P.defs[scene.puzzle].win end
  for _,choice in ipairs(scene.choices) do
   for _,k in ipairs({"to","win","flee"}) do if choice[k] then stack[#stack+1]=choice[k] end end
   if choice.enemy and not choice.win then stack[#stack+1]="victory" end
  end
 end
end
for id in pairs(W.scenes) do assert(seen[id],"Cena inacessível: "..id) end
print("150 cenas; seis tabuleiros, magia, navegação e saves: testes concluídos.")
