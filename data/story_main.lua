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
  "Um estalo o desperta. Você está deitado de lado, com a bochecha encostada no mármore gelado. Um zumbido agudo faz você tapar os ouvidos. A última coisa de que se lembra é de ter adormecido na própria cama.",
  "Quando o ruído diminui, você se apoia nas mãos e se senta. Dezenas de velas iluminam um salão de teto alto. Homens e mulheres de túnica cercam um círculo desenhado no chão. Um deles segura um livro aberto e dá um passo para trás ao vê-lo acordar.",
  {"hero","Onde eu tô?"},
  "Ninguém responde. Você procura o celular no chão, sem encontrá-lo. Ao olhar para o próprio corpo, percebe que ainda está usando apenas a cueca com que se deitou. Puxa os joelhos contra o peito e procura uma saída. Dois guardas armados estão diante da porta.",
  {"mage","Majestade... não era ele que deveria aparecer."},
  "Uma mulher de coroa desce os degraus do trono. Você começa a se levantar, mas para quando a cavaleira ao lado dela leva a mão ao punho da espada.",
  {"eleonora","Morgana, deixe a espada na bainha. Não vê que ele está assustado?"},
  "Uma ardência no pulso chama sua atenção. Linhas azuis aparecem sob a pele e se unem num símbolo que você nunca viu. Você esfrega o braço, mas a marca continua brilhando.",
  {"hero","O que vocês fizeram comigo?"}
 },{
  C("Insistir para que me digam onde estou","debt_1",{set={intro_deal=true},relation={eleonora=1}}),
  C("Mandar que se afastem","debt_2",{set={intro_question=true}}),
  C("Tentar sair da sala","debt_3",{set={intro_refuse=true},relation={morgana=1}})
 })
 S("castle","O castelo de Valdória",{
  "O vento atravessa as janelas altas do corredor. Lá embaixo, Valdória se estende até as muralhas. Torres sustentam cristais maiores que homens, e uma água azulada corre pelos canais suspensos. Sobre os telhados, um animal alado cruza a sombra do castelo. Você ainda para para observá-lo.",
  "No pátio, um armeiro apresenta a Morgana uma couraça nova. Ela examina o metal, bate com os nós dos dedos nas saliências decorativas e devolve a peça.",
  {"morgana","Pela terceira vez: a armadura é para proteger meu peito, não para anunciar que tenho um."},
  "O armeiro recolhe a couraça e volta para a oficina sem dizer nada. Da câmara de invocação, chega um estrondo.",
  {"mage","Não entrem! Está tudo sob controle!"},
  "Uma nuvem de fumaça roxa escapa pela porta."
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
 S("town","Valdória: A cidade abaixo do castelo",{
  "Na entrada da praça, uma carroça puxada por um lagarto do tamanho de um cavalo atravessa a rua. O cocheiro manda os pedestres saírem da frente. O lagarto solta um grunhido, como se concordasse com ele.",
  "Na praça, o aroma de pão quente disputa espaço com o de esterco. Um vendedor oferece talismãs contra traição conjugal; a mulher na banca ao lado garante que vende talismãs para que o marido nunca descubra.",
  {"elizabeth","Finalmente uma economia baseada em honestidade."},
  "Perto da fonte, uma cliente reclama do preço da farinha. Depois de contar as moedas, pede à vendedora que retire metade da farinha do saco. Paga e vai embora. Sobre a banca, um cristal de iluminação pisca três vezes antes de voltar a brilhar."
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
  "Lilith chama você para o depósito, longe dos clientes. Abre um mapa sobre uma caixa de madeira. Com a unha, risca uma estrada que termina perto da serra.",
  {"lilith","Minha família mora aqui. Olhe este mapa do palácio. Nem o nome da aldeia aparece mais."},
  {"hero","O que aconteceu?"},
  {"lilith","Fecharam a passagem. Depois começaram a dizer que quem vinha de lá era um invasor."},
  "Ela desdobra uma segunda folha, cheia de correções feitas à mão.",
  {"lilith","Tem uma mercadora que ainda tenta atravessar. Se encontrar a mulher, pergunte se chegou alguma notícia do norte."}
 },{
  C("Pedir a rota e prometer investigar","town",{set={road_tip=true,lilith_map=true},once="lilith_map",relation={lilith=3}}),
  C("Agradecer e voltar ao salão","tavern")
 })
 S("forest","O canal exterior",{
  "Um homem de botas enlameadas enfia uma vassoura entre as grades da comporta. Alguma coisa puxa o cabo. Ele solta a ferramenta e dá dois passos para trás.",
  "Uma massa transparente sobe pela margem. A vassoura desaparece dentro dela, junto de uma pedra azul que pulsa como um coração. A criatura incha até alcançar seus joelhos.",
  {"keeper","Já foram três! Três vassouras!"},
  {"elizabeth","Fique atento. A criatura está crescendo."},
  "O zelador ergue uma quarta vassoura. O slime se vira para ele.",
  {"keeper","Nem pense nisso, seu filho da puta!"}
 },{
  {label="Afastar o slime em combate",enemy="slime",win="victory",flee="town",once="slime_cleared"},
  C("Desviar a água por uma comporta","victory",{requires={slime_cleared=false},set={slime_cleared=true},xp=20,xpOnce="slime_bypass",minutes=30}),
  C("Voltar à praça","town")
 })
 S("victory","O cristal no fundo da vala",{
  "A criatura desaparece entre as raízes. Na lama, resta uma pedra azul. O zelador a aproxima com a ponta da bota, abaixa-se e a recolhe.",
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
  "Morgana abre o armário da guarda e põe um escudo no balcão. A peça tem um entalhe profundo bem no centro.",
  {"morgana","A última pessoa que usou isto sobreviveu a uma lança."},
  "Ela enfia o braço nas correias, verifica as fivelas e devolve o escudo ao balcão. O armeiro tenta oferecer uma couraça com músculos desenhados no metal.",
  {"morgana","Guarde essa porcaria. Ele vai precisar respirar."},
  "Ela pega um casaco de couro gasto.",
  {"morgana","Não quero que morra tentando parecer bonito. Primeiro aprenda a sobreviver. Depois pode fazer o que quiser com a sua aparência."},
  {"elizabeth","Péssima notícia para o comércio de armaduras sensuais."}
 },{
  C("Aceitar o escudo","armory",{item="shield",once="shield"}),
  C("Aceitar o casaco","armory",{item="coat",once="coat"}),
  C("Perguntar sobre treinamento","arena_1"),
  C("Voltar ao corredor","castle")
 })
 S("crown","O mapa dos sete reinos",{
  "O mapa de Eleonora ocupa uma mesa comprida. Sete estandartes cercam uma pequena escultura da montanha. Quando ela toca uma pedra vermelha, imagens de fortalezas e estradas surgem no ar.",
  "Você se inclina sobre o desenho. Um rio de luz serpenteia sob as cidades e termina numa região escura. A rainha move uma peça de marfim; dezenas de marcas vermelhas aparecem na fronteira.",
  {"eleonora","Seraphina está reunindo tropas. O inquisidor exige que as sete coroas façam o mesmo."},
  "Ela lhe mostra duas cartas. Uma descreve uma invasão demoníaca. A outra, escrita por uma curandeira, implora por cristais e remédios.",
  {"hero","As duas falam da mesma aldeia."},
  {"eleonora","Exatamente."},
  "Eleonora aponta para a estação, aos pés da escultura da serra.",
  {"eleonora","O mago acredita que sua marca veio daqui. Se encontrar a estação que a criou, talvez descubra uma maneira de voltar ao seu mundo. Eu preciso saber o que existe além desta fronteira. Antes que todos comecem a morrer por causa de um relatório."}
 },{
  C("Aceitar a investigação oficial","town",{once="crown_job",set={crown_job=true,road_tip=true,permit=true},faction={crown=10},gold=15}),
  C("Investigar por conta própria","town",{set={road_tip=true,permit=true}}),
  C("Entregar as provas à rainha","royal_trial",{requires=final}),
  C("Voltar ao castelo","castle")
 })
 V("crown",{letter=true},"Ao ver a carta da curandeira, Eleonora pede ao escriba que a inclua entre os documentos da audiência.")
 S("guild","A guilda dos aventureiros",{
  "Um aventureiro coberto de fuligem bate no balcão. Atrás dele, uma mulher tenta acalmar um gato dentro de um cesto.",
  {"guildmaster","Se o dragão não morreu, você não cumpriu o contrato."},
  "O homem protesta que o dragão fugiu com a esposa dele. O mestre da guilda muda de expressão.",
  {"guildmaster","Ah. Nesse caso, preencha o formulário de desaparecimento conjugal."},
  "O aventureiro sai resmungando. O mestre finalmente olha para você.",
  {"guildmaster","Nome?"},
  {"hero","{hero}."},
  {"guildmaster","Sabe ler? Carregar caixas? Cair sem quebrar o pescoço?"},
  "Ele examina a espada, ergue uma sobrancelha e aponta o quadro de contratos."
 },{
  C("Aceitar a escolta da caravana","road",{set={escort=true,road_tip=true},requires={war_resolved=false},minutes=45}),
  C("Treinar força (10 ouro)","guild",{cost=10,stat={str=1},once="train_str",minutes=120}),
  C("Estudar fundamentos arcanos (12 ouro)","guild",{cost=12,stat={int=2},item="staff",once="train_int",minutes=120}),
  C("Inscrever-se no torneio","arena_1"),
  C("Ajudar na manutenção dos canais","sewer_1"),
  C("Voltar à praça","town")
 })
 S("market","O mercado da praça",{
  "Um padeiro retira uma fornada. Na banca vizinha, frascos de poção balançam sobre uma esteira. Um mercador grita que seu perfume de atração conquistou até uma condessa.",
  "Uma cliente volta para reclamar que atraiu três moscas e um burro. O homem finge não ouvi-la.",
  "Perto das sacas de farinha, outra mulher conta as moedas pela terceira vez.",
  {"merchant","O transporte encareceu de novo. Vá reclamar com quem fechou a estrada."},
  "Ela devolve o saco maior e paga por um menor. O vendedor pesa a farinha em silêncio."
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
  "A estrada se estreita entre dois paredões. Uma carroça para tão bruscamente que as caixas batem umas nas outras. Homens de cota de malha cercam as rodas.",
  "O capitão ergue a lona com a ponta de uma faca e abre uma das caixas. No peito, carrega o selo do templo.",
  {"guard","Oito moedas. Ou isto fica comigo."},
  "A mercadora aperta as rédeas. O cavalo se assusta quando o homem bate na carroça.",
  "Elizabeth fala quase num sussurro.",
  {"elizabeth","Ele está esperando que alguém lhe dê uma desculpa."},
  "Quando o capitão se afasta para revistar outra caixa, a mercadora acena para você e aponta um envelope amassado, guardado sob o assento.",
  {"merchant","Por favor. São remédios."}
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
  "A mercadora conduz a carroça para longe da barreira. Só depois de parar os cavalos ela tira o envelope debaixo do assento. O papel está amassado e úmido.",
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
  "A escadaria desaparece sob as raízes de uma árvore colossal. Entre elas, colunas de pedra sustentam um arco mais alto que qualquer construção que você se lembra de ter visto em seu bairro. As paredes estão cobertas pelos mesmos símbolos do círculo de invocação.",
  "A marca em seu pulso acende. O brilho corre por uma inscrição, desperta outra, e uma linha azul avança para as profundezas do corredor.",
  {"elizabeth","Espere... Eu conheço este lugar."},
  "A espada fica estranhamente quieta.",
  {"elizabeth","Havia bandeiras aqui. Gente vindo dos sete reinos. Eu me lembro das vozes."},
  "Do corredor lateral, vem um arrastar de pedra. Uma sentinela emerge da escuridão: o corpo é formado por blocos maiores que você, unidos por runas de luz. Ela vira a cabeça na sua direção.",
  "Na parede oposta, três discos cercam uma porta. Entre o guardião e a passagem, há espaço suficiente para se aproximar do mecanismo."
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
  "A água começa a correr com mais força dentro da parede. Elizabeth se cala enquanto você examina o último disco."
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
  "No fundo da estação, você encontra uma sala ocupada por uma enorme maquete de pedra.",
  "Torres de cristal crescem de uma mesa de pedra. Quando sua marca se aproxima, pequenas luzes atravessam a maquete. Uma rede se estende da serra a Valdória e, do outro lado, às aldeias do norte. O teto reflete os caminhos como constelações.",
  "No centro, uma placa de metal reúne sete brasões humanos e uma coroa de chifres. A inscrição autoriza o desvio de energia durante a guerra. Na última linha, exige que o fluxo seja restabelecido após a retirada dos exércitos.",
  {"elizabeth","Eu estava aqui quando gravaram isso."},
  "Ela não faz nenhuma piada. A maquete ilumina uma figura de espada junto ao desenho de uma mão sem brasão. Você aproxima o pulso, e os dois símbolos coincidem.",
  {"hero","O que significa?"},
  {"elizabeth","Testemunha. Alguém que não jurou lealdade a nenhuma das coroas."},
  "As luzes da maquete diminuem no lado norte. Uma a uma, as aldeias desaparecem na escuridão. A parte humana continua acesa.",
  "Você ouve Elizabeth murmurar uma frase que parece repetir de memória.",
  {"elizabeth","Enquanto houver luz para um povo, haverá luz para o outro."},
  "A sala fica em silêncio."
 },{
  C("Guardar a cópia do selo","vault",{item="seal",set={seal=true},once="seal",xp=35,xpOnce="seal_xp"}),
  C("Seguir para a fonte e verificar as válvulas","source_1",{requires={letter=true,seal=true,crossed=true},set={source_seen=true}}),
  C("Levar o selo ao arquivo","archive"),
  C("Voltar à fronteira","border",{requires={crossed=true}}),
  C("Voltar à cidade","town")
 })
 S("border","A aldeia da fronteira",{
  "A trilha termina diante de uma aldeia cercada de pilares apagados. Um velho com chifres arrasta dois baldes. Perto da primeira casa, uma mulher envolve a filha numa manta e bate uma pedra azul contra outra. Nenhuma acende.",
  "Um animal de seis patas corre entre as casas. Você se prepara para tirar a espada da bainha, mas ele para diante de um menino e se deita para receber carinho.",
  "A porta do posto está aberta. Lá dentro, uma curandeira sentada junto à mesa ergue os olhos ao perceber suas roupas de Valdória.",
  {"healer","Você veio de Valdória?"},
  "Ela se levanta tão depressa que a cadeira cai. Mais pessoas se aproximam da janela, esperando a resposta."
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
  "O calor da caverna contrasta com o vento da montanha. Você encontra ossadas de animais enormes junto à entrada e, mais adiante, um salão tão iluminado que as moedas parecem estar pegando fogo.",
  "Uma mulher adulta de chifres dourados está sentada sobre uma pilha de almofadas. As asas ocupam quase toda a largura do assento. Ela fecha um livro quando percebe você.",
  {"azura","Outro cavaleiro?"},
  "Três homens de avental carregam bandejas. Um deles acena, satisfeito. A dragonesa indica uma cadeira.",
  {"azura","Um veio pedir minha mão. Outro veio roubar meu ouro. O terceiro achou que conseguiria as duas coisas."},
  "Ela aponta os três com a ponta da cauda.",
  {"azura","Agora fazem um excelente jantar. Quer dizer... preparam um excelente jantar."},
  "Você olha para os homens. Eles parecem vivos e bastante ocupados.",
  {"hero","A distinção é importante."},
  "Azura ri, mostrando dentes afiados.",
  {"azura","Sente. Antes que eu comece a gostar do seu medo."}
 },{
  C("Pedir ajuda para a aldeia","dragon_test"),
  C("Visitar o observatório antigo","stars_1"),
  C("Convidá-la para conversar sem falar de política","stars_5",{once="dragon_date",relation={azura=3}}),
  C("Voltar à aldeia","border")
 })
 S("dragon_test","O pedido de Azura",{
  "Azura leva você até uma abertura na rocha, de onde se avista a estrada da aldeia. Três carroças aguardam perto da bifurcação. Um mensageiro acaba de subir da serra e entrega a ela um pedido de socorro.",
  {"azura","Uma leva água, outra comida e a terceira ouro. O guarda me avisou que a passagem está cedendo. Só uma carroça pode atravessar antes que ele a interdite."},
  "Ela encosta o queixo na mão.",
  {"azura","As pessoas lá embaixo precisam de água desde ontem. Os comerciantes juram que o ouro é mais importante. O que você faria?"}
 },{
  C("Enviar a carroça de água","border",{set={dragon_ally=true},relation={azura=5},once="dragon_ally",faction={demons=5}}),
  C("Consultar a curandeira antes de decidir","border"),
  C("Oferecer ouro para comprar suprimentos","border",{cost=10,set={dragon_aid=true},once="dragon_aid",relation={azura=2}}),
  C("Voltar à caverna","dragon")
 })
 S("demoncourt","A audiência de Seraphina",{
  "O palácio de Seraphina foi escavado numa montanha escura. Chamas violetas queimam em colunas de obsidiana. Ao atravessar a última porta, você aperta a correia da bainha. Lembra-se das acusações que circulavam em Valdória.",
  "Uma mulher de chifres negros está inclinada sobre um mapa. Tem uma coroa sobre a mesa e olheiras que nenhuma magia parece ter conseguido esconder. Ao lado, dois comandantes discutem quantos dias restam de reservas.",
  {"seraphina","Deixem-nos."},
  "Ela espera os oficiais saírem. Seus olhos param no símbolo de seu pulso. Por um instante, a rainha perde a expressão de indiferença.",
  {"seraphina","Então a profecia finalmente trouxe alguém de fora."},
  "Ela abre um relatório e empurra para você uma pedra completamente apagada.",
  {"seraphina","A minha gente não está morrendo por falta de coragem. Está morrendo por falta disto."},
  "Da janela, você vê as torres escuras da fronteira. A rainha apoia os dedos no mapa.",
  {"seraphina","Se Eleonora não abrir a estação, eu abrirei. E não será com uma carta."}
 },{
  C("Ouvir a versão dela e assumir o papel de testemunha","seraphina_talk",{set={heard_seraphina=true},once="heard_seraphina",faction={demons=5}}),
  C("Mostrar a carta da curandeira","demoncourt",{requires={letter=true},set={letter_shown=true},once="show_letter",faction={demons=10}}),
  C("Mostrar o selo do antigo acordo","demoncourt",{requires={seal=true},set={seal_shown=true},once="show_seal",faction={demons=10}}),
  C("Convocar uma negociação conjunta","council",{requires=final}),
  C("Apoiar uma ofensiva pela fonte","war",{requires=final,set={demon_path=true}}),
  C("Voltar à aldeia","border")
 })
 S("council","O conselho na estação neutra",{
  "A sala da estação parece pequena demais para as duas coroas. Do lado de fora, soldados vigiam as entradas. De dentro, o murmúrio da fonte faz vibrar as pernas da mesa.",
  "Eleonora chega com Morgana. Seraphina retira as luvas sem cumprimentar ninguém. O inquisidor põe um documento com sete selos diante dos engenheiros.",
  {"inquisitor","Quem governa a fonte governa a segurança dos reinos. O templo não abrirá mão dela."},
  {"seraphina","A segurança de quais reinos?"},
  "O inquisidor aponta para as assinaturas. Seraphina bate uma pedra apagada sobre o papel. Eleonora segura o pulso de um conselheiro que tenta intervir.",
  {"eleonora","Silêncio. Quero ouvir a testemunha."},
  "Pela primeira vez, os dois exércitos esperam pelas mesmas palavras. A mesa fica quieta. Sua marca pulsa sob a manga."
 },{
  C("Apresentar as provas e fazer a dedução","deduction",{requires={ledger=true,seal=true,letter=true,source_seen=true,war_resolved=false}}),
  C("Apresentar o plano dos engenheiros e pedir garantia de Azura","peace",{requires={source_plan=true,conduit_solved=true,dragon_ally=true,war_resolved=false},set={peace_basis="technical"}}),
  C("Exigir um julgamento público do templo","royal_trial",{requires={ledger=true,war_resolved=false}}),
  C("Recusar o ultimato do inquisidor e confrontá-lo","war",{requires=final,set={council_failed=true}}),
  C("Pedir uma pausa para reunir provas","border"),
  C("Voltar a Valdória","town")
 })
 S("war","O último ultimato",{
  "Uma corneta rompe o silêncio da serra. Sobre as muralhas da estação, conjuradores do templo levantam escudos de luz. Do outro lado do desfiladeiro, as bandeiras negras de Seraphina avançam contra o vento.",
  "Você sente a ponte tremer sob as botas. Uma carroça de refugiados parou entre as fileiras. Morgana corre ao encontro dos soldados que tentam empurrá-la para fora da estrada.",
  {"morgana","Abram espaço! As armas são para defender estas pessoas, não para encurralá-las!"},
  "No alto da escadaria, o inquisidor ergue um bastão de metal. Um círculo de runas aparece atrás dele, enorme o bastante para cobrir o portão da estação.",
  {"inquisitor","Nenhuma criatura do norte tocará nesta fonte."},
  "Seraphina desembainha a espada. Chamas violetas se acendem no fio da lâmina.",
  {"seraphina","Então desça e venha impedir."},
  "Elizabeth vibra tão forte que a bainha bate contra sua perna.",
  {"elizabeth","O portão. As carroças. Olhe para as carroças!"},
  "Uma pedra cai da muralha e se parte a poucos metros da estrada. Os oficiais ainda aguardam a decisão de seus comandantes."
 },{
  C("Organizar a retirada dos civis","strategy",{set={war_started=true}}),
  C("Voltar à mesa de negociação","council",{requires=final}),
  {label="Ajudar Seraphina a tomar a estação",enemy="inquisitor",win="demon_end",flee="border",once="final_inquisitor",requires={letter=true,seal=true,source_seen=true,heard_seraphina=true,war_resolved=false}},
  C("Apresentar as provas à coroa","royal_trial",{requires={ledger=true,war_resolved=false}}),
  C("Recuar para reunir aliados","border")
 })
 S("peace","A última cláusula",{
  "A engenheira desenrola o diagrama sobre a mesa. Entre duas linhas de distribuição, uma pequena pedra azul brilha. As duas rainhas se inclinam sobre o desenho. Morgana observa a porta, onde os soldados aguardam.",
  {"eleonora","Se as cidades continuarem recebendo energia, retiro a guarda."},
  {"seraphina","E as aldeias terão acesso às válvulas. Não aceitarei outro acordo que possa ser escondido num armário."},
  "Eleonora olha para Morgana. A comandante inclina a cabeça. A rainha coloca a coroa sobre a mesa. Seraphina tira a sua e a deixa ao lado da primeira.",
  "Lá fora, as cornetas cessam por alguns instantes. A engenheira espera junto à porta da manutenção.",
  {"elizabeth","Acho que acabo de testemunhar um milagre."},
  "Ela faz uma pausa.",
  {"elizabeth","Duas rainhas na mesma sala, e nenhuma mandou cortar a cabeça da outra."}
 },{
  C("Assinar o tratado e ativar a distribuição conjunta","epilogue",{requires={conduit_solved=true,war_resolved=false},set={war_resolved=true,ending="peace"},gold=50,once="peace_end"}),
  C("Reparar o conduto antes de assinar","source_1",{requires={conduit_solved=false,war_resolved=false}}),
  C("Rever os termos com o conselho","council",{requires={war_resolved=false}}),
  C("Voltar à reconstrução","epilogue",{requires={war_resolved=true}})
 })
 S("demon_end","A estação conquistada",{
  "A bandeira do templo cai da torre. Na escadaria, o comandante derrotado entrega a chave enquanto as tropas de Seraphina ocupam as entradas. Os conjuradores recolhem os bastões.",
  "Um oficial aponta o ramal que leva a Valdória.",
  {"commander","Se desligarmos aquele, Majestade, não poderão nos ameaçar outra vez."},
  "Seraphina vira a cabeça tão depressa que o homem abaixa a mão.",
  {"seraphina","E as pessoas que moram lá? São elas que assinaram aquelas ordens?"},
  "Ele não responde. Ela recolhe a chave.",
  {"seraphina","Ninguém toca nessa válvula sem os engenheiros."},
  "Então se aproxima de você. Há fuligem em seu rosto, e uma rachadura no metal de sua armadura.",
  {"seraphina","Tenho uma estação para proteger e um povo para alimentar. Se quiser ficar ao meu lado, não precisará se ajoelhar. Precisarei que me diga quando eu estiver errada."},
  "Elizabeth murmura qualquer coisa sobre a enorme quantidade de trabalho que isso poderia dar."
 },{
  C("Aceitar o novo governo, com fornecimento garantido","epilogue",{requires={conduit_solved=true,war_resolved=false},set={war_resolved=true,ending="demons"},gold=60,once="demon_end",relation={seraphina=5}}),
  C("Defender uma administração conjunta em vez da conquista","peace",{requires={war_resolved=false},set={peace_basis="victory"}}),
  C("Reparar a rede antes de decidir","source_1",{requires={war_resolved=false}}),
  C("Retornar à vida cotidiana","epilogue",{requires={war_resolved=true}})
 })
 S("epilogue","Depois da profecia",{
  "Na manhã seguinte, uma carroça atravessa a serra sem que nenhum soldado a detenha. Atrás dela, as torres da fronteira acendem uma a uma. Da estrada, chegam gritos de moradores chamando vizinhos para ver a luz.",
  "Os sinos de Valdória respondem. Por um instante, o vale inteiro parece respirar.",
  "Depois de algum tempo, você percebe Elizabeth vibrando na bainha.",
  {"elizabeth","Sabe qual é a pior parte de sobreviver a uma grande aventura?"},
  {"hero","Qual?"},
  {"elizabeth","Alguém sempre acha que você está disponível para a próxima."},
  "Ela fica quieta.",
  {"elizabeth","Mas hoje... acho que podemos deixar esse alguém esperando."},
  "As estradas continuam abertas diante de você."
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
  "A porta do Chifre Dourado range. Uma mulher de chifres pequenos atravessa o salão equilibrando duas canecas em cada mão. A cauda empurra uma cadeira para o lugar quando um cliente se levanta.",
  {"lilith","Não, querido. A cerveja custa três moedas. O que você está imaginando custa vergonha na cara."},
  "O cliente fica vermelho. Ela distribui as canecas entre os clientes, deixa a última no balcão e percebe você.",
  {"lilith","Cara nova. Quer uma cerveja?"},
  {"elizabeth","E a dama aqui não recebe nem um cumprimento?"},
  "Lilith encara a espada, depois o seu rosto.",
  {"lilith","Uma espada falante. Claro. Como se meus clientes já não falassem demais."},
  "Ela se inclina sobre o balcão.",
  {"lilith","Duas vozes para me dar trabalho e só uma carteira. Que situação triste."},
  "Ela apoia os cotovelos no balcão, sorrindo.",
  {"lilith","Se veio beber, sente. Se veio trabalhar, arregace as mangas. Para qualquer outra intenção, comece comprando um jantar."}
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
  "Lilith vira a placa da porta após o último cliente. Coloca dois pratos sobre a mesa e se acomoda com um suspiro. Sem as botas, estica os pés sobre uma cadeira vazia.",
  {"lilith","Minha mãe tinha certeza de que eu acabaria cercada de homens ajoelhados."},
  "Ela aponta para o salão.",
  {"lilith","Aconteceu. A maioria estava procurando uma moeda debaixo das mesas."},
  "Ela ri, leva a taça aos lábios e olha para a janela. O sorriso enfraquece.",
  {"lilith","Faz três meses que não recebo uma carta dela. Meus irmãos estão lá no norte."},
  "Você observa a ponta da cauda dela bater distraidamente contra a cadeira. Lilith larga a taça.",
  {"lilith","Desculpe. Não queria estragar o jantar falando de problemas."},
  "Ela empurra o prato na sua direção, tentando recuperar o sorriso."
 },{
  C("Oferecer ajuda para localizar os parentes","winter_1",{requires={crossed=true},set={lilith_family=true},relation={lilith=3},once="lilith_family"}),
  C("Convidá-la para outro encontro","tavern",{once="lilith_date",relation={lilith=3}}),
  C("Agradecer pelo jantar","tavern")
 })
 S("tavern_end","O contrato da sociedade",{
  "Lilith abre o livro-caixa. Na esquerda, as despesas; na direita, os lucros. Entre as páginas, há uma anotação sobre o conserto de uma cama quebrada.",
  {"lilith","Cinquenta moedas. Parte dos lucros. Nada de ordens, nada de descontar bebidas e nada de levar amantes para os quartos de clientes."},
  "Ela gira a pena entre os dedos.",
  {"lilith","Tive um sócio que confundiu a taverna com um bordel. Ele durou menos que a cama."},
  {"elizabeth","Quanto tempo durou a cama?"},
  {"lilith","Tempo suficiente para ele pagar o carpinteiro."},
  "Ela assina e estende o contrato, sorrindo."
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
  "O inquisidor entra na sala com dois sacerdotes. Morgana fecha as portas atrás dele. Nas galerias, nobres cochicham entre si, e o arquivista deposita as cópias sobre a mesa.",
  {"inquisitor","O acordo jamais foi formalmente encerrado. A coroa não pode condenar o templo por proteger seus interesses."},
  "Eleonora toma a cópia do acordo e procura a última cláusula. A lamparina ilumina as palavras que determinam o fim do desvio após a guerra.",
  {"eleonora","Protegê-los de quem? De pessoas que morriam de frio enquanto abastecíamos nossas festas?"},
  "Um nobre começa a levantar a voz. Morgana bate a base da bainha contra o piso. O salão se cala.",
  "A rainha aponta o lugar reservado à testemunha.",
  {"eleonora","{hero}. Mostre-nos o que encontrou."}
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
  "Um batedor atravessa a porta quase tropeçando nos próprios pés.",
  {"guard","Estão na estrada principal!"},
  "A comandante derruba a caneca sobre o mapa enquanto marca a posição da patrulha. Do lado de fora, os moradores amarram cobertores às carroças. Os cavalos não param de bater os cascos.",
  "Um clarão distante ilumina a serra. Um soldado corre para chamar os curandeiros.",
  {"commander","A última carroça tem de sair daqui antes que eles alcancem a ponte."},
  "Ela aponta para a trilha e depois para a estrada. Os responsáveis pelas escoltas se aproximam da mesa."
 },{
  C("Conduzir os civis pela trilha","strategy_win",{requires={evac=true,passage=true},set={protected=true},once="safe_retreat",faction={demons=10},minutes=60}),
  {label="Defender a ponte",enemy="bandit",win="strategy_win",flee="border",once="bridge_battle",requires={bridge=true}},
  C("Evacuar com cobertura aérea","strategy_win",{requires={air_support=true},set={protected=true},once="air_evac",faction={demons=10},minutes=45}),
  C("Voltar e reorganizar a defesa","strategy")
 })
 S("strategy_win","A retirada segura",{
  "A última carroça atravessa a passagem. Uma mulher aperta a criança contra o peito enquanto as rodas desaparecem atrás das pedras. Só então a comandante baixa a espada.",
  "Um batedor chega e confirma que as famílias alcançaram o abrigo. Os guardas, sujos de terra, se encostam às caixas. Ninguém tem força para comemorar.",
  {"commander","Estão vivos."},
  "Ela tira o capacete. Uma senhora deixa uma tigela de caldo diante dela, depois oferece outra a você.",
  "Elizabeth permanece em silêncio até a última bandeira da escolta desaparecer."
 },{
  C("Registrar o sucesso da evacuação","border",{set={protected=true},once="bridge_reward",xp=25,xpOnce="bridge_reward",faction={demons=5}}),
  C("Voltar à aldeia","border")
 })
 S("deduction","A contradição dos documentos",{
  "O inquisidor alisa o papel diante dele.",
  {"inquisitor","A retirada da energia sempre esteve autorizada pelo acordo."},
  "O arquivista coloca a cópia do selo sobre a mesa e aponta a cláusula que fixa o prazo. Eleonora aproxima as contas de transporte. Você coloca a carta da curandeira ao lado dos dois documentos.",
  {"inquisitor","E o que, exatamente, pretende provar com isso?"},
  "Você olha para as datas. As datas dos carregamentos avançam muito além do prazo gravado no selo."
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