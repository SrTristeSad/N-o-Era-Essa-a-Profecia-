-- Conteúdo adicional. Cada cena contém texto ou blocos, escolhas e efeitos declarativos.
return function(W)
 local function scene(id,title,text,choices)
  W.scenes[id]={title=title,text=text,choices=choices}
 end
 local function add(id,c) table.insert(W.scenes[id].choices,c) end
 local function blocks(id,b) W.scenes[id].blocks=b; W.scenes[id].text=nil end
 W.people.azura="Azura"; W.people.seraphina="Seraphina"
 W.speakers.azura={name="Azura"}; W.speakers.seraphina={name="Seraphina"}
 W.items.shield={name="Escudo da guarda",slot="offhand",defense=4}
 W.items.coat={name="Casaco de viagem",slot="body",defense=4}
 W.items.staff={name="Cajado rúnico",slot="weapon",attack=3,magic=5}
 W.items.letter={name="Carta da fronteira"}
 W.items.ledger={name="Livro de contas antigo"}
 W.items.seal={name="Selo dos sete reinos"}
 W.enemies.bandit={name="Capitão mercenário",hp=43,attack=9,defense=2,xp=48,gold=18,pattern={"attack","guard","heavy"}}
 W.enemies.sentinel={name="Sentinela de pedra",hp=58,attack=12,defense=4,xp=70,gold=22,pattern={"guard","heavy","attack"}}
 W.enemies.inquisitor={name="Inquisidor de ferro",hp=78,attack=15,defense=3,xp=100,gold=40,pattern={"heavy","attack","guard"}}
 W.enemies.slime.pattern={"attack","heavy"}
 add("town",{label="Consultar o quadro da guilda",to="guild"})
 add("town",{label="Visitar o mercado",to="market"})
 add("town",{label="Ir ao arquivo real",to="archive",minutes=20})
 add("town",{label="Descansar no banco da praça",to="town",minutes=60,energy=10})
 add("castle",{label="Pedir equipamento à comandante",to="armory"})
 add("castle",{label="Ouvir a proposta da rainha",to="crown"})
 add("forest",{label="Seguir as pegadas na trilha",to="road",minutes=30})
 scene("armory","A intendência","Morgana aponta para uma pilha de escudos. O intendente exige três assinaturas, duas testemunhas e uma prova de que você ainda está vivo.",{
  {label="Aceitar o escudo",item="shield",once="shield",to="armory"},
  {label="Pedir um casaco",item="coat",once="coat",to="armory"},
  {label="Voltar",to="castle"}
 })
 scene("crown","O preço da glória","Eleonora abre um mapa. As aldeias próximas à fronteira estão perdendo colheitas. A Igreja culpa os demônios. A rainha precisa de provas antes de enviar o exército.",{
  {label="Investigar a fronteira pela coroa",set={crown_job=true},faction={crown=10},once="crown_job",gold=15,to="road"},
  {label="Recusar a missão por enquanto",to="castle"}
 })
 scene("guild","A guilda dos incompetentes","Uma placa informa que a guilda não se responsabiliza por maldições, amputações ou casamentos acidentais. Há um contrato para escoltar uma caravana e outro para estudar ruínas.",{
  {label="Escoltar a caravana",to="road",set={escort=true},once="escort"},
  {label="Pesquisar ruínas antigas",to="archive"},
  {label="Treinar com os aventureiros (10 ouro)",cost=10,minutes=120,stat={str=1},once="train_str",to="guild"},
  {label="Estudar magia (12 ouro)",cost=12,minutes=120,stat={int=2},once="train_int",item="staff",to="guild"},
  {label="Voltar à praça",to="town"}
 })
 scene("market","O mercado","Os preços sobem à medida que a fronteira fica perigosa. Um comerciante jura que seu pão é tão fresco que ainda está discutindo com o padeiro.",{
  {label="Comprar pão",price=3,item="bread",to="market"},
  {label="Comprar poção",price=8,item="potion",to="market"},
  {label="Comprar casaco",price=15,item="coat",to="market"},
  {label="Voltar",to="town"}
 })
 scene("archive","A biblioteca proibida","O arquivista entrega três documentos. Um registro de impostos, um mapa riscado e uma oração antiga. Alguém arrancou páginas do livro de história oficial.",{
  {label="Estudar o registro de impostos",to="ledger_room",minutes=45},
  {label="Ler a oração antiga",to="clue_room",minutes=30},
  {label="Examinar o mapa",to="map_room",minutes=20},
  {label="Viajar às ruínas",to="ruins",minutes=90},
  {label="Voltar à cidade",to="town"}
 })
 scene("ledger_room","Contabilidade do apocalipse","Os números mostram que o templo recebe ouro de cada expedição militar. Um carregamento secreto saiu da fronteira mil anos atrás. O documento não prova tudo, mas contradiz a versão oficial.",{
  {label="Copiar as contas",item="ledger",set={ledger=true},once="ledger",to="archive"},
  {label="Voltar",to="archive"}
 })
 scene("clue_room","A oração das três portas","A inscrição diz: primeiro a raiz que bebe, depois a chama que ilumina e por fim o vento que leva a palavra. A ordem parece importante.",{
  {label="Registrar a inscrição",set={clue=true},once="clue",to="archive"},
  {label="Voltar",to="archive"}
 })
 scene("map_room","O mapa rasgado","O mapa mostra uma passagem entre as montanhas. Uma nota indica que os refugiados usam essa rota durante a noite.",{
  {label="Memorizar a passagem",set={passage=true},once="passage",to="archive"},
  {label="Voltar",to="archive"}
 })
 scene("road","A estrada da fronteira","Uma carroça está parada. Três mercenários exigem pagamento para liberar a passagem. Uma mercadora esconde uma carta embaixo do assento.",{
  {label="Confrontar o capitão",enemy="bandit",win="road_saved",flee="town",once="bandit"},
  {label="Negociar passagem (8 ouro)",cost=8,to="road_saved",set={road_deal=true}},
  {label="Usar a passagem secreta",requires={passage=true},to="border",minutes=60},
  {label="Voltar",to="town"}
 })
 scene("road_saved","A carta da fronteira","A mercadora agradece. A carta descreve aldeias demoníacas passando fome. A situação é muito diferente da história contada no castelo.",{
  {label="Aceitar a carta",item="letter",set={letter=true},once="letter",faction={guild=10},to="road_saved"},
  {label="Prosseguir à fronteira",to="border",minutes=90},
  {label="Voltar à cidade",to="town"}
 })
 scene("ruins","As ruínas do primeiro reino","Três discos de pedra cercam um portão. A inscrição pede que a ordem seja respeitada. Água, fogo e vento. Uma sentinela vigia o corredor lateral.",{
  {label="Examinar os discos",to="puzzle1"},
  {label="Enfrentar a sentinela",enemy="sentinel",win="vault",flee="archive",once="sentinel"},
  {label="Voltar à biblioteca",to="archive"}
 })
 scene("puzzle1","O primeiro disco","Qual elemento deve ocupar o primeiro lugar? A raiz precisa beber antes de crescer.",{
  {label="Água",to="puzzle2"},
  {label="Fogo",to="puzzle_fail"},
  {label="Vento",to="puzzle_fail"},
  {label="Sair",to="ruins"}
 })
 scene("puzzle2","O segundo disco","O segundo símbolo representa aquilo que ilumina.",{
  {label="Vento",to="puzzle_fail"},
  {label="Fogo",to="puzzle3"},
  {label="Água",to="puzzle_fail"}
 })
 scene("puzzle3","O terceiro disco","O último elemento carrega a palavra para longe.",{
  {label="Fogo",to="puzzle_fail"},
  {label="Água",to="puzzle_fail"},
  {label="Vento",to="vault",set={puzzle_solved=true},xp=50,once="puzzle_reward"}
 })
 scene("puzzle_fail","A resposta errada","Os discos retornam à posição inicial. Elizabeth comenta que até uma espada seria capaz de resolver aquilo.",{
  {label="Tentar novamente",to="puzzle1",minutes=20,energy=-5},
  {label="Voltar",to="ruins"}
 })
 scene("vault","O segredo sob as pedras","O selo dos sete reinos contém a assinatura dos antigos reis. O poder que sustenta as cidades humanas foi retirado das terras demoníacas. A profecia é uma meia verdade.",{
  {label="Levar o selo",item="seal",set={seal=true},once="seal",to="vault"},
  {label="Seguir para a fronteira",to="border",minutes=90},
  {label="Voltar à cidade",to="town"}
 })
 scene("border","Do outro lado","Crianças brincam em uma aldeia demoníaca. Agricultores tentam salvar a colheita. Os soldados não atacam você imediatamente; estão ocupados distribuindo água.",{
  {label="Entregar pão à aldeia",consume="bread",faction={demons=10},once="aid",to="border"},
  {label="Conversar com a emissária",to="demoncourt"},
  {label="Subir a montanha de Azura",to="dragon",minutes=120},
  {label="Retornar a Valdória",to="town",minutes=90}
 })
 scene("dragon","A dragonesa que queria casar","Azura, em forma humanoide, está sentada sobre uma montanha de ouro. Cavaleiros trabalham na cozinha. Ela oferece uma aliança, desde que você não tente roubar seu tesouro.",{
  {label="Propor uma aliança",to="dragon_test"},
  {label="Admirar o tesouro e sair discretamente",to="border"},
  {label="Convidá-la para um encontro",relation={azura=5},once="dragon_date",to="dragon"}
 })
 blocks("dragon",{{text="Azura, em forma humanoide, está sentada sobre uma montanha de ouro. Cavaleiros trabalham na cozinha."},{speaker="azura",text="Veio pedir minha mão ou meu tesouro?"},{speaker="hero",text="Depende. Qual dos dois paga melhor?"},{text="A dragonesa ri e aponta para a mesa."}})
 scene("dragon_test","O problema dos três carregamentos","Azura possui três carroças. Uma leva água, outra comida e a terceira ouro. A aldeia está morrendo de sede, a estrada está bloqueada e só há espaço para uma carroça na passagem segura.",{
  {label="Enviar água primeiro",set={dragon_ally=true},relation={azura=15},once="dragon_ally",to="border"},
  {label="Enviar ouro primeiro",relation={azura=-5},to="dragon"},
  {label="Enviar comida primeiro",to="dragon"}
 })
 scene("demoncourt","A rainha demoníaca","Seraphina recebe você sem levantar do trono. Em vez de pedir sua cabeça, pede que leia um relatório de colheitas. A guerra ameaça os dois lados.",{
  {label="Mostrar a carta",requires={letter=true},faction={demons=15},once="show_letter",to="demoncourt"},
  {label="Mostrar o selo",requires={seal=true},faction={demons=20},once="show_seal",to="demoncourt"},
  {label="Propor uma conferência de paz",requires={seal=true,letter=true},to="council"},
  {label="Jurar apoio a Seraphina",set={demon_path=true},faction={demons=20},once="demon_path",to="war"},
  {label="Voltar à fronteira",to="border"}
 })
 scene("council","O conselho dos sete reinos","A rainha humana, a emissária demoníaca e representantes da guilda se reúnem. A Igreja nega os documentos. Você precisa escolher como apresentar a verdade.",{
  {label="Apresentar as contas e o selo",requires={ledger=true,seal=true},set={public_proof=true},to="peace"},
  {label="Pedir que Azura garanta o acordo",requires={dragon_ally=true},to="peace"},
  {label="Desafiar o inquisidor",enemy="inquisitor",win="peace",flee="town"},
  {label="Abandonar o conselho",to="town"}
 })
 scene("war","A guerra dos sete reinos","O exército demoníaco avança. As tropas humanas defendem a ponte. Seraphina pergunta se você prefere proteger os refugiados ou atacar a fortaleza.",{
  {label="Proteger os refugiados",set={protected=true},to="peace",minutes=180},
  {label="Enfrentar o inquisidor na fortaleza",enemy="inquisitor",win="demon_end",flee="border"},
  {label="Voltar e buscar aliados",to="border"}
 })
 scene("peace","O tratado impossível","A verdade sobre o selo finalmente chega aos dois povos. Um tratado divide a fonte de magia e estabelece rotas de ajuda. Elizabeth protesta: ninguém colocou o nome dela no documento.",{
  {label="Assinar o tratado",set={war_resolved=true,ending="peace"},once="peace_end",gold=50,to="epilogue"}
 })
 scene("demon_end","A vitória de Seraphina","A fortaleza cai e o antigo regime perde o controle da fronteira. Seraphina oferece um cargo na reconstrução. Você ainda pode escolher a vida que deseja.",{
  {label="Aceitar a reconstrução",set={war_resolved=true,ending="demons"},once="demon_end",gold=60,to="epilogue"}
 })
 scene("epilogue","E depois da profecia?","A guerra acabou, mas a vida continua. Há trabalho, dívidas, amizades e um mundo inteiro para explorar.",{
  {label="Viver em Valdória",to="town"},
  {label="Visitar Azura",to="dragon"},
  {label="Voltar à fronteira",to="border"}
 })
end