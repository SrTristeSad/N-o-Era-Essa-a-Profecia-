-- Campanha reescrita: prólogo, investigação, crise, escolha e consequência.
return function(W)
 local H=require("data.story_builder")(W)
 local S,C,A,V=H.S,H.C,H.A,H.V
 local live={war_resolved=false}
 local brief={briefed=true}
 local crossed={crossed=true}
 local truth={letter=true,seal=true,heard_seraphina=true}
 local final={letter=true,seal=true,heard_seraphina=true,source_seen=true,war_resolved=false}
 S("start","Prólogo — A invocação deu merda",{
  "A última coisa de que você se lembra é do peso do sono. A primeira que encontra ao despertar é o frio de um chão de mármore. Um círculo de símbolos azuis se fecha ao redor de seus pés descalços. Você está de cueca. Do outro lado, doze pessoas de túnica o encaram com a solenidade de quem esperava uma intervenção divina.",
  "A mulher de coroa dourada desce dois degraus do trono. Ao seu lado, uma cavaleira de armadura negra mantém a mão sobre a espada. O mago responsável pelo ritual folheia um livro cada vez mais depressa.",
  {"eleonora","Em nome dos sete reinos de Eldória, damos as boas-vindas ao escolhido."},
  {"hero","Escolhido para quê? E por que ninguém me ofereceu uma calça?"},
  "O mago vira o livro de cabeça para baixo. As últimas linhas da profecia parecem ter mudado. Uma marca luminosa surge em seu pulso. A rainha percebe que você não faz ideia de onde está."
 },{
  C("Perguntar quanto pagam por esse trabalho","debt_1",{set={intro_deal=true},gold=20,relation={eleonora=1}}),
  C("Exigir uma explicação antes de aceitar qualquer coisa","debt_2",{set={intro_question=true}}),
  C("Recusar o título e pedir para voltar para casa","debt_3",{set={intro_refuse=true},relation={morgana=1}})
 })
 S("castle","O castelo de Valdória",{
  "O castelo domina a cidade. Do corredor das audiências, você vê telhados, moinhos e uma extensa rede de canais que brilham com uma luz azul. Servos passam carregando relatórios. A guarda permanece mobilizada, embora os portões estejam abertos.",
  "Eleonora trabalha na sala do mapa. Morgana mantém o posto junto ao pátio, e o mago usa a antiga câmara da invocação como laboratório. Você não precisa pedir autorização para viver sua vida, mas sabe que a marca em seu pulso não desapareceu."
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
  "Uma rua de pedras claras desce até a praça. O ar cheira a pão, couro e fumaça. A água dos canais move moinhos, aquece as casas e alimenta pequenos cristais de iluminação. A cidade parece próspera até você reparar nos guardas junto aos reservatórios.",
  "A taverna Chifre Dourado fica ao lado da guilda. Nas imediações, comerciantes, aprendizes e carregadores negociam o preço da próxima refeição. É possível arranjar trabalho aqui sem aceitar a missão da coroa."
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
  "Lilith fecha a porta dos fundos da taverna. Ela espalha sobre uma mesa dois mapas: um oficial e um com nomes de aldeias que o primeiro não menciona. As asas da súcubo estão recolhidas, e seu sorriso perde a aparência de propaganda comercial.",
  {"lilith","Nasci do outro lado da serra. A estrada que aparece aberta aqui foi bloqueada há três meses. Se alguém disser que todos os refugiados são invasores, pergunte de onde vem a água que você bebe."},
  {"hero","E o que você ganha me contando isso?"},
  {"lilith","Se a estrada reabrir, o meu vinho fica mais barato. E talvez algumas pessoas consigam voltar para casa."}
 },{
  C("Pedir a rota e prometer investigar","town",{set={road_tip=true,lilith_map=true},once="lilith_map",relation={lilith=3}}),
  C("Agradecer e voltar ao salão","tavern")
 })
 S("forest","O canal exterior",{
  "A água luminosa corre sob uma ponte de madeira. Onde o canal perde pressão, uma massa gelatinosa se arrasta para fora da vala. Um slime engoliu um cristal de manutenção; a criatura cresce sempre que toca na água.",
  "Um ajudante do moinho tenta afastá-lo com uma vassoura. Se ninguém resolver o problema, a comporta ficará bloqueada e o bairro perderá parte do abastecimento."
 },{
  {label="Afastar o slime em combate",enemy="slime",win="victory",flee="town",once="slime_cleared"},
  C("Desviar a água por uma comporta","victory",{requires={slime_cleared=false},set={slime_cleared=true},xp=20,xpOnce="slime_bypass",minutes=30}),
  C("Voltar à praça","town")
 })
 S("victory","O cristal no fundo da vala",{
  "A criatura abandona o canal e se dissolve entre as raízes. O ajudante recupera o cristal. Há uma inscrição de manutenção na peça, indicando que foi retirada de uma estação do norte.",
  {"hero","Acabei de salvar o abastecimento público. Isso já conta como profecia?"},
  "O ajudante não entende a piada, mas indica onde o carregamento de cristais era recebido. Antes de seguir, você pode aceitar uma pequena recompensa ou deixar que ela seja usada no conserto."
 },{
  C("Receber a gratificação do moinho","town",{gold=8,once="mill_reward",set={road_tip=true,canal_clue=true}}),
  C("Registrar a origem do cristal","town",{set={road_tip=true,canal_clue=true},xp=10,xpOnce="mill_reward"}),
  C("Retornar ao bairro","town",{set={road_tip=true,canal_clue=true}})
 })
 S("armory","A intendência de Morgana",{
  "Morgana abre um armário de equipamento de treinamento. Ela não entrega o arsenal real a um desconhecido, mas aceita emprestar proteção suficiente para a estrada. O escudo tem marcas de uso; o casaco já passou por pelo menos três invernos.",
  {"morgana","Não confunda coragem com a incapacidade de calcular a distância de uma espada. E vista isso antes de sair do castelo."}
 },{
  C("Aceitar o escudo","armory",{item="shield",once="shield"}),
  C("Aceitar o casaco","armory",{item="coat",once="coat"}),
  C("Perguntar sobre treinamento","arena_1"),
  C("Voltar ao corredor","castle")
 })
 S("crown","O mapa dos sete reinos",{
  "Eleonora desenrola um mapa de Eldória. Sete coroas humanas compartilham uma rede de cristais e canais construída há séculos. A fonte original fica sob a serra, junto ao território demoníaco. Os relatórios recebidos nas últimas semanas anunciam falta de energia, refugiados e tropas dos dois lados.",
  {"eleonora","Os sacerdotes afirmam que Seraphina está tentando tomar a fonte. Se eu marchar sem provas, posso iniciar uma guerra que não consigo terminar. Preciso de alguém que não esteja subordinado a uma das sete coroas."},
  {"hero","E se a pessoa que vocês invocaram não for o herói da história?"},
  {"eleonora","Então espero que seja inteligente o bastante para voltar com a verdade."}
 },{
  C("Aceitar a investigação oficial","town",{once="crown_job",set={crown_job=true,road_tip=true,permit=true},faction={crown=10},gold=15}),
  C("Investigar por conta própria","town",{set={road_tip=true,permit=true}}),
  C("Entregar as provas à rainha","royal_trial",{requires=final}),
  C("Voltar ao castelo","castle")
 })
 V("crown",{letter=true},"Você já tem em mãos um relato direto da fronteira. A rainha deixa de tratar a crise como um rumor.")
 S("guild","A guilda dos aventureiros",{
  "O mestre da guilda recusa o título de escolhido e exige que você assine o mesmo formulário que todos os outros. Os contratos incluem escolta, treinamento e serviços à cidade. Uma caravana aguarda autorização para viajar à fronteira.",
  "Ao contrário da coroa, a guilda paga por trabalho realizado. Sua fama pode abrir portas, mas não substitui os resultados."
 },{
  C("Aceitar a escolta da caravana","road",{set={escort=true,road_tip=true},requires={war_resolved=false},minutes=45}),
  C("Treinar força (10 ouro)","guild",{cost=10,stat={str=1},once="train_str",minutes=120}),
  C("Estudar fundamentos arcanos (12 ouro)","guild",{cost=12,stat={int=2},item="staff",once="train_int",minutes=120}),
  C("Inscrever-se no torneio","arena_1"),
  C("Ajudar na manutenção dos canais","sewer_1"),
  C("Voltar à praça","town")
 })
 S("market","O mercado da praça",{
  "Bancas de madeira ocupam o centro da cidade. Um padeiro discute com uma mercadora sobre o custo do transporte. A cada dia de tensão na fronteira, a comida e as poções ficam mais caras. O comerciante mostra o preço antes de aceitar sua compra."
 },{
  C("Comprar pão","market",{price=3,item="bread"}),
  C("Comprar poção","market",{price=8,item="potion"}),
  C("Comprar casaco","market",{price=15,item="coat"}),
  C("Fazer uma refeição (4 ouro)","market",{cost=4,food=35,minutes=20}),
  C("Voltar à praça","town")
 })
 S("archive","O arquivo real",{
  "O arquivista compara seu passe com a lista de pesquisadores. Ele admite que a história oficial da fonte possui lacunas: a primeira guerra terminou há mil anos, mas parte dos registros foi transferida para o templo. Há documentos públicos que podem ser examinados sem invadir lugar algum.",
  "Para sustentar uma acusação, você precisa cruzar documentos, testemunhos e a própria estrutura da fonte. Um relato isolado não basta."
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
  "Uma tabela antiga registra o envio de cristais da estação da serra para Valdória. Os primeiros carregamentos estavam previstos no acordo de emergência, mas as remessas continuaram mesmo depois de o prazo terminar. A assinatura do templo aparece em cada recibo posterior.",
  "Isso demonstra que houve transporte depois do prazo, não quem autorizou a mudança. Você faz uma cópia para comparar com outros documentos."
 },{
  C("Guardar uma cópia","archive",{item="ledger",set={ledger=true},once="ledger"}),
  C("Retornar à mesa do arquivista","archive")
 })
 S("clue_room","A inscrição das três portas",{
  "O arquivista abre uma caixa de fragmentos de pedra. Neles, a oração da primeira estação descreve três elementos: primeiro a raiz que bebe, depois a chama que ilumina e, por fim, o vento que leva a palavra.",
  "O texto servia como instrução de manutenção disfarçada de liturgia. Ao lado dele há uma figura de três discos. Você pode levar a sequência anotada, sem depender da memória."
 },{
  C("Registrar a inscrição no diário","archive",{set={clue=true},once="clue"}),
  C("Retornar ao arquivo","archive")
 })
 S("map_room","O mapa rasurado",{
  "O mapa mais antigo mostra uma estação sob as ruínas e uma trilha de manutenção que cruza a serra sem passar pelo posto militar. As linhas de fornecimento seguem para os dois lados da fronteira. No mapa atual, a linha demoníaca desapareceu.",
  "A diferença não prova que a outra linha foi destruída, mas oferece uma forma de verificar o que aconteceu."
 },{
  C("Copiar a rota de manutenção","archive",{set={passage=true,road_tip=true},once="passage"}),
  C("Voltar ao arquivo","archive")
 })
 S("road","A estrada da fronteira",{
  "A estrada termina diante de uma barreira improvisada. Um capitão mercenário exige pagamento de uma caravana que transporta alimentos. Ele usa um selo do templo, não o brasão da guarda real.",
  "A mercadora reconhece sua insígnia de aventureiro e tenta chamar sua atenção para uma carta escondida sob o assento. Se você resolver a passagem, ela poderá explicar por que as aldeias do outro lado deixaram de receber suprimentos."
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
  "A mercadora abre a carta. O texto é de uma curandeira da fronteira: há três meses os cristais das aldeias demoníacas começaram a perder carga. Os pedidos de reposição foram devolvidos, embora os registros afirmem que as entregas ocorreram.",
  "Ela pede que você leve o original ou uma cópia à emissária de Seraphina. O documento explica a migração, mas não identifica o responsável. Você precisará descobrir por que os registros e a realidade divergem."
 },{
  C("Aceitar a carta","road_saved",{item="letter",set={letter=true},once="letter",xp=15,xpOnce="letter"}),
  C("Escoltar a carga até a fronteira","cargo_1"),
  C("Cruzar a serra pela trilha da caravana","border",{requires={letter=true},set={crossed=true},minutes=90}),
  C("Voltar a Valdória","town",{minutes=60})
 })
 S("ruins","A estação enterrada",{
  "Os pilares sob a serra carregam os mesmos símbolos do círculo que o trouxe a Eldória. A marca em seu pulso esquenta. Elizabeth reconhece o lugar: ela foi forjada para guardar os mecanismos de uma rede compartilhada.",
  "Uma porta de três discos protege a sala de registros. Uma sentinela de pedra permanece imóvel no corredor lateral. Você pode operar a fechadura ou tentar passar pelo guardião."
 },{
  C("Examinar a fechadura","puzzle1"),
  {label="Enfrentar a sentinela",enemy="sentinel",win="vault",flee="archive",once="sentinel"},
  C("Retornar à biblioteca","archive")
 })
 A("ruins",C("Entrar pela porta já aberta","vault",{requires={puzzle_solved=true}}))
 A("ruins",C("Entrar pelo corredor liberado","vault",{requires={sentinel=true}}))
 S("puzzle1","A porta de água, fogo e vento",{
  "Os discos estão desalinhados. Uma inscrição na moldura explica que a primeira posição determina a direção da válvula principal. A oração copiada no arquivo pode indicar a sequência.",
  "Você pode operar cada posição separadamente. A porta não consome nenhuma chave."
 },{
  C("Girar o primeiro disco para água","puzzle2"),
  C("Girar o primeiro disco para fogo","puzzle_fail"),
  C("Girar o primeiro disco para vento","puzzle_fail"),
  C("Voltar às ruínas","ruins")
 })
 S("puzzle2","A segunda posição",{
  "A água corre por um canal interno. A primeira trava cede. O segundo disco passa a aceitar movimento. Elizabeth permanece em silêncio para não confundir sua memória."
 },{
  C("Girar para vento","puzzle_fail"),
  C("Girar para fogo","puzzle3"),
  C("Girar para água","puzzle_fail"),
  C("Recuar e recomeçar","puzzle1")
 })
 S("puzzle3","O último símbolo",{
  "Uma luz amarela ilumina a moldura. O mecanismo aguarda o terceiro elemento. Se errar, a pressão se libera e os três discos retornam às posições iniciais."
 },{
  C("Girar para fogo","puzzle_fail"),
  C("Girar para água","puzzle_fail"),
  C("Girar para vento","vault",{set={puzzle_solved=true},xp=25,xpOnce="puzzle_reward"}),
  C("Recomeçar","puzzle1")
 })
 S("puzzle_fail","A válvula se fecha",{
  "O mecanismo libera um suspiro de ar e os discos retornam às posições iniciais. Nada foi destruído. Elizabeth comenta que a maioria das catástrofes de Eldória começou com alguém que não leu as instruções.",
  {"hero","Muito obrigado pelo apoio emocional."}
 },{
  C("Tentar novamente","puzzle1",{minutes=10}),
  C("Consultar a inscrição no arquivo","clue_room"),
  C("Voltar às ruínas","ruins")
 })
 S("vault","O selo do primeiro acordo",{
  "A sala conserva uma placa de metal e uma rede em miniatura. A placa estabelece que a fonte pertence aos povos dos dois lados da serra. Uma cláusula permite redirecionamento temporário em caso de guerra; outra determina que ele termine quando a emergência acabar.",
  "Uma segunda inscrição registra que o templo manteve a derivação depois do prazo. A placa não tem a assinatura de Seraphina nem dos governantes atuais. A marca no seu pulso corresponde ao selo de uma testemunha neutra, alguém que não pertence a nenhuma das sete coroas.",
  {"hero","Então me chamaram para abrir uma porta, não para matar uma rainha."},
  {"elizabeth","Aparentemente, ninguém leu a parte da profecia que dizia testemunha."}
 },{
  C("Guardar a cópia do selo","vault",{item="seal",set={seal=true},once="seal",xp=35,xpOnce="seal_xp"}),
  C("Seguir para a fonte e verificar as válvulas","source_1",{requires={letter=true,seal=true,crossed=true},set={source_seen=true}}),
  C("Levar o selo ao arquivo","archive"),
  C("Voltar à fronteira","border",{requires={crossed=true}}),
  C("Voltar à cidade","town")
 })
 S("border","A aldeia da fronteira",{
  "Você cruza a serra e encontra casas construídas ao redor de um antigo reservatório. Os moradores têm chifres, caudas ou marcas de magia; alguns não se distinguem dos habitantes de Valdória. A maioria está ocupada carregando água, não preparando armas.",
  "Uma curandeira recebe os viajantes. Ela explica que a falta de energia tornou o inverno perigoso. A emissária de Seraphina vem à aldeia receber os relatórios, e poderá conduzir você até a rainha."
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
  "A caverna abriga moedas, livros, instrumentos e uma quantidade desconcertante de utensílios de cozinha. Azura assume uma forma humanoide, com chifres, cauda e asas recolhidas. Três antigos pretendentes voluntariamente trabalham no salão em troca de abrigo.",
  {"azura","Todo cavaleiro que vem aqui quer meu tesouro ou minha mão. Você veio por qual?"},
  {"hero","Pretendo sair com a minha cabeça. O resto podemos negociar."},
  "Ela ri. Ao contrário das cortes, Azura guarda lembranças de épocas anteriores à guerra. Ela pode ter visto os primeiros carregamentos saírem da serra."
 },{
  C("Pedir ajuda para a aldeia","dragon_test"),
  C("Visitar o observatório antigo","stars_1"),
  C("Convidá-la para conversar sem falar de política","stars_5",{once="dragon_date",relation={azura=3}}),
  C("Voltar à aldeia","border")
 })
 S("dragon_test","O pedido de Azura",{
  "Azura conhece uma rota que permitiria transportar suprimentos durante a crise. Contudo, não quer entregar seu nome a um exército sem saber como será usado. Ela pede uma demonstração de prioridades: a aldeia tem pouca água e só uma carroça pode passar antes de escurecer.",
  {"azura","O ouro alimenta a ambição. A comida alimenta o corpo. A água mantém ambos vivos. Diga-me qual problema pretende resolver primeiro."}
 },{
  C("Enviar a carroça de água","border",{set={dragon_ally=true},relation={azura=5},once="dragon_ally",faction={demons=5}}),
  C("Consultar a curandeira antes de decidir","border"),
  C("Oferecer ouro para comprar suprimentos","border",{cost=10,set={dragon_aid=true},once="dragon_aid",relation={azura=2}}),
  C("Voltar à caverna","dragon")
 })
 S("demoncourt","A audiência de Seraphina",{
  "A rainha demoníaca recebe você em uma sala de pedra sem ornamentos luxuosos. Seraphina veste um manto vermelho sobre uma roupa de viagem. Um mapa de poços secos ocupa a mesa. Ela observa a marca de testemunha em seu pulso antes de tocar no relatório.",
  {"seraphina","A coroa de Valdória mandou um herói? Pensei que mandaria outro ultimato."},
  {"hero","Eu também esperava uma explicação melhor. Até agora só ganhei uma espada tagarela."},
  "Seraphina apresenta a demanda de seu povo: reabrir a rede antiga. Não quer destruir os canais humanos, mas ameaça tomar a estação se ninguém negociar. O prazo não é uma profecia; é a reserva que resta."
 },{
  C("Ouvir a versão dela e assumir o papel de testemunha","seraphina_talk",{set={heard_seraphina=true},once="heard_seraphina",faction={demons=5}}),
  C("Mostrar a carta da curandeira","demoncourt",{requires={letter=true},set={letter_shown=true},once="show_letter",faction={demons=10}}),
  C("Mostrar o selo do antigo acordo","demoncourt",{requires={seal=true},set={seal_shown=true},once="show_seal",faction={demons=10}}),
  C("Convocar uma negociação conjunta","council",{requires=final}),
  C("Apoiar uma ofensiva pela fonte","war",{requires=final,set={demon_path=true}}),
  C("Voltar à aldeia","border")
 })
 S("council","O conselho na estação neutra",{
  "As delegações encontram-se na antiga estação, e não em um dos palácios. Eleonora trouxe Morgana; Seraphina trouxe sua emissária; a guilda acompanha como observadora. O inquisidor do templo exige que a rede permaneça sob sua administração.",
  "A discussão é concreta: reabrir as válvulas sem cortar a energia das cidades, definir quem supervisionará a distribuição e impedir que qualquer lado retome o monopólio. A marca de testemunha permite que você autorize o mecanismo, mas não que obrigue os povos a aceitar uma proposta.",
  {"hero","Então ninguém me contratou para ganhar uma guerra. Contrataram para evitar que uma reunião vire uma guerra."}
 },{
  C("Apresentar as provas e fazer a dedução","deduction",{requires={ledger=true,seal=true,letter=true,source_seen=true,war_resolved=false}}),
  C("Apresentar o plano dos engenheiros e pedir garantia de Azura","peace",{requires={source_plan=true,conduit_solved=true,dragon_ally=true,war_resolved=false},set={peace_basis="technical"}}),
  C("Exigir um julgamento público do templo","royal_trial",{requires={ledger=true,war_resolved=false}}),
  C("Recusar o ultimato do inquisidor e confrontá-lo","war",{requires=final,set={council_failed=true}}),
  C("Pedir uma pausa para reunir provas","border"),
  C("Voltar a Valdória","town")
 })
 S("war","O último ultimato",{
  "As forças dos dois lados ocupam as entradas da estação. O inquisidor ordena que o conduto permaneça bloqueado até que os refugiados aceitem retornar. Eleonora se recusa a marchar contra as aldeias sem uma última tentativa de negociação. Seraphina, por sua vez, prepara uma ofensiva limitada à fortaleza da rede.",
  "Você já conhece o que está em jogo. Pode proteger as rotas civis, negociar o controle compartilhado, apoiar a rainha demoníaca ou levar a disputa ao julgamento humano. Nenhum caminho resolve tudo por si só."
 },{
  C("Organizar a retirada dos civis","strategy",{set={war_started=true}}),
  C("Voltar à mesa de negociação","council",{requires=final}),
  {label="Ajudar Seraphina a tomar a estação",enemy="inquisitor",win="demon_end",flee="border",once="final_inquisitor",requires={letter=true,seal=true,source_seen=true,heard_seraphina=true,war_resolved=false}},
  C("Apresentar as provas à coroa","royal_trial",{requires={ledger=true,war_resolved=false}}),
  C("Recuar para reunir aliados","border")
 })
 S("peace","A última cláusula",{
  "A acusação contra o monopólio é aceita por representantes dos dois lados. Os engenheiros propõem um fornecimento mínimo garantido e uma fiscalização compartilhada. Ainda há pessoas contrárias, mas as delegações concordam em retirar as tropas da estação se o sistema voltar a funcionar.",
  "Eleonora coloca a coroa sobre a mesa. Seraphina faz o mesmo. Elizabeth pede que seu nome apareça entre as testemunhas. Falta sua decisão, e falta uma garantia técnica: assinar enquanto o conduto permanece partido seria prometer água sem ter uma torneira funcionando."
 },{
  C("Assinar o tratado e ativar a distribuição conjunta","epilogue",{requires={conduit_solved=true,war_resolved=false},set={war_resolved=true,ending="peace"},gold=50,once="peace_end"}),
  C("Reparar o conduto antes de assinar","source_1",{requires={conduit_solved=false,war_resolved=false}}),
  C("Rever os termos com o conselho","council",{requires={war_resolved=false}}),
  C("Voltar à reconstrução","epilogue",{requires={war_resolved=true}})
 })
 S("demon_end","A estação conquistada",{
  "O último comandante do templo entrega a chave da fortaleza. Seraphina não permite que os soldados destruam os canais humanos. Ainda assim, a vitória coloca a rede sob uma única coroa, e a confiança de Valdória dependerá das garantias que forem oferecidas.",
  {"seraphina","Posso governar a estação sem pedir licença aos homens que a roubaram. Mas não pretendo condenar seus filhos à sede."},
  "Ela oferece a você um lugar na administração e uma casa em seu território. A proposta não é uma obrigação."
 },{
  C("Aceitar o novo governo, com fornecimento garantido","epilogue",{requires={conduit_solved=true,war_resolved=false},set={war_resolved=true,ending="demons"},gold=60,once="demon_end",relation={seraphina=5}}),
  C("Defender uma administração conjunta em vez da conquista","peace",{requires={war_resolved=false},set={peace_basis="victory"}}),
  C("Reparar a rede antes de decidir","source_1",{requires={war_resolved=false}}),
  C("Retornar à vida cotidiana","epilogue",{requires={war_resolved=true}})
 })
 S("epilogue","Depois da profecia",{
  "A retirada das tropas permite que as primeiras caravanas atravessem a serra sem escolta militar. Não é o fim dos problemas de Eldória. É o começo de uma época em que a fonte pode ser administrada sem que a próxima colheita dependa de uma ameaça.",
  "Você ainda carrega suas lembranças, seus equipamentos e as consequências das suas decisões. Pela primeira vez, ninguém tem uma missão urgente para lhe impor."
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
  "Um mensageiro chega carregando três despachos. O primeiro fala em colheitas perdidas. O segundo chama os refugiados de invasores. O terceiro, que ele tenta esconder, é uma ordem para não publicar o relato da curandeira.",
  "Você não sabe se o homem concorda com a ordem ou apenas teme perder o emprego. Ele se afasta da multidão quando percebe que você leu o selo do envelope."
 },{
  C("Conversar em particular com o mensageiro","witness"),
  C("Levar a informação à guilda","guild",{set={road_tip=true}}),
  C("Voltar à praça","town")
 })
 S("witness","A ordem assinada",{
  "O mensageiro admite que recebe versões diferentes dos mesmos relatórios. A ordem de omitir as aldeias partiu de um escritório do templo, e não da rainha. Ele guarda o original porque teme ser acusado de falsificação.",
  "Você pode oferecer proteção em troca de uma cópia, mas não pode garantir que o testemunho será bem recebido por todos."
 },{
  C("Pedir uma cópia e respeitar a identidade dele","town",{set={witness=true,road_tip=true},once="witness",faction={guild=5}}),
  C("Apenas anotar o que ouviu","town",{set={road_tip=true}}),
  C("Deixar o homem em paz","town")
 })
 S("tavern","O Chifre Dourado",{
  "Lilith administra a taverna com a precisão de uma general. A súcubo adulta conhece quase todos os comerciantes da praça e mantém um livro de despesas que não admite magia contábil. Viajantes trazem notícias da serra e refeições custam menos quando as estradas estão abertas.",
  "Há trabalho para quem precisa de ouro, um quarto para quem precisa descansar e conversas que talvez sejam mais úteis que os sermões do templo."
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
  "Depois do último cliente, Lilith serve duas porções e senta do outro lado da mesa. Ela conta que deixou o norte antes do bloqueio e economizou durante anos para abrir o Chifre Dourado. A mãe e os irmãos continuam na região.",
  {"lilith","As pessoas acham que uma súcubo consegue tudo piscando os olhos. Queria ver uma delas tentando pagar o fornecedor de cerveja."},
  {"hero","Confesso que esperava uma vida de aventuras com menos boletos."},
  "Ela ri. A conversa deixa de ser uma negociação, embora nenhum dos dois precise prometer mais do que deseja."
 },{
  C("Oferecer ajuda para localizar os parentes","winter_1",{requires={crossed=true},set={lilith_family=true},relation={lilith=3},once="lilith_family"}),
  C("Convidá-la para outro encontro","tavern",{once="lilith_date",relation={lilith=3}}),
  C("Agradecer pelo jantar","tavern")
 })
 S("tavern_end","O contrato da sociedade",{
  "Lilith divide o livro-caixa em duas colunas. O investimento compra uma participação, não a propriedade da vida dela. Os lucros dependem do comércio, os quartos precisam de reparos e alguém precisa lavar as canecas.",
  {"lilith","Se o herói quebrar uma cadeira, o sócio paga. Se o sócio quebrar um coração, isso não está no contrato."},
  {"hero","Pelo menos é um contrato mais claro que a profecia."}
 },{
  C("Voltar ao salão","tavern"),
  C("Consultar as contas","tavern_profit"),
  C("Sair para outra aventura","town")
 })
 S("tavern_profit","O livro-caixa da taverna",{
  "O contador registra receitas e despesas diariamente. A crise reduz o movimento e encarece os ingredientes. Lilith separa a sua parte em uma caixa e oferece o saldo disponível."
 },{
  C("Retirar os lucros acumulados","tavern",{collect=true}),
  C("Deixar os lucros na caixa","tavern")
 })
 S("royal_trial","O julgamento da coroa",{
  "Eleonora convoca uma audiência restrita. Morgana impede que as provas saiam da sala sem cópias. O inquisidor sustenta que a emergência de mil anos nunca foi formalmente encerrada. O argumento depende de documentos que a própria instituição controla.",
  "Você precisa demonstrar que o redirecionamento deixou de ser uma proteção temporária e se tornou um monopólio. A rainha se compromete a julgar os responsáveis, mas exige um plano para preservar o abastecimento de seu povo."
 },{
  C("Apresentar a testemunha e a cronologia","royal_reform",{requires={witness=true,chronicle_evidence=true,seal=true,letter=true,source_seen=true,war_resolved=false},set={trial_proved=true}}),
  C("Apresentar os pagamentos e registros autenticados","royal_reform",{requires={temple_payments=true,chronicle_evidence=true,seal=true,source_seen=true,heard_seraphina=true,war_resolved=false},set={trial_proved=true}}),
  C("Solicitar uma negociação com Seraphina","council",{requires=final}),
  C("Voltar ao arquivo para reunir provas","archive"),
  C("Voltar ao castelo","castle")
 })
 S("royal_reform","Uma coroa sem monopólio",{
  "A rainha reconhece publicamente que seus antecessores violaram o acordo. A guarda retira o templo da administração da rede. Ela propõe uma supervisão civil de Valdória, com assentos para as aldeias demoníacas e direito de inspeção.",
  "Seraphina aceita discutir essa proposta se o fornecimento mínimo for garantido. A reforma preserva a coroa humana, mas não restaura a confiança automaticamente."
 },{
  C("Concluir a reforma e fiscalizar o fornecimento","epilogue",{requires={trial_proved=true,conduit_solved=true,war_resolved=false},set={war_resolved=true,ending="crown"},gold=55,once="crown_end"}),
  C("Reparar a rede antes da reforma","source_1",{requires={conduit_solved=false,war_resolved=false}}),
  C("Propor o tratado entre as coroas","peace",{requires={war_resolved=false},set={peace_basis="reform"}}),
  C("Voltar ao conselho","council",{requires={war_resolved=false}}),
  C("Acompanhar a reconstrução","epilogue",{requires={war_resolved=true}})
 })
 S("seraphina_talk","O que a rainha não escreveu",{
  "Seraphina leva você até uma janela. Ao longe, os cristais das torres da fronteira piscam. Ela explica que sua mãe negociou reposições durante décadas. Os pedidos foram aceitos nos relatórios e recusados na prática. O atual bloqueio começou quando as reservas de Valdória foram ampliadas.",
  {"seraphina","Eu não preciso que você me ache boa. Preciso que olhe o que está acontecendo e decida se a explicação dos sacerdotes faz sentido."},
  {"hero","Posso começar por algo mais fácil. Onde fica a fonte?"},
  "Ela aponta as ruínas na serra e oferece uma guia. O que você encontrar lá poderá confirmar ou desmentir o relato."
 },{
  C("Pedir a rota das ruínas","ruins",{set={heard_seraphina=true,passage=true},once="seraphina_route",minutes=60}),
  C("Voltar ao arquivo para comparar documentos","archive",{set={heard_seraphina=true,permit=true}}),
  C("Retornar à sala da audiência","demoncourt",{set={heard_seraphina=true}})
 })
 S("strategy","O posto de defesa",{
  "A comandante da aldeia tem dois mapas: o das rotas de fuga e o das estradas por onde as tropas podem avançar. O principal objetivo é manter os civis vivos. A ponte precisa de reforços, o celeiro está quase vazio e o abrigo do norte só funciona se receber suprimentos.",
  "Você pode concentrar esforços em uma rota de defesa, negociar uma escolta ou recorrer a alianças que já conquistou."
 },{
  C("Fortificar a ponte","strategy_report",{set={bridge=true},once="bridge",minutes=120}),
  C("Preparar a evacuação","strategy_report",{set={evac=true},once="evac",minutes=90}),
  C("Pedir cobertura de Azura","strategy_report",{requires={dragon_ally=true},set={air_support=true},once="air_support"}),
  C("Organizar os suprimentos","relief_1"),
  C("Voltar à aldeia","border")
 })
 S("strategy_report","O relatório dos batedores",{
  "Os batedores atualizam o mapa. Os mercenários ocupam a estrada principal. Se a ponte estiver defendida, a patrulha poderá atrasá-los; se a trilha de manutenção estiver livre, os civis podem sair sem confronto. Uma dragonesa poderia cobrir a última parte do percurso.",
  "A melhor estratégia depende do que você preparou antes, não de uma resposta universal."
 },{
  C("Conduzir os civis pela trilha","strategy_win",{requires={evac=true,passage=true},set={protected=true},once="safe_retreat",faction={demons=10},minutes=60}),
  {label="Defender a ponte",enemy="bandit",win="strategy_win",flee="border",once="bridge_battle",requires={bridge=true}},
  C("Evacuar com cobertura aérea","strategy_win",{requires={air_support=true},set={protected=true},once="air_evac",faction={demons=10},minutes=45}),
  C("Voltar e reorganizar a defesa","strategy")
 })
 S("strategy_win","A retirada segura",{
  "A última carroça atravessa a passagem. Os guardas recolhem as ferramentas e os curandeiros conferem os nomes das famílias. A ameaça militar não acabou, mas uma parte da população já não está exposta.",
  "A comandante anota a rota usada e envia o relatório aos dois governos. Essa informação será útil se houver uma negociação na estação."
 },{
  C("Registrar o sucesso da evacuação","border",{set={protected=true},once="bridge_reward",xp=25,xpOnce="bridge_reward",faction={demons=5}}),
  C("Voltar à aldeia","border")
 })
 S("deduction","A contradição dos documentos",{
  "O inquisidor afirma que a derivação de energia sempre fez parte do acordo. Você coloca o selo sobre a mesa: ele prevê uma medida temporária. As contas registram carregamentos depois do prazo; a carta descreve a escassez contemporânea. A conclusão precisa respeitar o que esses registros realmente demonstram.",
  "Se você acusar uma pessoa de um ato que as provas não identificam, dará ao inquisidor a oportunidade de rejeitar o restante do argumento."
 },{
  C("Demonstrar que a derivação continuou além do prazo e exigir auditoria","peace",{requires={ledger=true,seal=true,letter=true,war_resolved=false},set={public_proof=true,peace_basis="documents"},xp=35,xpOnce="deduction_reward"}),
  C("Afirmar que todo sacerdote participou do roubo original","deduction_fail"),
  C("Afirmar que Seraphina nunca cometeu erros","deduction_fail"),
  C("Pedir uma pausa","council")
 })
 S("deduction_fail","Uma acusação não é uma prova",{
  "O representante da guilda pede que você indique o documento que demonstra a afirmação. O selo trata da rede, não da conduta de todas as pessoas que vivem em Eldória. A acusação extrapola as evidências.",
  "Eleonora suspende a sessão por alguns minutos. Você pode corrigir a linha de raciocínio sem perder os documentos."
 },{
  C("Reexaminar a sequência de fatos","deduction",{minutes=15}),
  C("Voltar ao arquivo","archive"),
  C("Retomar o conselho","council")
 })
end