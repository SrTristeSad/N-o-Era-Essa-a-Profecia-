-- Campanha reescrita: prólogo, investigação, crise, escolha e consequência.
return function(W)
 local H=require("data.story_builder")(W)
 local S,C,A,V=H.S,H.C,H.A,H.V
 local live={war_resolved=false}
 local brief={briefed=true}
 local crossed={crossed=true}
 local truth={letter=true,seal=true,heard_seraphina=true}
 local final={letter=true,seal=true,heard_seraphina=true,source_seen=true,war_resolved=false}
 S("start","Prólogo: O chão frio",{
  "O primeiro som é um estalo, seguido de um zumbido tão alto que você leva as mãos aos ouvidos. Quando abre os olhos, encontra o chão a poucos centímetros do rosto. A pedra está gelada. Não é o chão do seu quarto.",
  "Você se senta depressa. Dezenas de velas iluminam uma sala enorme. Homens e mulheres vestidos com túnicas estão parados em volta de um círculo desenhado no mármore. Um deles segura um livro aberto. Outro se afasta, assustado.",
  {"hero","Onde eu tô?"},
  "Ninguém responde de imediato. Você procura o celular por instinto. Só então percebe que está de cueca. Encolhe as pernas, tenta cobrir o corpo e olha para a porta. Dois homens armados estão diante dela.",
  {"mage","Majestade... alguma coisa está errada."},
  "Uma mulher com uma coroa desce os degraus do trono. A cavaleira ao lado dela leva a mão ao punho da espada quando você tenta se levantar.",
  {"eleonora","Morgana. Abaixe a arma. Está assustado."},
  "Você sente uma ardência no pulso. Um desenho luminoso aparece sob a pele. Esfrega o braço, mas a luz não desaparece. O coração bate ainda mais rápido.",
  {"hero","O que vocês fizeram comigo?"}
 },{
  C("Perguntar onde estou","debt_1",{set={intro_deal=true},relation={eleonora=1}}),
  C("Mandar que se afastem","debt_2",{set={intro_question=true}}),
  C("Tentar sair da sala","debt_3",{set={intro_refuse=true},relation={morgana=1}})
 })
 S("castle","O castelo de Valdória",{
  "O vento atravessa as janelas altas do corredor. Entre duas colunas, a cidade se estende abaixo do castelo: casas de telhados vermelhos, moinhos e canais por onde corre uma água de brilho azulado.",
  "Morgana está no pátio, discutindo com um armeiro. Mais adiante, um criado leva uma pilha de papéis à sala de Eleonora. Da antiga câmara de invocação, chega o ruído de vidro quebrando.",
  {"mage","Não! Esse era o único frasco que ainda funcionava!"}
 },{
  C("Entrar na câmara da espada","debt_4",{requires={sword=false}}),
  C("Falar com a rainha sobre a crise","crown"),
  C("Pedir equipamento à guarda","armory"),
  C("Ir à cidade","town",{minutes=30}),
  C("Visitar o mago para estudar magia","mirror_1",{requires={briefed=true}}),
  C("Voltar à câmara de invocação","debt_6")
 })
 V("castle",{sword=true},"Elizabeth vibra na bainha, impaciente com a quantidade de escadas que a realeza considera necessária.")
 V("castle",{war_resolved=true},"As sentinelas já não recebem ordens de marcha. O salão foi transformado em centro de reconstrução.")
 S("town","Valdória — A cidade abaixo do castelo",{
  "Descendo a ladeira, você quase é atropelado por uma carroça. O cocheiro grita alguma coisa sobre estrangeiros enquanto duas galinhas fogem debaixo das rodas.",
  "Na praça, o cheiro de pão quente se mistura ao de esterco. Um menino acende a lâmpada de uma banca encostando uma pequena pedra azul no suporte. Perto da fonte, duas mulheres discutem o preço da farinha.",
  {"merchant","Ontem custava duas moedas!"},
  "Um guarda bate a lança contra o chão. A discussão termina, mas uma das mulheres recolhe o cesto sem comprar nada."
 },{
  C("Visitar o Chifre Dourado","tavern"),
  C("Consultar a guilda de aventureiros","guild"),
  C("Comprar suprimentos","market"),
  C("Ouvir os rumores na praça","rumors"),
  C("Investigar o canal e a floresta","forest",{minutes=30}),
  C("Consultar o arquivo real","archive",{requires={permit=true}}),
  C("Seguir para a estrada da fronteira","road",{requires={road_tip=true},minutes=60}),
  C("Voltar ao castelo","castle",{minutes=30})
 })
 S("talk","O mapa de Lilith",{
  "Lilith espera o último carregador sair da taverna. Então fecha a porta e abre um mapa sobre o balcão. Com a unha, risca uma estrada que termina perto da serra.",
  {"lilith","Aqui era a minha casa. Pelo mapa do palácio, não existe mais."},
  {"hero","O que aconteceu?"},
  {"lilith","Fecharam a passagem. Depois começaram a dizer que quem vinha de lá era um invasor."},
  "Ela tira debaixo do balcão uma segunda folha, cheia de correções feitas à mão.",
  {"lilith","Tem uma mercadora que ainda tenta atravessar. Se encontrar a mulher, pergunte se chegou alguma notícia do norte."}
 },{
  C("Pedir a rota e prometer investigar","town",{set={road_tip=true,lilith_map=true},once="lilith_map",relation={lilith=3}}),
  C("Agradecer e voltar ao salão","tavern")
 })
 S("forest","O canal exterior",{
  "A água do canal passa por baixo de uma ponte baixa. Um homem de botas enlameadas tenta desentupir a comporta com uma vara.",
  "Algo puxa a vara para dentro da água. O homem solta um palavrão e cai sentado. Uma massa transparente, do tamanho de um cachorro, se arrasta para fora da vala. Dentro dela pulsa uma pedra azul.",
  {"keeper","Lá se vai a minha terceira vassoura!"},
  "A criatura estufa o corpo quando sente a água tocar suas bordas."
 },{
  {label="Afastar o slime em combate",enemy="slime",win="victory",flee="town",once="slime_cleared"},
  C("Desviar a água por uma comporta","victory",{requires={slime_cleared=false},set={slime_cleared=true},xp=20,xpOnce="slime_bypass",minutes=30}),
  C("Voltar à praça","town")
 })
 S("victory","O cristal no fundo da vala",{
  "A criatura desaparece entre as raízes. Na lama, resta uma pedra azul que o ajudante recolhe com a ponta da bota.",
  {"keeper","Olha só. Eu conheço essa marca."},
  "Ele limpa a pedra na manga e aponta uma pequena inscrição.",
  {"keeper","Estação da serra. Essas coisas chegam nas carroças do norte. Ultimamente, chegam quebradas."},
  "O homem procura algumas moedas na bolsa e estende a mão. Atrás dele, a roda do moinho volta a girar."
 },{
  C("Receber a gratificação do moinho","town",{gold=8,once="mill_reward",set={road_tip=true,canal_clue=true}}),
  C("Registrar a origem do cristal","town",{set={road_tip=true,canal_clue=true},xp=10,xpOnce="mill_reward"}),
  C("Retornar ao bairro","town",{set={road_tip=true,canal_clue=true}})
 })
 S("armory","A intendência de Morgana",{
  "Morgana abre uma porta de madeira. Fileiras de escudos, lanças e casacos ocupam a sala. O armeiro ergue uma peça enorme em sua direção; ela manda que pegue outra.",
  {"morgana","Essa pesa metade de você."},
  "Ela experimenta as correias de um escudo gasto e examina uma costura no casaco.",
  {"morgana","Não são bonitos, mas prefiro vê-lo voltar com um arranhão do que mandar recolher o que sobrou."}
 },{
  C("Aceitar o escudo","armory",{item="shield",once="shield"}),
  C("Aceitar o casaco","armory",{item="coat",once="coat"}),
  C("Perguntar sobre treinamento","arena_1"),
  C("Voltar ao corredor","castle")
 })
 S("crown","O mapa dos sete reinos",{
  "Eleonora tem as mangas arregaçadas quando você entra. Sobre a mesa, sete pequenos brasões cercam um desenho da serra. Há cartas abertas, algumas com o lacre do templo.",
  {"eleonora","Veja isto."},
  "Ela desliza uma folha na sua direção. O relatório descreve aldeias abandonadas, caravanas atrasadas e pedras de aquecimento descarregadas.",
  {"eleonora","Seraphina ameaça ocupar a estação. O inquisidor quer que eu mande a guarda."},
  {"hero","E você acredita nele?"},
  "Ela demora a responder. Abre outra carta, compara as datas e solta o ar.",
  {"eleonora","Acreditava. Até começar a receber relatórios diferentes sobre os mesmos lugares. Preciso saber o que está acontecendo antes que meus vizinhos decidam por mim."}
 },{
  C("Aceitar a investigação oficial","town",{once="crown_job",set={crown_job=true,road_tip=true,permit=true},faction={crown=10},gold=15}),
  C("Investigar por conta própria","town",{set={road_tip=true,permit=true}}),
  C("Entregar as provas à rainha","royal_trial",{requires=final}),
  C("Voltar ao castelo","castle")
 })
 V("crown",{letter=true},"Você já tem em mãos um relato direto da fronteira. A rainha deixa de tratar a crise como um rumor.")
 S("guild","A guilda dos aventureiros",{
  "O salão da guilda está cheio de gente barulhenta. Uma mulher de armadura conta como perdeu a bota numa caverna; o companheiro jura que ela perdeu a bota numa aposta.",
  "O mestre da guilda ergue os olhos do balcão quando você se aproxima.",
  {"guildmaster","Nome?"},
  {"hero","{hero}."},
  {"guildmaster","Sabe carregar caixas? Usar uma espada? Ler? Ótimo. Temos serviço."},
  "Ele aponta o quadro de contratos, ao lado de uma porta que leva ao pátio de treinamento."
 },{
  C("Aceitar a escolta da caravana","road",{set={escort=true,road_tip=true},requires={war_resolved=false},minutes=45}),
  C("Treinar força (10 ouro)","guild",{cost=10,stat={str=1},once="train_str",minutes=120}),
  C("Estudar fundamentos arcanos (12 ouro)","guild",{cost=12,stat={int=2},item="staff",once="train_int",minutes=120}),
  C("Inscrever-se no torneio","arena_1"),
  C("Ajudar na manutenção dos canais","sewer_1"),
  C("Voltar à praça","town")
 })
 S("market","O mercado da praça",{
  "O padeiro tira uma fornada do forno. Na banca vizinha, frascos vermelhos balançam sobre uma esteira. Uma mulher examina as costuras de um casaco e devolve a peça ao vendedor.",
  {"merchant","O transporte subiu de novo. Vá reclamar com quem fechou a estrada."},
  "Ela deixa escapar um suspiro, tira as moedas do bolso e recomeça a contar."
 },{
  C("Comprar pão","market",{price=3,item="bread"}),
  C("Comprar poção","market",{price=8,item="potion"}),
  C("Comprar casaco","market",{price=15,item="coat"}),
  C("Fazer uma refeição (4 ouro)","market",{cost=4,food=35,minutes=20}),
  C("Voltar à praça","town")
 })
 S("archive","O arquivo real",{
  "O arquivista segura seu passe contra a luz e finalmente abre a grade. O cheiro de papel antigo invade o corredor. Em vez de uma única prateleira, existem armários inteiros dedicados à estação da serra.",
  {"archivist","Os registros mais antigos estão aqui. Os outros..."},
  "Ele aponta para um conjunto de fichas de empréstimo.",
  {"archivist","O templo levou há muitos anos. Nunca devolveu."},
  "Sobre a mesa, ficam os recibos de transporte, uma caixa de inscrições e um mapa coberto de remendos."
 },{
  C("Examinar as contas de transporte","ledger_room"),
  C("Ler a inscrição preservada","clue_room"),
  C("Examinar o mapa das rotas antigas","map_room"),
  C("Reconstruir a cronologia histórica","chronicle_1",{requires={letter=true,ledger=true}}),
  C("Visitar a capela interditada","temple_1",{requires={chronicle_evidence=true}}),
  C("Viajar às ruínas da primeira estação","ruins",{requires={passage=true},minutes=60}),
  C("Voltar à praça","town")
 })
 S("ledger_room","As contas de transporte",{
  "As primeiras folhas do livro registram carregamentos de cristais destinados a Valdória. Em cada página há a mesma data de encerramento do acordo.",
  "Você vira uma folha. Outra. Os carregamentos continuam durante anos depois daquela data.",
  {"hero","Isso aqui não devia ter acabado?"},
  "O arquivista aproxima a lamparina. Passa o dedo por uma assinatura repetida e franze a testa.",
  {"archivist","Deveria. Vou buscar papel para uma cópia."}
 },{
  C("Guardar uma cópia","archive",{item="ledger",set={ledger=true},once="ledger"}),
  C("Retornar à mesa do arquivista","archive")
 })
 S("clue_room","A inscrição das três portas",{
  "Os fragmentos de pedra estão acomodados sobre um tecido. No maior deles, três círculos cercam uma inscrição que o arquivista lê em voz baixa.",
  {"archivist","Primeiro a raiz que bebe. Depois a chama que ilumina. Por fim, o vento que leva a palavra."},
  "Ele encaixa uma lasca na borda. O desenho de uma porta aparece completo.",
  {"archivist","Encontrei isso perto das ruínas da primeira estação. Estranho lugar para uma oração."}
 },{
  C("Registrar a inscrição no diário","archive",{set={clue=true},once="clue"}),
  C("Retornar ao arquivo","archive")
 })
 S("map_room","O mapa rasurado",{
  "O mapa antigo é tão comprido que parte dele cai da mesa. Duas linhas saem de um mesmo desenho sob a montanha: uma segue para Valdória; a outra, para o norte.",
  "O arquivista põe um mapa recente por cima. A segunda linha desapareceu. No lugar dela, alguém desenhou a fronteira.",
  {"hero","E essa trilha aqui?"},
  {"archivist","Uma passagem de manutenção. Não passa pela estrada dos soldados."},
  "Ele empurra o tinteiro em sua direção."
 },{
  C("Copiar a rota de manutenção","archive",{set={passage=true,road_tip=true},once="passage"}),
  C("Voltar ao arquivo","archive")
 })
 S("road","A estrada da fronteira",{
  "A carroça à sua frente para bruscamente. Um homem de cota de malha manda o cocheiro descer e abre uma das caixas. Há um selo do templo preso ao peito dele.",
  {"guard","Mais oito moedas. Ou a carga fica."},
  "A mercadora segura as rédeas com tanta força que os dedos empalidecem. Quando o homem vira as costas, ela olha em sua direção e ergue discretamente um envelope debaixo do assento.",
  {"merchant","Por favor. Essas caixas já estão atrasadas."}
 },{
  {label="Confrontar o capitão",enemy="bandit",win="road_saved",flee="town",once="bandit",requires={war_resolved=false}},
  C("Pagar o pedágio (8 ouro)","road_saved",{cost=8,once="road_deal",set={road_deal=true}}),
  C("Mostrar a rota de manutenção à mercadora","road_saved",{requires={passage=true},set={road_bypass=true}}),
  C("Falar com a mercadora longe da patrulha","road_saved",{requires={war_resolved=true}}),
  C("Voltar à cidade","town")
 })
 V("road",{bandit=true},"O capitão já não comanda a barreira. A caravana aguarda sua autorização para prosseguir.")
 A("road",C("Retomar a viagem pela passagem liberada","road_saved",{requires={bandit=true}}))
 S("road_saved","A carta que não chegou",{
  "Longe do alcance do capitão, a mercadora solta as rédeas e tira o envelope debaixo do assento. O papel está amassado e úmido.",
  {"merchant","Uma curandeira escreveu isto. Disseram a ela que os remédios chegaram três semanas atrás."},
  "Ela mostra as caixas na carroça.",
  {"merchant","Estão aqui. Todas."},
  "Na carta, entre pedidos de cristais e medicamentos, há nomes de aldeias e uma descrição dos poços que começaram a secar.",
  {"merchant","Se for atravessar a serra, procure a emissária de Seraphina. Alguém precisa ouvir aquela mulher."}
 },{
  C("Aceitar a carta","road_saved",{item="letter",set={letter=true},once="letter",xp=15,xpOnce="letter"}),
  C("Escoltar a carga até a fronteira","cargo_1"),
  C("Cruzar a serra pela trilha da caravana","border",{requires={letter=true},set={crossed=true},minutes=90}),
  C("Voltar a Valdória","town",{minutes=60})
 })
 S("ruins","A estação enterrada",{
  "Raízes atravessam as pedras da escadaria. Você entra num corredor frio e percebe que os símbolos das paredes são iguais aos do chão onde acordou.",
  "A marca em seu pulso começa a aquecer. Elizabeth vibra dentro da bainha.",
  {"elizabeth","Eu conheço este lugar."},
  {"hero","Então por que não disse nada antes?"},
  {"elizabeth","Porque até agora eu não lembrava."},
  "Na parede do fundo, três discos de pedra cercam uma porta. Algo muito pesado se move no corredor lateral."
 },{
  C("Examinar a fechadura","puzzle1"),
  {label="Enfrentar a sentinela",enemy="sentinel",win="vault",flee="archive",once="sentinel"},
  C("Retornar à biblioteca","archive")
 })
 A("ruins",C("Entrar pela porta já aberta","vault",{requires={puzzle_solved=true}}))
 A("ruins",C("Entrar pelo corredor liberado","vault",{requires={sentinel=true}}))
 S("puzzle1","A porta de água, fogo e vento",{
  "Os discos estão cobertos de poeira. Você passa a mão sobre o primeiro e encontra três símbolos: uma gota, uma chama e um desenho semelhante ao vento.",
  "Elizabeth fica em silêncio. Ao longe, ouve-se o som de água passando por dentro da parede."
 },{
  C("Girar o primeiro disco para água","puzzle2"),
  C("Girar o primeiro disco para fogo","puzzle_fail"),
  C("Girar o primeiro disco para vento","puzzle_fail"),
  C("Voltar às ruínas","ruins")
 })
 S("puzzle2","A segunda posição",{
  "O primeiro disco encaixa com um estalo. Um fio de água passa por um canal no piso.",
  "O segundo disco se desprende da trava. A chama, a gota e o vento aparecem novamente sob seus dedos."
 },{
  C("Girar para vento","puzzle_fail"),
  C("Girar para fogo","puzzle3"),
  C("Girar para água","puzzle_fail"),
  C("Recuar e recomeçar","puzzle1")
 })
 S("puzzle3","O último símbolo",{
  "A parede vibra. Uma luz amarela surge por trás da moldura, iluminando o último disco.",
  "Elizabeth murmura alguma coisa que você não consegue ouvir acima do ruído crescente da água."
 },{
  C("Girar para fogo","puzzle_fail"),
  C("Girar para água","puzzle_fail"),
  C("Girar para vento","vault",{set={puzzle_solved=true},xp=25,xpOnce="puzzle_reward"}),
  C("Recomeçar","puzzle1")
 })
 S("puzzle_fail","A válvula se fecha",{
  "Um jato de ar escapa da moldura. Você dá um pulo para trás enquanto os discos giram sozinhos.",
  {"elizabeth","Bem. Pelo menos ainda temos as sobrancelhas."},
  {"hero","Obrigado. Isso ajuda muito."}
 },{
  C("Tentar novamente","puzzle1",{minutes=10}),
  C("Consultar a inscrição no arquivo","clue_room"),
  C("Voltar às ruínas","ruins")
 })
 S("vault","O selo do primeiro acordo",{
  "A porta cede. Dentro da sala há uma mesa de pedra, pequenas peças de cristal e uma placa de metal. Você limpa a superfície. Sete brasões humanos e uma coroa de chifres cercam o mesmo desenho.",
  "A inscrição menciona uma guerra antiga e uma autorização temporária para redirecionar a energia. A última linha manda devolver o fluxo quando o conflito terminar.",
  "Elizabeth fica imóvel. Sua voz sai baixa, diferente de todas as outras vezes.",
  {"elizabeth","Eu estava aqui quando gravaram isso."},
  "Você aproxima a mão. O símbolo em seu pulso se encaixa no desenho central, uma marca sem brasão.",
  {"hero","É a mesma coisa que apareceu em mim."},
  {"elizabeth","A testemunha. Era assim que chamavam quem podia abrir a estação sem pertencer a nenhuma coroa."},
  "O silêncio da sala parece mais pesado que a pedra."
 },{
  C("Guardar a cópia do selo","vault",{item="seal",set={seal=true},once="seal",xp=35,xpOnce="seal_xp"}),
  C("Seguir para a fonte e verificar as válvulas","source_1",{requires={letter=true,seal=true,crossed=true},set={source_seen=true}}),
  C("Levar o selo ao arquivo","archive"),
  C("Voltar à fronteira","border",{requires={crossed=true}}),
  C("Voltar à cidade","town")
 })
 S("border","A aldeia da fronteira",{
  "Na primeira casa da aldeia, uma criança bate duas pedras uma contra a outra. Nenhuma acende. A mãe recolhe as pedras e põe outra manta sobre os ombros dela.",
  "Você passa por homens carregando baldes, um velho de chifres curvos e uma mulher com a cauda enrolada sob o avental. Ninguém corre para pegar uma arma.",
  "A curandeira do posto ergue a cabeça ao ouvir os passos. Seus olhos param no envelope e depois nas suas roupas.",
  {"healer","Você veio de Valdória?"},
  "Ela se levanta tão depressa que a cadeira raspa o chão."
 },{
  C("Entregar a carta à curandeira","border",{requires={letter=true},set={border_pass=true,letter_delivered=true},once="letter_delivered",faction={demons=8}}),
  C("Compartilhar um pão","border",{consume="bread",once="aid",set={border_pass=true},faction={demons=6}}),
  C("Pedir audiência com Seraphina","demoncourt",{requires={border_pass=true}}),
  C("Subir à montanha de Azura","dragon",{minutes=90}),
  C("Acompanhar os refugiados do norte","winter_1"),
  C("Investigar a mina","mine_1"),
  C("Ajudar na defesa e logística","strategy"),
  C("Retornar à cidade","town",{minutes=90})
 })
 S("dragon","A montanha de Azura",{
  "O calor da caverna contrasta com o vento gelado da montanha. Você espera encontrar um animal enorme deitado sobre moedas. Em vez disso, uma mulher de chifres longos está sentada diante de uma mesa cheia de livros.",
  "Quando ela se levanta, as asas se abrem atrás das costas. Você dá um passo involuntário para trás. Ela percebe e sorri.",
  {"azura","Relaxe. Faz séculos que não como um cavaleiro."},
  "Ela observa sua expressão.",
  {"azura","Isso foi uma piada."},
  {"hero","Eu ia perguntar."},
  "Três homens carregam bandejas no salão. Azura manda que deixem outra cadeira perto da mesa."
 },{
  C("Pedir ajuda para a aldeia","dragon_test"),
  C("Visitar o observatório antigo","stars_1"),
  C("Convidá-la para conversar sem falar de política","stars_5",{once="dragon_date",relation={azura=3}}),
  C("Voltar à aldeia","border")
 })
 S("dragon_test","O pedido de Azura",{
  "Azura abre uma janela da caverna e aponta para a aldeia. Três carroças aguardam numa bifurcação da serra.",
  {"azura","Uma leva água, outra comida e a terceira ouro. A passagem vai fechar ao anoitecer. Só uma chega a tempo."},
  "Ela encosta o queixo na mão.",
  {"azura","As pessoas lá embaixo precisam de água desde ontem. Os comerciantes juram que o ouro é mais importante. O que você faria?"}
 },{
  C("Enviar a carroça de água","border",{set={dragon_ally=true},relation={azura=5},once="dragon_ally",faction={demons=5}}),
  C("Consultar a curandeira antes de decidir","border"),
  C("Oferecer ouro para comprar suprimentos","border",{cost=10,set={dragon_aid=true},once="dragon_aid",relation={azura=2}}),
  C("Voltar à caverna","dragon")
 })
 S("demoncourt","A audiência de Seraphina",{
  "Seraphina não se parece com a figura monstruosa pintada nos panfletos de Valdória. A mulher está debruçada sobre a mesa, tentando ler um mapa à luz de uma pedra quase apagada. Quando percebe sua presença, ergue os olhos.",
  {"seraphina","Eleonora finalmente enviou alguém?"},
  "Você não encontra uma resposta imediata. Ela olha para a marca em seu pulso e afasta a cadeira.",
  {"seraphina","Então o velho ritual funcionou."},
  "Ela abre um relatório e o coloca diante de você. Há nomes riscados, números de reservatórios e datas de pedidos de ajuda.",
  {"seraphina","Quando isso acabar, não terei como manter as aldeias aquecidas. Se a sua rainha não abrir a estação, meus soldados vão abri-la."}
 },{
  C("Ouvir a versão dela e assumir o papel de testemunha","seraphina_talk",{set={heard_seraphina=true},once="heard_seraphina",faction={demons=5}}),
  C("Mostrar a carta da curandeira","demoncourt",{requires={letter=true},set={letter_shown=true},once="show_letter",faction={demons=10}}),
  C("Mostrar o selo do antigo acordo","demoncourt",{requires={seal=true},set={seal_shown=true},once="show_seal",faction={demons=10}}),
  C("Convocar uma negociação conjunta","council",{requires=final}),
  C("Apoiar uma ofensiva pela fonte","war",{requires=final,set={demon_path=true}}),
  C("Voltar à aldeia","border")
 })
 S("council","O conselho na estação neutra",{
  "A sala de manutenção recebe uma mesa improvisada. Eleonora chega acompanhada de Morgana. Seraphina espera do outro lado. Nenhuma das duas oferece a mão.",
  "O inquisidor deixa um maço de documentos sobre a madeira.",
  {"inquisitor","A fonte permanece sob proteção do templo. Qualquer mudança ameaça os sete reinos."},
  {"seraphina","Já ouvi essa frase enquanto enterrava meus súditos."},
  "Uma engenheira põe o diagrama das válvulas no meio da discussão. Eleonora o estuda por alguns segundos.",
  {"eleonora","Mostrem-me como manter as cidades abastecidas. E mostrem-me quem assinou essa ordem."},
  "As vozes cessam. Os olhares se voltam para você."
 },{
  C("Apresentar as provas e fazer a dedução","deduction",{requires={ledger=true,seal=true,letter=true,source_seen=true,war_resolved=false}}),
  C("Apresentar o plano dos engenheiros e pedir garantia de Azura","peace",{requires={source_plan=true,conduit_solved=true,dragon_ally=true,war_resolved=false},set={peace_basis="technical"}}),
  C("Exigir um julgamento público do templo","royal_trial",{requires={ledger=true,war_resolved=false}}),
  C("Recusar o ultimato do inquisidor e confrontá-lo","war",{requires=final,set={council_failed=true}}),
  C("Pedir uma pausa para reunir provas","border"),
  C("Voltar a Valdória","town")
 })
 S("war","O último ultimato",{
  "Do lado de fora da estação, fileiras de soldados ocupam as duas margens. Uma carroça com civis tenta passar entre elas. Morgana grita para a guarda abrir espaço.",
  "O inquisidor envia uma última ordem: ninguém toca na comporta. Seraphina amassa o papel com a mão.",
  {"seraphina","Já esperei demais."},
  {"eleonora","Se você avançar, não conseguirei conter as outras coroas."},
  "Um trovão ecoa na serra. Você não consegue distinguir se veio das nuvens ou dos conjuradores."
 },{
  C("Organizar a retirada dos civis","strategy",{set={war_started=true}}),
  C("Voltar à mesa de negociação","council",{requires=final}),
  {label="Ajudar Seraphina a tomar a estação",enemy="inquisitor",win="demon_end",flee="border",once="final_inquisitor",requires={letter=true,seal=true,source_seen=true,heard_seraphina=true,war_resolved=false}},
  C("Apresentar as provas à coroa","royal_trial",{requires={ledger=true,war_resolved=false}}),
  C("Recuar para reunir aliados","border")
 })
 S("peace","A última cláusula",{
  "Depois de horas de discussão, a engenheira põe uma folha nova sobre a mesa. A linha que parte da fonte se divide em dois ramais. Ao lado, há lugares para as assinaturas das duas coroas e dos representantes das aldeias.",
  "Eleonora tira a coroa e a deixa sobre a madeira. Seraphina faz o mesmo.",
  {"eleonora","Se o fornecimento for garantido, retiro a guarda."},
  {"seraphina","E eu retiro os meus soldados."},
  "Elizabeth interrompe o silêncio.",
  {"elizabeth","Não esqueçam o meu nome."},
  "Os engenheiros olham para a porta da sala de manutenção."
 },{
  C("Assinar o tratado e ativar a distribuição conjunta","epilogue",{requires={conduit_solved=true,war_resolved=false},set={war_resolved=true,ending="peace"},gold=50,once="peace_end"}),
  C("Reparar o conduto antes de assinar","source_1",{requires={conduit_solved=false,war_resolved=false}}),
  C("Rever os termos com o conselho","council",{requires={war_resolved=false}}),
  C("Voltar à reconstrução","epilogue",{requires={war_resolved=true}})
 })
 S("demon_end","A estação conquistada",{
  "O comandante do templo depõe a chave sobre os degraus. As tropas de Seraphina ocupam a entrada da estação. Um oficial pergunta se deve desligar o ramal de Valdória.",
  {"seraphina","Não. Há famílias do outro lado."},
  "Ela recolhe a chave e se volta para você.",
  {"seraphina","Não vou devolver esta estação ao templo. Mas ainda posso garantir que ninguém fique sem energia. Quero alguém ao meu lado que conheça o que aconteceu aqui."},
  "Da sala inferior vem o ruído dos engenheiros trabalhando."
 },{
  C("Aceitar o novo governo, com fornecimento garantido","epilogue",{requires={conduit_solved=true,war_resolved=false},set={war_resolved=true,ending="demons"},gold=60,once="demon_end",relation={seraphina=5}}),
  C("Defender uma administração conjunta em vez da conquista","peace",{requires={war_resolved=false},set={peace_basis="victory"}}),
  C("Reparar a rede antes de decidir","source_1",{requires={war_resolved=false}}),
  C("Retornar à vida cotidiana","epilogue",{requires={war_resolved=true}})
 })
 S("epilogue","Depois da profecia",{
  "Na manhã seguinte, uma carroça atravessa a serra. Nenhum soldado a revista. Um menino corre ao lado das rodas até que a mãe o chama de volta.",
  "Ao longe, as torres da estação brilham. Os sinos de Valdória anunciam a abertura do mercado. Os trabalhadores já discutem o preço das telhas, como se a guerra tivesse sido interrompida para dar lugar a outras preocupações.",
  "Elizabeth rompe o silêncio.",
  {"elizabeth","E agora?"},
  "Você olha para as estradas. Pela primeira vez, a pergunta parece realmente sua."
 },{
  C("Ajudar na reconstrução","after_1"),
  C("Viver na cidade","town"),
  C("Visitar a fronteira","border"),
  C("Voltar à montanha de Azura","dragon"),
  C("Conversar sobre voltar ao seu mundo","after_5")
 })
 V("epilogue",{ending="peace"},"O tratado das sete coroas e Seraphina garante a distribuição conjunta. Seu nome, {hero}, consta como testemunha.")
 V("epilogue",{ending="demons"},"Seraphina administra a estação. Os antigos governantes exigem inspeções independentes e o acordo de fornecimento limita o novo governo.")
 V("epilogue",{ending="crown"},"A coroa de Valdória aceita a reforma e a supervisão das aldeias. O templo perde o controle exclusivo da rede.")
 S("rumors","O mensageiro da praça",{
  "O mensageiro sobe nos degraus da fonte e lê um despacho. A multidão ouve falar de invasores, colheitas perdidas e novas patrulhas.",
  "Quando o homem desce, uma segunda folha escapa de sua bolsa. Você vê o selo do templo e uma linha escrita em tinta vermelha: não publicar o relato da curandeira.",
  "O mensageiro recolhe o papel antes que outra pessoa o veja. Encontra seu olhar e caminha depressa para uma rua lateral."
 },{
  C("Conversar em particular com o mensageiro","witness"),
  C("Levar a informação à guilda","guild",{set={road_tip=true}}),
  C("Voltar à praça","town")
 })
 S("witness","A ordem assinada",{
  "Na rua lateral, o mensageiro olha por cima do ombro antes de falar.",
  {"messenger","Eu só leio o que me entregam."},
  "Ele tira o papel da bolsa. As mãos tremem.",
  {"messenger","Tenho os originais. Eles mandam trocar os nomes das aldeias e esconder os pedidos. Se descobrirem que guardei isso, perco meu trabalho."},
  "Ele demora a soltar a folha. O selo vermelho do templo permanece intacto."
 },{
  C("Pedir uma cópia e respeitar a identidade dele","town",{set={witness=true,road_tip=true},once="witness",faction={guild=5}}),
  C("Apenas anotar o que ouviu","town",{set={road_tip=true}}),
  C("Deixar o homem em paz","town")
 })
 S("tavern","O Chifre Dourado",{
  "A porta do Chifre Dourado range. O salão cheira a cerveja, pão assado e madeira úmida. Lilith equilibra três canecas numa mão enquanto empurra uma cadeira com a cauda.",
  {"lilith","Se veio beber, sente. Se veio trabalhar, aquelas mesas ainda estão sujas."},
  "Ela coloca as canecas diante dos clientes e volta ao balcão.",
  {"lilith","E se veio pedir desconto, vá embora antes de eu gostar de você."}
 },{
  C("Trabalhar no salão (+12 ouro)","tavern",{gold=12,minutes=180,energy=-12}),
  C("Servir a clientela da noite (+18 ouro)","tavern",{period="Noite",gold=18,minutes=240,energy=-20}),
  C("Comer (4 ouro)","tavern",{cost=4,food=35,minutes=20}),
  C("Dormir em um quarto (5 ouro)","tavern",{cost=5,rest=true,minutes=480}),
  C("Pedir informações sobre a fronteira","talk"),
  C("Jantar com Lilith (6 ouro)","tavern_talk",{cost=6,relation={lilith=2},food=25,minutes=60}),
  C("Investigar o quarto sete","ghost_1"),
  C("Conversar sobre uma sociedade (50 ouro)","tavern_end",{cost=50,once="tavern_share",set={tavern_owner=true}}),
  C("Consultar o livro-caixa","tavern_profit",{requires={tavern_owner=true}}),
  C("Esperar uma hora","tavern",{minutes=60}),
  C("Voltar à praça","town")
 })
 S("tavern_talk","Uma noite sem títulos",{
  "Lilith vira a placa da porta depois do último cliente. Coloca dois pratos sobre a mesa e tira os sapatos com um suspiro.",
  {"lilith","Minha mãe dizia que eu ia passar a vida atraindo cavaleiros. Acho que ela não imaginava que seria para vender cerveja."},
  "Ela ri, mas o sorriso desaparece quando olha para a janela.",
  {"lilith","Faz três meses que não recebo notícias dela. Meus irmãos ainda estão no norte."},
  "Ela gira a taça entre os dedos. Por alguns instantes, o salão fica quieto."
 },{
  C("Oferecer ajuda para localizar os parentes","winter_1",{requires={crossed=true},set={lilith_family=true},relation={lilith=3},once="lilith_family"}),
  C("Convidá-la para outro encontro","tavern",{once="lilith_date",relation={lilith=3}}),
  C("Agradecer pelo jantar","tavern")
 })
 S("tavern_end","O contrato da sociedade",{
  "Lilith abre o livro-caixa e empurra a metade dele para você. Na página esquerda, há despesas com carne, lenha e cerveja. Na direita, as receitas.",
  {"lilith","Cinquenta moedas. Uma parte do lucro. E não pense que isso compra o direito de mandar em mim."},
  {"hero","Então eu não ganho uma cadeira com meu nome?"},
  {"lilith","Ganha uma pilha de canecas. Se fizer um bom trabalho, deixo você escolher a cadeira."},
  "Ela assina o contrato e estende a pena."
 },{
  C("Voltar ao salão","tavern"),
  C("Consultar as contas","tavern_profit"),
  C("Sair para outra aventura","town")
 })
 S("tavern_profit","O livro-caixa da taverna",{
  "Lilith termina de conferir as entregas da semana. Arrasta uma caixa de madeira para perto do livro de contas.",
  {"lilith","Aqui está a sua parte. Separei o que precisamos para comprar ingredientes amanhã."},
  "Ela empurra o livro em sua direção e volta a contar as garrafas da prateleira."
 },{
  C("Retirar os lucros acumulados","tavern",{collect=true}),
  C("Deixar os lucros na caixa","tavern")
 })
 S("royal_trial","O julgamento da coroa",{
  "Morgana fecha as portas da sala de audiência. Eleonora pede que o inquisidor se sente. O homem permanece de pé.",
  {"inquisitor","O acordo nunca foi formalmente encerrado."},
  "Ele aponta para uma cópia antiga. A rainha lê a data e compara o papel com os documentos trazidos pelo arquivista.",
  {"eleonora","Então explique por que as remessas continuaram depois desse prazo."},
  "O inquisidor se cala. Do outro lado da sala, os escribas esperam com as penas suspensas sobre o papel."
 },{
  C("Apresentar a testemunha e a cronologia","royal_reform",{requires={witness=true,chronicle_evidence=true,seal=true,letter=true,source_seen=true,war_resolved=false},set={trial_proved=true}}),
  C("Apresentar os pagamentos e registros autenticados","royal_reform",{requires={temple_payments=true,chronicle_evidence=true,seal=true,source_seen=true,heard_seraphina=true,war_resolved=false},set={trial_proved=true}}),
  C("Solicitar uma negociação com Seraphina","council",{requires=final}),
  C("Voltar ao arquivo para reunir provas","archive"),
  C("Voltar ao castelo","castle")
 })
 S("royal_reform","Uma coroa sem monopólio",{
  "Eleonora permanece diante das janelas enquanto os conselheiros discutem. Quando se vira, pede a Morgana que recolha as chaves da administração do templo.",
  {"eleonora","Não vou defender um erro dos meus antepassados só porque ainda uso a coroa deles."},
  "Um conselheiro começa a protestar. Ela ergue a mão.",
  {"eleonora","Chamem os engenheiros. E enviem uma proposta a Seraphina. Quero os poços funcionando antes que alguém comemore uma vitória."},
  "Do corredor, chega o som de guardas abrindo os armários que o templo mantinha trancados."
 },{
  C("Concluir a reforma e fiscalizar o fornecimento","epilogue",{requires={trial_proved=true,conduit_solved=true,war_resolved=false},set={war_resolved=true,ending="crown"},gold=55,once="crown_end"}),
  C("Reparar a rede antes da reforma","source_1",{requires={conduit_solved=false,war_resolved=false}}),
  C("Propor o tratado entre as coroas","peace",{requires={war_resolved=false},set={peace_basis="reform"}}),
  C("Voltar ao conselho","council",{requires={war_resolved=false}}),
  C("Acompanhar a reconstrução","epilogue",{requires={war_resolved=true}})
 })
 S("seraphina_talk","O que a rainha não escreveu",{
  "Seraphina o leva até uma janela. Lá fora, três das cinco torres já estão apagadas.",
  {"seraphina","Minha mãe mandava cartas a Valdória. Eu cresci ouvindo que a próxima remessa resolveria tudo."},
  "Ela passa a mão sobre o peitoril, onde a pedra está fria.",
  {"seraphina","Quando assumi o trono, fiz as mesmas promessas. Até perceber que estava repetindo a história dela."},
  {"hero","Onde fica a estação?"},
  "Seraphina abre um mapa gasto e aponta uma escadaria desenhada sob a serra.",
  {"seraphina","Vá até lá. Não precisa acreditar em mim. Veja com seus próprios olhos."}
 },{
  C("Pedir a rota das ruínas","ruins",{set={heard_seraphina=true,passage=true},once="seraphina_route",minutes=60}),
  C("Voltar ao arquivo para comparar documentos","archive",{set={heard_seraphina=true,permit=true}}),
  C("Retornar à sala da audiência","demoncourt",{set={heard_seraphina=true}})
 })
 S("strategy","O posto de defesa",{
  "A comandante da aldeia empurra dois mapas sobre uma mesa. Um deles está marcado com postos militares; o outro, com as casas onde ainda vivem famílias.",
  {"commander","A ponte é estreita. Se as tropas chegarem antes de tirarmos os moradores, ficaremos presos dos dois lados."},
  "Um intendente entra trazendo a lista do celeiro. Há menos comida do que constava no relatório da manhã.",
  "Ela esfrega a testa e aponta as estradas."
 },{
  C("Fortificar a ponte","strategy_report",{set={bridge=true},once="bridge",minutes=120}),
  C("Preparar a evacuação","strategy_report",{set={evac=true},once="evac",minutes=90}),
  C("Pedir cobertura de Azura","strategy_report",{requires={dragon_ally=true},set={air_support=true},once="air_support"}),
  C("Organizar os suprimentos","relief_1"),
  C("Voltar à aldeia","border")
 })
 S("strategy_report","O relatório dos batedores",{
  "Um batedor chega ofegante. A patrulha avança pela estrada principal. A comandante marca sua posição no mapa e pede que outro soldado avise as carroças.",
  {"commander","Temos pouco tempo. Quem vai pela ponte? Quem vai proteger a retirada?"},
  "Do lado de fora, os cavalos batem os cascos enquanto os moradores amarram seus pertences."
 },{
  C("Conduzir os civis pela trilha","strategy_win",{requires={evac=true,passage=true},set={protected=true},once="safe_retreat",faction={demons=10},minutes=60}),
  {label="Defender a ponte",enemy="bandit",win="strategy_win",flee="border",once="bridge_battle",requires={bridge=true}},
  C("Evacuar com cobertura aérea","strategy_win",{requires={air_support=true},set={protected=true},once="air_evac",faction={demons=10},minutes=45}),
  C("Voltar e reorganizar a defesa","strategy")
 })
 S("strategy_win","A retirada segura",{
  "A última carroça cruza a passagem. Uma mulher acena de dentro dela, segurando uma criança no colo.",
  "A comandante espera até que os batedores confirmem a chegada do grupo. Só então retira o capacete e se senta sobre uma caixa.",
  {"commander","Estão vivos."},
  "Ela repete as palavras, quase para si mesma, antes de voltar ao mapa."
 },{
  C("Registrar o sucesso da evacuação","border",{set={protected=true},once="bridge_reward",xp=25,xpOnce="bridge_reward",faction={demons=5}}),
  C("Voltar à aldeia","border")
 })
 S("deduction","A contradição dos documentos",{
  "O inquisidor alisa o papel diante dele.",
  {"inquisitor","A retirada da energia sempre esteve autorizada pelo acordo."},
  "O arquivista abre a cópia do selo na cláusula que fixa o prazo. Eleonora aproxima o livro de transporte. Seraphina acrescenta a carta da curandeira.",
  {"inquisitor","E o que, exatamente, pretende provar com isso?"},
  "Você olha para as datas. O mesmo número de registro aparece em remessas que ultrapassam o prazo."
 },{
  C("Demonstrar que a derivação continuou além do prazo e exigir auditoria","peace",{requires={ledger=true,seal=true,letter=true,war_resolved=false},set={public_proof=true,peace_basis="documents"},xp=35,xpOnce="deduction_reward"}),
  C("Afirmar que todo sacerdote participou do roubo original","deduction_fail"),
  C("Afirmar que Seraphina nunca cometeu erros","deduction_fail"),
  C("Pedir uma pausa","council")
 })
 S("deduction_fail","Uma acusação não é uma prova",{
  "O inquisidor se inclina para a frente.",
  {"inquisitor","Onde está escrito isso?"},
  "Você procura no selo. As linhas tratam da distribuição da energia, não da acusação que acabou de fazer. O arquivista não ergue os olhos.",
  "Eleonora bate uma vez na mesa.",
  {"eleonora","Façamos uma pausa. Voltemos aos documentos."}
 },{
  C("Reexaminar a sequência de fatos","deduction",{minutes=15}),
  C("Voltar ao arquivo","archive"),
  C("Retomar o conselho","council")
 })
end