-- Ato I: chegada, cidade, primeiros sinais e saída para a fronteira (35 cenas).
return function(W)
 local H=require("data.story_builder")(W)
 local S,C,A,V=H.S,H.C,H.A,H.V
 S("debt_1","Um lugar desconhecido",{
  "A mulher de coroa olha para os outros sacerdotes.",
  {"eleonora","Deixem-nos. Todos, menos você."},
  "Ela aponta para o mago. As pessoas recolhem os livros e apagam parte das velas. A cavaleira tira um manto dos ombros e o estende em sua direção. Você o aperta contra o corpo.",
  {"eleonora","Meu nome é Eleonora. Estamos em Valdória."},
  {"hero","Eu nunca ouvi falar desse lugar."},
  "Ela observa o mago, que mantém os olhos baixos.",
  {"eleonora","Imaginei que não. Venha. Não precisamos continuar essa conversa no chão."},
  "A cavaleira indica a porta de uma sala menor. Sobre uma cadeira, um criado deixa uma muda de roupa e uma bolsa com algumas moedas."
 },{C("Vestir as roupas e pegar a bolsa","debt_4",{starterKit=true,set={intro_funded=true},gold=20,once="intro_funded"})})
 S("debt_2","O erro do mago",{
  "Você ergue a mão quando o mago se aproxima. Ele para tão depressa que quase deixa o livro cair.",
  {"hero","Não chega perto de mim."},
  "Por um instante, ninguém se move. A mulher de coroa dispensa os sacerdotes com um gesto.",
  {"mage","O ritual deveria trazer o campeão..."},
  {"hero","Que ritual?"},
  "O mago engole em seco. Vira o livro para mostrar uma linha de símbolos que você não reconhece.",
  {"mage","A profecia falava de alguém que não pertencesse às sete coroas. Nós pensamos que..."},
  "Ele não termina a frase. A cavaleira traz roupas e as coloca ao alcance da sua mão, sem tentar tocá-lo."
 },{C("Pegar as roupas e seguir a cavaleira","debt_4",{starterKit=true,relation={morgana=1}})})
 S("debt_3","O direito de ir embora",{
  "Você corre para a porta. Um guarda atravessa a lança na sua frente. O metal brilha a poucos centímetros do peito.",
  {"eleonora","Abra a passagem!"},
  "O homem obedece. Você alcança o corredor e para diante de uma janela. Lá embaixo, muralhas cercam uma cidade que não se parece com nada que conhece. Uma criatura alada cruza o céu entre duas torres.",
  "Seus joelhos enfraquecem. Você se apoia na pedra.",
  {"hero","Eu quero ir pra casa."},
  "A cavaleira se aproxima devagar, com um manto dobrado nos braços.",
  {"morgana","Eu sei. Mas venha para dentro. Está frio, e você está tremendo."},
  "Ela deixa o manto sobre o parapeito e espera."
 },{C("Pegar o manto e voltar para dentro","debt_4",{starterKit=true,relation={eleonora=1}})})
 S("debt_4","A espada que acordou",{
  "Na sala ao lado, você termina de vestir a túnica e a calça que trouxeram. A cavaleira deixa um saco de provisões junto à cadeira. O mago espera até você se acomodar.",
  {"mage","Desculpe. Fomos nós que trouxemos você para cá."},
  {"hero","Então me leva de volta."},
  "Ele abre a boca, fecha novamente e procura o livro sobre a mesa. A ardência no seu pulso recomeça. Uma vitrine coberta de poeira estala atrás dele.",
  "Uma espada treme dentro da vitrine.",
  {"elizabeth","Finalmente!"},
  "Você recua tão depressa que bate a perna na cadeira.",
  {"hero","Quem falou isso?"},
  {"elizabeth","Eu. Aqui. Atrás do vidro. Meu nome é Elizabeth, a propósito."},
  "O mago olha para a arma, depois para você. Abre a vitrine com uma chave que trazia no pescoço.",
  {"mage","Ela não fala desde antes de meu avô nascer."},
  {"elizabeth","E, aparentemente, os netos dele continuam incompetentes."},
  "Você não sabe se deve tocar na espada ou sair correndo outra vez."
 },{
  C("Aceitar Elizabeth como companheira","debt_5",{item="sword",once="sword",set={sword=true,sword_willing=true}}),
  C("Levá-la emprestada até resolver o problema","debt_5",{item="sword",once="sword",set={sword=true,sword_loan=true}}),
  C("Voltar com Elizabeth à câmara de invocação","debt_6",{requires={sword=true}})
 })
 S("debt_5","Uma cavaleira e um inconveniente",{
  "Elizabeth pesa menos do que parecia. Quando você tenta prender a bainha à cintura, ela escorrega e bate no joelho.",
  {"elizabeth","Com cuidado! Eu sou uma relíquia, não um saco de batatas."},
  "Morgana segura a correia antes que você derrube a arma.",
  {"morgana","Assim."},
  "Ela aperta a fivela e lhe entrega um papel dobrado.",
  {"morgana","Mostre isto aos guardas. E não ande por aí apontando a espada para os outros."},
  "Você observa a bainha. Ainda não se acostumou à ideia de carregar uma coisa que reclama quando é carregada."
 },{C("Perguntar ao mago como voltar para casa","debt_6",{set={morgana_met=true}})})
 S("debt_6","O portal fechado",{
  "O mago espalha giz sobre o mármore e redesenha parte do círculo. Pede que você fique no centro. As velas se inclinam como se uma corrente de ar as puxasse para dentro.",
  "Por um instante, você acha reconhecer o contorno de uma janela. Dá um passo na direção dela. A imagem se apaga, e o chão volta a ser apenas pedra.",
  {"hero","Faz de novo."},
  "O mago tenta. Nada acontece. Toca um cristal, e ele se parte entre os dedos.",
  {"mage","A energia não chega. A marca está ligada à antiga estação da serra."},
  {"hero","Você me trouxe até aqui. Tem que conseguir me levar de volta."},
  "Ele fecha os olhos por um instante.",
  {"mage","Eu vou tentar."},
  "Elizabeth rompe o silêncio.",
  {"elizabeth","Então vamos precisar encontrar essa estação."}
 },{
  C("Pedir autorização para pesquisar a rede antiga","debt_7",{set={briefed=true,permit=true}}),
  C("Rever a situação e voltar ao corredor","castle",{requires={briefed=true}})
 })
 S("debt_7","A porta aberta",{
  "Um escriba mergulha a pena no tinteiro.",
  {"guard","Nome?"},
  {"hero","{hero}."},
  "Ele escreve devagar, pergunta como se pronuncia e seca a tinta com areia. O papel recebe o selo da rainha.",
  "Eleonora espera perto da porta.",
  {"eleonora","Este documento lhe dá acesso ao castelo e aos arquivos. Ninguém vai prendê-lo por ser estrangeiro."},
  "Ela olha pela janela. A praça parece distante, mas você consegue ouvir um sino e o barulho das carroças.",
  {"eleonora","Se descobrir alguma coisa sobre a estação, venha me procurar."},
  "Do outro lado do corredor, a luz do dia entra pelo portão aberto."
 },{
  C("Falar com a rainha sobre a missão","crown",{set={permit=true,briefed=true}}),
  C("Preparar-me no castelo","castle",{set={permit=true,briefed=true}}),
  C("Descer para a cidade","town",{set={permit=true,briefed=true},minutes=30})
 })
 -- O torneio é uma oportunidade de aprender, ganhar dinheiro e conquistar a guilda.
 S("arena_1","O torneio de outono",{
  "Um homem de barba curta termina de amarrar as luvas. Acima da entrada da arena, uma faixa anuncia o torneio de outono.",
  {"boris","É esse o estrangeiro de quem tanto falam?"},
  "Ele olha para sua espada, para suas botas e volta a olhar para a espada.",
  {"boris","Espero que saiba usá-la."},
  "Um treinador, sentado junto aos escudos de madeira, ri e chama você com um gesto."
 },{
  C("Ouvir o treinador","arena_2"),
  C("Conversar com Bóris","arena_3"),
  C("Voltar à guilda","guild")
 })
 S("arena_2","A distância de um golpe",{
  "O treinador entrega uma lâmina de madeira e toma posição. Você mal termina de erguer a arma quando ele bate de leve em seu ombro.",
  {"trainer","Olhe para cá."},
  "Ele aponta o próprio ombro e repete o movimento, mais devagar. Depois ergue um pequeno círculo de luz entre as mãos.",
  {"trainer","Um homem preparando um golpe e um mago preparando um feitiço sempre dão algum sinal. Aprenda a enxergar antes de atacar."},
  "Você esfrega o ombro dolorido."
 },{
  C("Praticar a concentração","arena_4",{stat={int=1},once="arena_int",minutes=60}),
  C("Entrar no duelo","arena_4"),
  C("Voltar à guilda","guild")
 })
 S("arena_3","Uma aposta suja",{
  "Bóris espera que o treinador se afaste. Puxa você para perto da bilheteria, onde ninguém pode ouvir.",
  {"boris","Quanto quer para perder?"},
  "Você demora a entender. Ele mostra um papel com apostas anotadas e aponta um nome entre os funcionários da guilda.",
  {"boris","Tenho gente em casa que depende desse dinheiro. Ninguém precisa sair machucado."},
  "Na arena, um rapaz comemora a vitória de uma competidora. Bóris dobra o papel e espera sua resposta."
 },{
  C("Levar o contrato ao árbitro","arena_5",{set={arena_honest=true},once="arena_report",faction={guild=5}}),
  C("Recusar a oferta e lutar","arena_4"),
  C("Abandonar o torneio","guild")
 })
 S("arena_4","O círculo de combate",{
  "A areia da arena cede sob suas botas. Bóris ergue o escudo e faz uma reverência. O árbitro se coloca entre os dois.",
  {"referee","Ao primeiro pedido de rendição, param. Entenderam?"},
  "Bóris bate a lâmina contra o escudo. A multidão grita. Você reconhece o movimento de ombro que o treinador mostrou."
 },{
  {label="Aceitar o duelo",enemy="duelist",win="arena_6",flee="guild",once="arena_duel"},
  C("Consultar o árbitro","arena_5"),
  C("Receber a decisão da luta","arena_6",{requires={arena_duel=true}}),
  C("Retornar à guilda","guild")
 })
 S("arena_5","O árbitro confere os papéis",{
  "O árbitro interrompe as apostas. Pede os livros ao funcionário da bilheteria e verifica as assinaturas, uma por uma.",
  {"referee","Se alguém tem alguma acusação, quero o papel sobre esta mesa."},
  "Bóris observa da entrada. Pela primeira vez desde que o conheceu, ele não parece confiante."
 },{
  C("Entregar o contrato da aposta","arena_7",{requires={arena_honest=true},set={arena_investigated=true},xp=20,xpOnce="arena_xp"}),
  C("Disputar o duelo sob fiscalização","arena_4"),
  C("Voltar à guilda","guild")
 })
 S("arena_6","A bandeira branca",{
  "Bóris deixa a espada cair na areia e ergue a mão. O árbitro entra entre vocês. Os gritos da arquibancada quase abafam a declaração do vencedor.",
  "Você tenta recuperar o fôlego. Elizabeth vibra na cintura.",
  {"elizabeth","Acene. Não assim! Parece que está espantando mosquitos."},
  {"hero","Eu estou tentando não cair."},
  "Bóris estende a mão para cumprimentá-lo. O árbitro traz a bolsa do prêmio."
 },{
  C("Receber o prêmio","arena_7",{gold=25,once="arena_prize",set={arena_champ=true}}),
  C("Dividir o prêmio com os participantes","arena_7",{gold=12,once="arena_prize",set={arena_champ=true},faction={guild=8}}),
  C("Voltar sem retirar o prêmio","arena_7")
 })
 S("arena_7","O que a guilda lembra",{
  "O mestre da guilda fecha o livro do torneio. Do lado de fora, vendedores discutem as últimas apostas enquanto os participantes deixam a arena.",
  {"guildmaster","Pronto. Já tive confusão suficiente por hoje."},
  "Ele aponta para uma folha recém-pregada no quadro: uma caravana precisa de escolta até a serra."
 },{C("Consultar novos contratos","guild"),C("Voltar à praça","town")})
 -- A assombração está ligada ao desaparecimento de uma técnica da rede.
 S("ghost_1","O quarto que ninguém aluga",{
  "Lilith joga uma chave sobre o balcão.",
  {"lilith","Quarto sete. O último sujeito que dormiu lá saiu pela janela."},
  {"hero","Por quê?"},
  {"lilith","Ele disse que uma mulher apareceu no espelho. Eu disse que a janela não está incluída na diária."},
  "Ela baixa a voz.",
  {"lilith","Uma hóspede morreu ali antes do bloqueio. Desde então, ninguém consegue passar uma noite inteira no quarto."}
 },{
  C("Examinar o quarto","ghost_2"),
  C("Perguntar quem era o hóspede","ghost_3"),
  C("Voltar ao salão","tavern")
 })
 S("ghost_2","O desenho no espelho",{
  "O quarto cheira a madeira fechada. A cama permanece feita. Na mesa, um caderno de capa escura repousa sob uma aliança.",
  "Você se aproxima do espelho. Uma mancha de vapor cresce no vidro, embora o ar esteja frio. Linhas aparecem dentro dela. Parecem tubos, com uma saída dividida em duas.",
  "Algo se move perto da janela. Quando você vira a cabeça, vê o contorno de uma mulher."
 },{
  C("Examinar a imagem e falar com ela","ghost_4"),
  C("Levar o caderno a Lilith","ghost_3",{set={ghost_recipe=true}}),
  C("Sair do quarto","tavern")
 })
 S("ghost_3","A engenheira sem túmulo",{
  "Lilith reconhece a capa do caderno antes mesmo de você abrir a primeira página.",
  {"lilith","Era da Mara. Engenheira, do norte. Veio buscar peças para a estação e adoeceu no caminho."},
  "Ela fecha o caderno com cuidado.",
  {"lilith","O companheiro dela trabalhava aqui na cidade. Procurei por ele quando ela morreu, mas o endereço que deixou estava incompleto."},
  "Uma folha dobrada cai do meio das páginas."
 },{
  C("Voltar para ouvir a engenheira","ghost_4"),
  C("Procurar o destinatário dos pertences","ghost_5"),
  C("Deixar a investigação para depois","tavern")
 })
 S("ghost_4","A memória de Mara",{
  "A mulher no espelho estende a mão para o desenho. A imagem treme quando ela tenta falar.",
  {"mara","A segunda saída... fecharam a segunda saída."},
  "Ela aponta a linha interrompida. Depois procura alguma coisa sobre a mesa, sem conseguir tocar em nada.",
  {"mara","O caderno. Minha aliança. Ele precisa saber que eu tentei voltar."},
  "Você pergunta quem instalou a placa. A imagem balança a cabeça.",
  {"mara","Não vi. Escrevi ao supervisor. Nunca recebi resposta."},
  "Ela desaparece antes que você consiga fazer outra pergunta."
 },{
  C("Prometer entregar os pertences","ghost_5",{set={ghost_promise=true,engineer_note=true}}),
  C("Registrar o relato e consultar Lilith","ghost_3",{set={engineer_note=true}}),
  C("Sair do quarto","tavern")
 })
 S("ghost_5","O endereço no caderno",{
  "O endereço leva a uma oficina perto do mercado. O artesão larga o martelo quando ouve o nome de Mara.",
  {"artisan","Você a encontrou?"},
  "Ele procura em seu rosto alguma resposta que não quer escutar. Você mostra a página do caderno, onde o nome dele aparece ao lado de um desenho de aliança.",
  "O homem senta devagar. Suas mãos continuam sujas de serragem."
 },{
  C("Devolver o caderno e a aliança","ghost_6",{set={ghost_returned=true}}),
  C("Voltar ao quarto para buscar o caderno","ghost_2"),
  C("Retornar à taverna","tavern")
 })
 S("ghost_6","A mensagem entregue",{
  "O artesão segura os pertences no colo. Depois de um longo silêncio, abre o caderno na página do desenho.",
  {"artisan","Pode copiar esta parte. Ela sempre dizia que alguém precisava consertar aquilo."},
  "De volta à taverna, você encontra o espelho limpo. A mulher aparece na janela, sorri e desaparece quando você conta onde deixou a aliança.",
  "Lilith abre a porta. Olha para o quarto e depois para você.",
  {"lilith","Acabou?"},
  "Ela procura alguma coisa numa pequena caixa de objetos esquecidos pelos hóspedes."
 },{
  C("Aceitar a joia e a cópia técnica","ghost_7",{item="ring",once="ghost_reward",set={ghost_done=true,engineer_note=true,road_tip=true}}),
  C("Aceitar apenas a cópia","ghost_7",{once="ghost_reward",set={ghost_done=true,engineer_note=true,road_tip=true},relation={lilith=3}}),
  C("Encerrar a visita","ghost_7")
 })
 S("ghost_7","Um quarto novamente habitável",{
  "Lilith abre a janela do quarto sete. O sol entra e ilumina o chão. Ela arranca a placa de interditado da porta.",
  {"lilith","Não acredito que finalmente vou poder cobrar por este quarto."},
  "Ela dobra a placa e encosta na parede.",
  {"lilith","Mas hoje fica por minha conta, se quiser descansar."},
  "No caderno copiado, as duas saídas do conduto continuam desenhadas lado a lado."
 },{
  C("Aceitar o descanso","tavern",{rest=true,minutes=480,once="ghost_rest"}),
  C("Levar a pista ao arquivo","archive",{requires={permit=true}}),
  C("Voltar ao salão","tavern")
 })
 -- A caravana liga a primeira pista à realidade da fronteira.
 S("cargo_1","A carga da mercadora",{
  "A mercadora puxa uma lona. Sob ela estão caixas de madeira marcadas com o símbolo de um posto de socorro.",
  {"merchant","A ponte está interditada. O guarda diz que só abre o portão quando as plataformas estiverem equilibradas."},
  "Ela aponta para uma trilha estreita acima do desfiladeiro.",
  {"merchant","Tem outro caminho. Mas precisaríamos contratar mais carregadores."},
  "Um dos cavalos bate a pata no chão, impaciente."
 },{
  C("Examinar a balança","cargo_2"),
  C("Negociar com o guarda da passagem","cargo_3"),
  C("Retornar à estrada","road_saved")
 })
 S("cargo_2","A balança da ponte",{
  "Dois pratos de bronze se estendem diante do portão. Ao lado deles, cinco pesos repousam sobre uma mesa de pedra. Uma marca indica oito unidades em cada plataforma.",
  "O guarda apoia o cotovelo na lança enquanto a mercadora mantém os cavalos afastados.",
  {"guard","Não vou abrir a trava enquanto esses pratos estiverem fora de equilíbrio."}
 },{C("Pedir a rota alternativa","cargo_3"),C("Voltar à caravana","cargo_1")},"cargo")
 S("cargo_3","O guarda da manutenção",{
  "O guarda mostra o trecho da ponte onde faltam duas tábuas. Abaixo delas, o rio bate contra as pedras.",
  {"guard","Se quiser subir pela trilha, preciso chamar dois homens e repartir as caixas. Oito moedas pagam o trabalho."},
  "Ele volta a olhar para a balança.",
  {"guard","Ou podemos esperar que alguém resolva aquela coisa. Por mim, tanto faz. Só não quero recolher ninguém lá embaixo."}
 },{
  C("Pagar o transporte adicional (8 ouro)","cargo_clear",{cost=8,set={cargo_alt=true}}),
  C("Resolver a balança","cargo_2"),
  C("Retornar à estrada","road_saved")
 })
 S("cargo_clear","A travessia da caravana",{
  "A carroça atravessa a serra lentamente. Quando os cavalos alcançam o outro lado, a mercadora se inclina sobre as rédeas e respira fundo.",
  "Uma mulher de avental espera junto à estrada. Ao ver os símbolos nas caixas, começa a chamar outras pessoas.",
  {"merchant","É o posto de que falei. Finalmente."},
  "Ela procura o envelope dentro da bolsa."
 },{
  C("Levar os remédios ao posto","cargo_5",{requires={letter=true},set={medicine=true,crossed=true},minutes=30}),
  C("Falar com a mercadora sobre a carta","road_saved",{requires={letter=false}}),
  C("Seguir à aldeia","border",{requires={letter=true},set={crossed=true}}),
  C("Voltar à estrada","road_saved")
 })
 S("cargo_5","O posto de socorro",{
  "A curandeira confere os rótulos das caixas. Ao abrir a última, encontra uma folha presa entre dois frascos. Ela procura um documento no armário e coloca ambos lado a lado.",
  {"healer","O mesmo número. Aqui diz que eu recebi isso há três semanas."},
  "Ela aponta as prateleiras quase vazias.",
  {"healer","Tive de dividir os últimos frascos entre quatro casas."},
  "Separa uma poção e a estende em sua direção."
 },{
  C("Registrar os comprovantes e aceitar a poção","cargo_6",{item="potion",once="cargo_medicine",set={medicine=true,distribution_proof=true,border_pass=true},faction={demons=5}}),
  C("Deixar as poções com os pacientes","cargo_6",{once="cargo_medicine",set={medicine=true,distribution_proof=true,border_pass=true},faction={demons=8}}),
  C("Retornar à aldeia","border")
 })
 S("cargo_6","O custo da próxima viagem",{
  "A mercadora conta as moedas que restaram depois da travessia. O guarda anota os custos dos carregadores e assina a folha.",
  {"merchant","Se toda viagem custar isso, vou ter que escolher entre trazer remédio e alimentar os cavalos."},
  "A curandeira abre outro livro.",
  {"healer","Deixe uma cópia dos recibos comigo. Da próxima vez, vamos saber onde as caixas ficaram."}
 },{
  C("Investir cinco moedas na manutenção","cargo_7",{cost=5,once="bridge_fund",set={bridge_fund=true},faction={guild=4}}),
  C("Entregar os registros ao posto","cargo_7",{set={cargo_report=true}}),
  C("Voltar à aldeia","border")
 })
 S("cargo_7","A primeira rota de ajuda",{
  "A mercadora desenha uma seta sobre o mapa da serra. A curandeira prende uma cópia dos comprovantes na parede do posto.",
  "Uma mulher entra carregando uma cesta vazia. Quando vê os medicamentos nas prateleiras, chama outra pessoa que espera do lado de fora.",
  "A mercadora começa a preparar a viagem de volta."
 },{
  C("Ir à aldeia","border",{set={border_pass=true,crossed=true}}),
  C("Levar os registros ao arquivo real","archive",{requires={permit=true}}),
  C("Voltar à cidade","town")
 })
 -- O problema dos canais ensina a causa física da crise.
 S("sewer_1","A água que invade as casas",{
  "O zelador encontra você junto a uma casa de portas abertas. Dois homens carregam baldes de água para fora do porão.",
  {"keeper","A comporta foi aberta para aliviar a pressão. Depois os ratos vieram. O prefeito decidiu que a culpa é dos ratos."},
  "Ele ergue uma lanterna e aponta a entrada dos canais.",
  {"keeper","Eu queria que alguém explicasse isso à água."}
 },{
  C("Seguir o canal inferior","sewer_2"),
  C("Examinar o mapa do zelador","sewer_3"),
  C("Voltar à guilda","guild")
 })
 S("sewer_2","A colônia deslocada",{
  "A lanterna ilumina pequenas ilhas de madeira no túnel inundado. Ratos correm sobre elas carregando migalhas. Um deles, muito maior que os outros, permanece diante de uma pilha de sacos.",
  "Entre seus pelos, pequenos cristais azuis brilham. Atrás do animal, a água cobre a entrada das tocas.",
  "Ele ergue o focinho ao perceber sua presença."
 },{
  C("Aproximar-se do animal","sewer_4"),
  C("Retornar ao zelador","sewer_3"),
  C("Sair dos canais","guild")
 })
 S("sewer_3","A válvula invertida",{
  "O zelador abre um mapa úmido sobre uma caixa. Uma seta desenhada à mão aponta para o ramal da serra.",
  {"keeper","A água nunca vinha por aqui. Depois chegou essa ordem."},
  "Ele mostra um papel com o selo do templo e indica a roda que controla a comporta de emergência.",
  {"keeper","Se eu fechar isso, a pressão volta ao nível antigo. Mas primeiro precisamos desimpedir a saída."}
 },{
  C("Isolar o canal inundado","sewer_5",{minutes=30,set={sewer_water=true,canal_clue=true,road_tip=true},once="sewer_water"}),
  C("Afastar o animal antes de operar a válvula","sewer_4"),
  C("Voltar à superfície","guild")
 })
 S("sewer_4","O guardião das migalhas",{
  "O rato enorme se ergue quando você chega perto dos sacos. Uma das patas está ferida. Ele mostra os dentes, mas não avança.",
  "Elizabeth fala baixinho dentro da bainha.",
  {"elizabeth","Está defendendo comida. Olhe os pequenos atrás dele."},
  "Você ouve o barulho da água e sente o peso do pão na mochila."
 },{
  {label="Enfrentar o rato encantado",enemy="ratking",win="sewer_5",flee="guild",once="ratking"},
  C("Oferecer pão e liberar a saída","sewer_5",{consume="bread",set={rat_truce=true},once="rat_truce"}),
  C("Voltar ao zelador","sewer_3")
 })
 S("sewer_5","A comporta volta a respirar",{
  "O zelador gira a roda da comporta. A água começa a baixar, revelando pedaços de madeira e as pedras do túnel.",
  "Ele limpa uma placa de manutenção presa à parede.",
  {"keeper","Estação da serra. Veja a ordem aqui embaixo."},
  "O número da estação aparece abaixo da assinatura do templo. Você observa o zelador copiá-lo em um pedaço de papel."
 },{
  C("Copiar o registro e ajudar na limpeza","sewer_6",{set={sewer_clean=true,sewer_water=true,canal_clue=true,road_tip=true},minutes=60,energy=-8}),
  C("Registrar a estação e subir","sewer_6",{set={sewer_water=true,canal_clue=true,road_tip=true}})
 })
 S("sewer_6","Um relatório que não cabe num poema",{
  "O mestre da guilda lê o relatório. O zelador aponta a comporta consertada no desenho e explica como a água chegou aos porões.",
  {"guildmaster","Então o contrato dos ratos era, na verdade, um contrato de encanamento."},
  {"hero","Gostaria que o senhor escrevesse isso de um jeito um pouco mais heroico."},
  "O homem procura uma bolsa dentro da gaveta."
 },{
  C("Receber a recompensa","sewer_7",{gold=18,once="sewer_reward",set={sewer_done=true}}),
  C("Destinar a recompensa à manutenção","sewer_7",{faction={guild=6},once="sewer_reward",set={sewer_done=true}}),
  C("Encerrar o serviço","sewer_7",{set={sewer_done=true}})
 })
 S("sewer_7","O retorno à praça",{
  "Na saída dos canais, você vê os moradores retirando móveis que já podem voltar aos porões. Um dos trabalhadores acena para o zelador.",
  "Elizabeth espera até você alcançar a rua.",
  {"elizabeth","Não me leve ao castelo cheirando desse jeito."},
  "Você também gostaria de não entrar no castelo cheirando desse jeito."
 },{
  C("Voltar à praça","town"),
  C("Tomar um banho e descansar na taverna","tavern"),
  C("Levar a informação à guilda","guild")
 })
 V("town",{sewer_done=true},"O canal do bairro voltou ao nível normal. O zelador publicou o número da estação que provocou o desvio.")
 V("town",{arena_champ=true},"Uma barraca vende esculturas do campeão. Nenhuma se parece muito com {hero}.")
 V("tavern",{ghost_done=true},"O quarto sete voltou a receber hóspedes. Lilith preserva uma cópia do desenho técnico de Mara.")
 V("tavern",{tavern_owner=true},"O livro-caixa está à sua disposição, e uma pilha de canecas aguarda quem prometeu ser sócio.")
 A("road_saved",C("Investigar a origem das entregas falsificadas","smug_1",{requires={distribution_proof=true}}))
end