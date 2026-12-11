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
  {label="Traduzir as notas em runas",minInt=8,set={clue=true},xp=15,xpOnce="runes_reward",once="runes",to="clue_room",minutes=20},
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
 scene("puzzle1","O primeiro disco","Qual elemento deve ocupar o primeiro lugar? As três marcas estão gastas. A oração do arquivo talvez ajude.",{
  {label="Água",to="puzzle2"},
  {label="Fogo",to="puzzle_fail"},
  {label="Vento",to="puzzle_fail"},
  {label="Sair",to="ruins"}
 })
 scene("puzzle2","O segundo disco","O primeiro disco encaixou. O segundo possui os mesmos três símbolos, sem qualquer indicação da ordem.",{
  {label="Vento",to="puzzle_fail"},
  {label="Fogo",to="puzzle3"},
  {label="Água",to="puzzle_fail"}
 })
 scene("puzzle3","O terceiro disco","O mecanismo vibra. Falta o último símbolo. Uma resposta errada reinicia toda a sequência.",{
  {label="Fogo",to="puzzle_fail"},
  {label="Água",to="puzzle_fail"},
  {label="Vento",to="vault",set={puzzle_solved=true},xpOnce="puzzle_reward",xp=50}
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
  {label="Apresentar as contas e o selo",requires={ledger=true,seal=true},to="deduction"},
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
 -- Caminhos de investigação, vida cotidiana e estratégia.
 add("town",{label="Visitar a taverna de Lilith",to="tavern"})
 add("town",{label="Ler os avisos da praça",to="rumors"})
 add("crown",{label="Apresentar as provas à rainha",requires={seal=true,ledger=true},to="royal_trial"})
 add("border",{label="Ajudar a organizar a defesa",to="strategy"})
 add("demoncourt",{label="Conversar em particular com Seraphina",to="seraphina_talk"})
 add("epilogue",{label="Investir na taverna (50 ouro)",cost=50,once="tavern_share",set={tavern_owner=true},to="tavern_end"})
 scene("rumors","As notícias correm mais que os cavalos","Um mensageiro chega à praça. Antes que consiga abrir a boca, três comerciantes já estão vendendo versões diferentes da notícia. Um deles garante que a rainha demoníaca possui sete cabeças. Outro afirma que ela coleciona maridos. Elizabeth acha a segunda versão mais interessante.",{
  {label="Perguntar sobre as aldeias",to="road"},
  {label="Investigar o mensageiro",to="witness"},
  {label="Voltar",to="town"}
 })
 scene("witness","Uma testemunha inconveniente","O mensageiro admite que recebeu ordens para alterar relatórios da fronteira. Ele não sabe quem escreveu a ordem, mas reconhece o selo do templo. Se falar publicamente, perderá o emprego. Você pode ajudá-lo sem exigir que se torne um mártir.",{
  {label="Prometer proteção",set={witness=true},faction={guild=5},once="witness",to="town"},
  {label="Não envolvê-lo",to="town"}
 })
 scene("tavern","O Chifre Dourado","Lilith passa um pano sobre o balcão. Há uma mesa torta, duas velas e um aviso proibindo aventureiros de testar magias dentro do estabelecimento. A dona da taverna explica que o maior perigo de Valdória não são os monstros: é a taxa de licença comercial.",{
  {label="Servir mesas por uma noite (+18 ouro)",period="Noite",gold=18,minutes=240,energy=-20,to="tavern"},
  {label="Esperar até o próximo horário (1 hora)",minutes=60,to="tavern"},
  {label="Jantar com Lilith (6 ouro)",cost=6,relation={lilith=3},minutes=60,food=25,to="tavern_talk"},
  {label="Investir na taverna (50 ouro)",cost=50,once="tavern_share",set={tavern_owner=true},to="tavern_end"},
  {label="Consultar os lucros",requires={tavern_owner=true},to="tavern_profit"},
  {label="Voltar à praça",to="town"}
 })
 scene("tavern_talk","Uma noite sem profecias","Pela primeira vez desde a invocação, ninguém exige que você salve o mundo. Lilith conta que sonhava abrir um restaurante antes de a guerra destruir sua cidade. Você descobre que ela coleciona receitas e tem uma fraqueza por pessoas que pagam as próprias contas.",{
  {label="Propor outro encontro",relation={lilith=2},once="lilith_date",to="tavern"},
  {label="Oferecer ajuda com o negócio",to="tavern"},
  {label="Despedir-se",to="town"}
 })
 scene("tavern_end","O sócio do Chifre Dourado","Lilith entrega um contrato. A última cláusula proíbe que você use o título de herói para deixar de lavar pratos. Você agora possui uma participação na taverna. Mesmo que abandone a profecia, pode trabalhar e receber sua parte dos lucros.",{
  {label="Voltar ao balcão",to="tavern"},
  {label="Continuar a aventura",to="town"}
 })
 scene("tavern_profit","O livro-caixa","Lilith mostra as contas. A taverna gera renda diariamente; durante a guerra, os custos sobem. O dinheiro não aparece por magia, mesmo que o contador seja um mago.",{
  {label="Retirar os lucros acumulados",collect=true,to="tavern"},
  {label="Voltar",to="tavern"}
 })
 scene("royal_trial","O julgamento da coroa","Eleonora examina o selo enquanto os nobres protestam. A rainha não aceita entregar a fonte de magia sem um plano que proteja sua população. Morgana bloqueia a saída quando o inquisidor tenta fugir. O reino inteiro aguarda uma decisão.",{
  {label="Convocar a testemunha",requires={witness=true},to="royal_reform"},
  {label="Apresentar um plano de divisão da fonte",requires={letter=true},to="council"},
  {label="Deter o inquisidor",enemy="inquisitor",win="royal_reform",flee="castle"},
  {label="Adiar a decisão",to="castle"}
 })
 scene("royal_reform","Uma coroa sem mentiras","A rainha reconhece o crime dos antigos reis. Os conselheiros mais radicais pedem sua abdicação, mas Morgana convence a guarda a proteger a população. Você precisa escolher entre transformar o reino ou sair antes que comecem a lhe oferecer cargos públicos.",{
  {label="Aceitar o cargo de conselheiro",set={war_resolved=true,ending="crown"},once="crown_end",gold=55,to="epilogue"},
  {label="Propor um tratado com Seraphina",requires={letter=true},to="council"},
  {label="Deixar a política",to="town"}
 })
 scene("seraphina_talk","Uma rainha cansada","Seraphina tira a coroa e a coloca sobre a mesa. Pela primeira vez, parece apenas uma pessoa que não dorme direito há semanas. Ela pergunta se um herói pode escolher não ser herói. Elizabeth permanece estranhamente silenciosa.",{
  {label="Dizer que ninguém precisa carregar tudo sozinho",relation={seraphina=5},once="seraphina_trust",to="demoncourt"},
  {label="Perguntar sobre a fonte de magia",to="vault"},
  {label="Voltar ao conselho",to="demoncourt"}
 })
 scene("strategy","A defesa da fronteira","A aldeia tem três problemas: uma ponte vulnerável, uma reserva de água quase vazia e refugiados chegando. Só há tempo para organizar uma prioridade antes de escurecer. Os batedores avistaram soldados na estrada.",{
  {label="Fortificar a ponte",set={bridge=true},once="bridge",minutes=120,to="strategy_report"},
  {label="Distribuir água e organizar a evacuação",set={evac=true},once="evac",minutes=90,to="strategy_report"},
  {label="Pedir ajuda a Azura",requires={dragon_ally=true},set={air_support=true},once="air_support",to="strategy_report"},
  {label="Retornar à aldeia",to="border"}
 })
 scene("strategy_report","O relatório dos batedores","A noite cai. A próxima decisão determinará se a aldeia terá condições de resistir. Não é possível proteger todas as rotas com os mesmos soldados. Uma patrulha pode atrasar o inimigo enquanto os civis atravessam a passagem.",{
  {label="Organizar retirada pela passagem",requires={evac=true,passage=true},set={protected=true},faction={demons=15},once="safe_retreat",to="border"},
  {label="Defender a ponte com a guarda",requires={bridge=true},enemy="bandit",win="strategy_win",flee="border",once="bridge_battle"},
  {label="Evacuar com cobertura de Azura",requires={air_support=true},set={protected=true},faction={demons=15},once="air_evac",to="border"},
  {label="Voltar para reorganizar o plano",to="strategy"}
 })
 scene("strategy_win","A ponte continua de pé","A guarda repele os mercenários. Os refugiados atravessam a ponte sob escolta. O comandante agradece, mas explica que a vitória só compra tempo; a guerra não terminará sem uma decisão política.",{
  {label="Receber o reconhecimento",set={protected=true},faction={demons=10},once="bridge_reward",to="border"}
 })
 scene("deduction","A contradição dos documentos","O inquisidor garante que a fonte de magia foi entregue voluntariamente. O selo registra a retirada da fonte; as contas registram o pagamento de expedições; a carta relata a escassez atual. Qual conclusão pode ser sustentada por essas provas, sem inventar fatos?",{
  {label="A retirada precedeu a crise e a Igreja lucrou com as expedições",requires={ledger=true,seal=true,letter=true},set={public_proof=true},xp=35,xpOnce="deduction_reward",to="peace"},
  {label="Todos os sacerdotes participaram pessoalmente do roubo",to="deduction_fail"},
  {label="Os demônios nunca cometeram nenhum crime",to="deduction_fail"},
  {label="Voltar ao conselho",to="council"}
 })
 scene("deduction_fail","Uma acusação sem prova","O inquisidor exige a documentação que sustentaria sua afirmação. Os representantes do conselho não aceitam uma conclusão que vai além das evidências.",{
  {label="Reexaminar os documentos",to="deduction",minutes=20},
  {label="Voltar ao conselho",to="council"}
 })
 -- A segunda passagem pelo enigma deve continuar possível sem repetir a recompensa.
 add("strategy_win",{label="Voltar à aldeia",to="border"})
 add("peace",{label="Voltar ao mundo",requires={war_resolved=true},to="epilogue"})
 add("demon_end",{label="Voltar ao mundo",requires={war_resolved=true},to="epilogue"})
end
