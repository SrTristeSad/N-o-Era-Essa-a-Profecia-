local G=require("core.game")
local S=require("core.save")
local W=require("data.world")
local P,M=G.puzzles,G.magic
local function clone(s) return assert(S.unpack(S.pack(s))) end
local function act(s,fragment,destination)
 local previous=s.scene
 for i,c in ipairs(assert(W.scenes[previous]).choices) do
  if (not fragment or c.label:find(fragment,1,true)) and (not destination or c.to==destination) and G.available(s,c) then
   assert(G.visible(s,c),previous..": ação executável está oculta")
   assert(G.choose(s,i),previous..": "..c.label); return c
  end
 end
 error(previous..": ação não encontrada/disponível: "..tostring(fragment).." -> "..tostring(destination))
end
local function go(s,destination,fragment) return act(s,fragment,destination) end
local function canGo(s,destination)
 for _,c in ipairs(W.scenes[s.scene].choices) do if c.to==destination and G.available(s,c) then return true end end
 return false
end
local function intro(index)
 local s=G.new("Teste")
 assert(s.gold==0 and next(s.bag)==nil and next(s.gear)==nil)
 assert(G.choose(s,index) and s.gold==0)
 go(s,"debt_4"); assert(s.gear.body=="clothes" and s.bag.bread==1)
 go(s,"debt_5")
 assert(s.bag.sword==1 and s.flags.sword)
 go(s,"debt_6"); go(s,"debt_7"); go(s,"castle")
 assert(s.flags.briefed and s.flags.permit and s.storyRevision==4)
 assert(G.use(s,"sword") and G.stats(s)==11)
 assert(s.gear.body=="clothes")
 return s
end
for i=1,3 do local s=intro(i); assert(s.scene=="castle") end

-- Estrutura e referências de toda a campanha.
local count,words=0,0
for id,scene in pairs(W.scenes) do
 count=count+1
 assert(scene.blocks and #scene.blocks>0,id.." sem narrativa")
 assert(#scene.choices>0,id.." sem saída")
 local function checkBlocks(blocks)
  for _,b in ipairs(blocks) do
   assert(type(b.text)=="string" and #b.text>0,id.." bloco vazio")
   assert(not b.speaker or W.speakers[b.speaker],id.." interlocutor desconhecido")
  end
 end
 checkBlocks(scene.blocks)
 for _,b in ipairs(scene.blocks) do for _ in b.text:gmatch("%S+") do words=words+1 end end
 for _,alt in ipairs(scene.alternatives or {}) do checkBlocks(alt.blocks) end
 if scene.puzzle then assert(P.defs[scene.puzzle],id.." enigma inválido") end
 for _,choice in ipairs(scene.choices) do
  for _,field in ipairs({"to","win","flee"}) do assert(not choice[field] or W.scenes[choice[field]],id.." destino inválido: "..tostring(choice[field])) end
  assert(not choice.enemy or W.enemies[choice.enemy],id.." inimigo desconhecido")
  assert(not choice.item or W.items[choice.item],id.." item desconhecido")
  assert(not choice.consume or W.items[choice.consume],id.." consumo desconhecido")
  assert(not choice.to or choice.to~="epilogue" or id=="after_5" or choice.set and choice.set.war_resolved or choice.requires and choice.requires.war_resolved==true,id.." acesso prematuro ao epílogo")
 end
end
assert(count==160,"Total de cenas: "..count)
local seen,stack={},{"start"}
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
for id in pairs(W.scenes) do assert(seen[id],"Cena inacessível no grafo: "..id) end
print(count.." cenas, "..words.." palavras nas cenas principais; referências válidas.")

-- Resolve todos os seis mecanismos e verifica que a recompensa não pode ser duplicada.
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
local p2=G.new("Peças"); p2.scene="stars_2"
assert(not G.puzzleAction(p2,"tile",1))
assert(G.puzzleAction(p2,"tile",8)); assert(G.puzzleAction(p2,"tile",9))
assert(G.puzzleAction(p2,"check") and p2.scene=="mosaic_open")
local p3=G.new(); p3.scene="chronicle_2"
for _,i in ipairs({1,3,2,4}) do assert(G.puzzleAction(p3,"tile",i)) end
assert(G.puzzleAction(p3,"check") and p3.scene=="chronicle_proof")

-- Caminho principal sem ouro inicial, sem inventar pistas ou alterar flags manualmente.
local s=intro(2)
go(s,"armory"); go(s,"armory","Aceitar o escudo"); go(s,"armory","Aceitar o casaco")
assert(G.use(s,"shield")); assert(G.use(s,"coat")); go(s,"castle")
go(s,"crown")
assert(not canGo(s,"royal_trial"),"Julgamento disponível antes da investigação")
go(s,"town","Investigar por conta própria")
go(s,"archive"); go(s,"ledger_room"); go(s,"archive","Guardar uma cópia")
go(s,"map_room"); go(s,"archive","Copiar a rota")
go(s,"clue_room"); go(s,"archive","Registrar a inscrição")
go(s,"town"); go(s,"road")
go(s,"road_saved","Mostrar a rota")
assert(not canGo(s,"border"),"Travessia sem carta")
go(s,"road_saved","Aceitar a carta")
go(s,"border","Cruzar a serra")
assert(s.flags.letter and s.flags.crossed)
assert(not canGo(s,"demoncourt"))
go(s,"border","Entregar a carta")
go(s,"demoncourt","Pedir audiência")
assert(not canGo(s,"council") and not canGo(s,"war"))
go(s,"seraphina_talk"); go(s,"ruins")
go(s,"puzzle1"); go(s,"puzzle_fail","fogo"); go(s,"puzzle1")
go(s,"puzzle2","água"); go(s,"puzzle3","fogo"); go(s,"vault","vento")
go(s,"vault","Guardar a cópia")
go(s,"source_1"); go(s,"source_3"); go(s,"source_4")
go(s,"source_5","Mostrar o selo")
go(s,"source_2")
local board,def=P.get(s,"conduit")
for i,target in ipairs(puzzles.conduit.solution) do
 local n=0
 while board.tiles[i]~=target and n<4 do assert(G.puzzleAction(s,"tile",i)); n=n+1 end
 assert(board.tiles[i]==target,"Peça sem rotação válida: "..i)
end
assert(P.solved(def,board)); assert(G.puzzleAction(s,"check") and s.scene=="source_6")
go(s,"source_7","Registrar o plano")
assert(s.flags.conduit_solved and s.flags.source_plan and s.flags.source_seen)
assert(s.flags.letter and s.flags.seal and s.flags.heard_seraphina)
local ready=clone(s)
print("Prólogo, cidade, fronteira, audiência, ruínas e reparo concluídos em sequência.")

-- Fim diplomático: fatos sustentados, conduto reparado, tratado e escolha pessoal.
local peace=clone(ready)
go(peace,"council"); go(peace,"deduction"); go(peace,"deduction_fail","todo sacerdote")
go(peace,"deduction"); go(peace,"peace","Demonstrar")
go(peace,"epilogue","Assinar")
assert(peace.flags.war_resolved and peace.flags.ending=="peace")
go(peace,"after_5"); go(peace,"after_7","Atravessar")
assert(peace.flags.life_returned and not canGo(peace,"town"))
act(peace,"Começar uma nova aventura")
assert(peace.scene=="start" and peace.name=="Teste" and not peace.flags.war_resolved)

-- Fim militar: a conquista não substitui o reparo e o novo acordo.
local demon=clone(ready)
go(demon,"border"); go(demon,"demoncourt"); go(demon,"demoncourt","Mostrar a carta"); go(demon,"war")
act(demon,"Ajudar Seraphina a tomar")
assert(demon.combat and demon.combat.id=="inquisitor")
for i=1,4 do
 if demon.combat then assert(G.cast(demon,"bolt",1)) end
end
assert(demon.scene=="demon_end" and demon.flags.final_inquisitor and demon.hp>0)
go(demon,"epilogue","Aceitar o novo governo")
assert(demon.flags.ending=="demons")
go(demon,"border"); go(demon,"demoncourt","Visitar Seraphina")
assert(not canGo(demon,"war") and not canGo(demon,"council"))
assert(G.blocks(demon,W.scenes.demoncourt)~=W.scenes.demoncourt.blocks)

-- Fim da reforma humana: precisa de prova adicional e testemunho.
local crown=clone(ready)
go(crown,"castle"); go(crown,"crown"); go(crown,"town","Aceitar a investigação oficial"); go(crown,"rumors"); go(crown,"witness")
go(crown,"town","Pedir uma cópia"); go(crown,"archive")
go(crown,"chronicle_1"); go(crown,"chronicle_2")
for _,i in ipairs({1,3,2,4}) do assert(G.puzzleAction(crown,"tile",i)) end
assert(G.puzzleAction(crown,"check") and crown.scene=="chronicle_proof")
go(crown,"chronicle_5","Certificar"); go(crown,"chronicle_6")
go(crown,"chronicle_7"); go(crown,"crown")
go(crown,"royal_trial"); go(crown,"royal_reform","Apresentar a testemunha")
go(crown,"epilogue","Concluir a reforma")
assert(crown.flags.ending=="crown" and crown.flags.trial_proved)
print("Três desfechos distintos alcançados por escolhas reais; retorno ao mundo original testado.")

-- Encontros pessoais: escolhas voluntárias, relação persistente, amizade e retorno.
local lil=intro(1)
go(lil,"town"); go(lil,"tavern"); go(lil,"tavern_talk","Jantar")
go(lil,"lilith_evening","Convidá-la")
local friend=clone(lil)
go(friend,"tavern","manter a amizade")
assert(friend.flags.lilith_friend and not friend.flags.romance_lilith and not canGo(friend,"lilith_evening"))
go(lil,"tavern","ir devagar")
assert(lil.flags.lilith_slow and not lil.flags.romance_lilith)
go(lil,"lilith_evening")
assert(G.blocks(lil,W.scenes.lilith_evening)~=W.scenes.lilith_evening.blocks)
local rel=lil.relations.lilith or 0
go(lil,"lilith_kiss","Beijá-la")
assert(lil.flags.romance_lilith and lil.relations.lilith==rel+5)
go(lil,"tavern"); assert(not canGo(lil,"lilith_evening"))
assert(clone(lil).flags.romance_lilith)

local mo=intro(1)
go(mo,"armory"); go(mo,"arena_1"); go(mo,"arena_2"); go(mo,"arena_4")
act(mo,"Aceitar o duelo")
while mo.combat do assert(G.fight(mo,"attack",function() return 6 end)) end
assert(mo.scene=="arena_6")
go(mo,"arena_7","Receber o prêmio"); go(mo,"guild"); go(mo,"town"); go(mo,"castle"); go(mo,"armory")
go(mo,"morgana_evening")
go(mo,"morgana_kiss"); assert(mo.flags.romance_morgana)
go(mo,"armory"); assert(not canGo(mo,"morgana_evening"))

local az=clone(ready)
go(az,"border"); go(az,"dragon"); go(az,"stars_5","Convidá-la")
go(az,"azura_evening","Convidá-la")
go(az,"azura_kiss","Aceitar o convite")
go(az,"dragon"); assert(az.flags.romance_azura and not canGo(az,"azura_evening"))

local el=clone(crown)
go(el,"town"); go(el,"castle"); go(el,"crown")
go(el,"eleonora_evening"); go(el,"eleonora_kiss")
assert(el.flags.romance_eleonora and el.flags.ending=="crown")

local se=clone(demon)
assert(se.scene=="demoncourt" and se.flags.letter_shown)
go(se,"seraphina_evening"); go(se,"seraphina_kiss")
assert(se.flags.romance_seraphina and se.flags.ending=="demons")
go(se,"demoncourt"); assert(not canGo(se,"seraphina_evening"))
print("Cinco encontros pessoais alcançados; amizade, retorno e persistência verificados.")


-- Continuidade literária: a cena reage ao caminho usado e não repete eventos.
local function containsText(state,fragment)
 for _,block in ipairs(G.blocks(state,W.scenes[state.scene])) do
  if block.text:find(fragment,1,true) then return true end
 end
 return false
end
local visitor=intro(2)
go(visitor,"town"); go(visitor,"tavern")
assert(not visitor.flags.tavern_known and containsText(visitor,"Cara nova"))
go(visitor,"town"); go(visitor,"tavern")
assert(visitor.flags.tavern_known and not containsText(visitor,"Cara nova"))
assert(containsText(visitor,"Voltou."))
go(visitor,"ghost_1"); go(visitor,"ghost_3","Perguntar")
assert(containsText(visitor,"Lilith sobe com você"))
go(visitor,"ghost_5","Procurar")
go(visitor,"ghost_6","Devolver")
go(visitor,"ghost_7","Encerrar a visita")
assert(visitor.flags.ghost_done and not visitor.flags.engineer_note and not visitor.flags.ghost_reward)
go(visitor,"tavern")
assert(not canGo(visitor,"ghost_1"))
assert(containsText(visitor,"quarto sete"))
local other=intro(3)
go(other,"town"); go(other,"tavern"); go(other,"ghost_1"); go(other,"ghost_2")
go(other,"ghost_3","Levar o caderno")
assert(other.flags.ghost_recipe and containsText(other,"caderno que você trouxe"))
local returned=clone(ready)
returned.scene="border"; assert(containsText(returned,"Mostrei sua carta"))
returned.scene="source_4"; assert(containsText(returned,"reconhece a autorização"))
local completed=clone(demon)
completed.scene="border"
assert(not containsText(completed,"Mostrei sua carta"))
local farewell=clone(crown); go(farewell,"after_5"); go(farewell,"after_7","Atravessar")
assert(containsText(farewell,"a deixa sobre a mesa") and #W.scenes.after_7.variants==0)
assert(not canGo(farewell,"town"))
assert(clone(visitor).flags.tavern_known and clone(visitor).flags.ghost_done)
print("Continuidade: revisitas, dois caminhos do quarto sete, portal e consequências persistentes verificados.")

-- Economia, progressão, combate, ritmo e persistência.
local sim=G.new("Simulação"); local world=G.simulation.ensure(sim)
local before=world.threat
sim.flags.tavern_owner=true
G.time(sim,1440)
assert(world.day==2 and world.threat==before+5 and world.tavernProfit>0)
local threat=world.threat
sim.flags.war_resolved=true
G.time(sim,1440)
assert(world.threat<threat)
sim.scene="tavern_profit"
local profit=world.tavernProfit
act(sim,"Retirar")
assert(sim.gold==profit and world.tavernProfit==0)
assert(clone(sim).world.day==world.day and clone(sim).name=="Simulação")
assert(not S.unpack("broken"))
local battle=intro(1); battle.scene="forest"; act(battle,"Afastar o slime")
while battle.combat do assert(G.fight(battle,"attack",function() return 6 end)) end
assert(battle.scene=="victory" and battle.flags.slime_cleared)
local t=G.new("Tático"); t.scene="road"; act(t,"Confrontar")
assert(G.intent(t)=="attack"); local hp=t.hp
assert(G.fight(t,"guard") and hp-t.hp<=3 and G.intent(t)=="guard")
local mana=t.mana
assert(G.cast(t,"bolt",.7) and t.mana==mana-5 and G.intent(t)=="heavy")
assert(G.fight(t,"flee") and not t.flags.bandit and t.scene=="town")
local training=G.new("Treino"); training.scene="arena_4"; act(training,"Aceitar o duelo")
training.hp=1; assert(G.fight(training,"guard"))
assert(training.hp==1 and not training.combat and training.scene=="guild")
local ritual=M.new("bolt",6,function() return 5 end)
for i=1,#ritual.notes do local n=M.current(ritual); M.update(ritual,n.at-ritual.time); assert(M.tap(ritual,n.x,n.y)) end
assert(ritual.done and ritual.perfect==4 and M.result(ritual)==1)
local miss=M.new("bolt",6); M.update(miss,100)
assert(miss.done and miss.miss==4 and M.result(miss)==0)
local mage=G.new(); mage.scene="forest"; act(mage,"Afastar o slime")
local enemyHP=mage.combat.hp; local mana0=mage.mana
assert(G.cast(mage,"bolt",0) and mage.combat.hp==enemyHP and mage.mana==mana0-5)
assert(not G.cast(mage,"flame",1)); assert(G.cast(mage,"bolt",1))
assert(not mage.combat or mage.combat.hp<enemyHP)
print("Simulação, saves, seis enigmas, combate e magia: testes concluídos.")
