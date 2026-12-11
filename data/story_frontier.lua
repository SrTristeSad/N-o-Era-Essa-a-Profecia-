-- Ato II: a realidade da fronteira, os aliados e a origem dos bloqueios (35 cenas).
return function(W)
 local H=require("data.story_builder")(W)
 local S,C,A,V=H.S,H.C,H.A,H.V
 S("winter_1","A estrada das famílias",{
  "A guia percorre a fila de carroças com uma lista nas mãos. Uma mulher tenta prender uma manta sobre o teto da primeira, mas o vento a arranca duas vezes.",
  {"guide","Vamos sair antes de escurecer. Confiram as crianças e não deixem as pedras de aquecimento descobertas."},
  "Você reconhece alguns dos nomes das aldeias escritos na carta. A última carroça não carrega móveis, apenas pessoas e pequenos sacos amarrados."
 },{
  C("Reconhecer a trilha antes das carroças","winter_2",{minutes=30}),
  C("Examinar a estação de abrigo","winter_3"),
  C("Retornar à aldeia","border")
 })
 V("winter_1",{lilith_family=true},"Você mostra à guia os nomes da família de Lilith. Ela reconhece a aldeia e promete verificar a lista de chegada.")
 S("winter_2","Pegadas de cristal",{
  "Na lama aparecem pegadas que brilham mesmo quando uma nuvem cobre o sol. São grandes demais para um cachorro. Entre as árvores, algo se move acompanhando a carroça que transporta os cristais.",
  "A guia manda o grupo parar. À frente, parte da estrada desabou. Uma torre sem telhado se destaca entre as rochas.",
  {"guide","Precisamos tirar essas famílias do vento antes que a noite caia."}
 },{
  C("Levar o grupo à torre","winter_3"),
  C("Afastar o lobo","winter_4"),
  C("Usar a trilha de manutenção","winter_5",{requires={passage=true},minutes=45})
 })
 S("winter_3","A estação que perdeu o teto",{
  "Restam duas paredes da torre. A guia prende mantas numa abertura, enquanto um homem arrasta uma caixa para servir de banco. Uma criança sopra sobre os próprios dedos.",
  "Na parede, sob o musgo, você encontra o desenho de dois ramais. Um pequeno cristal pendurado ao lado permanece escuro.",
  "A guia abre o saco de comida e conta as porções. Depois fecha o saco e olha para a fila de pessoas."
 },{
  C("Compartilhar pão com o grupo","winter_5",{consume="bread",once="winter_food",faction={demons=3}}),
  C("Reforçar a parede e organizar a partida","winter_5",{minutes=60,energy=-8}),
  C("Vigiar a estrada","winter_4"),
  C("Voltar à aldeia e pedir ajuda","border")
 })
 S("winter_4","O animal faminto de calor",{
  "Entre duas pedras, surge um lobo de dorso cristalino. É maior que os cavalos da caravana. A cada respiração, pequenas faíscas saem de sua boca e se apagam no frio.",
  {"guide","Levem as crianças para a torre!"},
  "Os carregadores recuam. O animal fixa o olhar na carroça dos cristais e abre as mandíbulas. Você vê a luz se acumular entre seus dentes.",
  {"elizabeth","Ele quer o calor. Não deixe que alcance aquela carroça."},
  "O vento sopra a neve solta sobre a trilha. O lobo baixa a cabeça, preparado para avançar."
 },{
  {label="Defender a caravana",enemy="wolf",win="winter_5",flee="border",once="winter_wolf"},
  C("Criar uma luz rúnica para desviar o lobo","winter_5",{minInt=8,energy=-5,minutes=15,set={wolf_safe=true}}),
  C("Recuar para a torre","winter_3"),
  C("Retomar a rota liberada","winter_5",{requires={winter_wolf=true}})
 })
 S("winter_5","Os nomes na lista de chegada",{
  "A guia conduz a última carroça até a estação de descanso. Uma mulher corre para abraçar alguém que esperava junto à entrada. Os responsáveis conferem os nomes, um a um.",
  "Um velho de chifres curtos tira um manto da bagagem.",
  {"guard","Era do meu filho. Ele encontrou trabalho numa aldeia mais ao sul. Aqui você vai precisar mais do que eu."},
  "Ele estende a roupa. Atrás dele, algumas pessoas tentam acender uma fogueira com gravetos úmidos."
 },{
  C("Aceitar o manto","winter_6",{item="cloak",once="winter_cloak"}),
  C("Deixar o manto com o grupo","winter_6",{once="winter_cloak",faction={demons=5}}),
  C("Ajudar a organizar a estação","winter_6")
 })
 V("winter_5",{lilith_family=true},"Entre os nomes recebidos, você encontra dois parentes de Lilith. Estão em segurança na estação; a guia prepara uma mensagem para a taverna.")
 S("winter_6","A reserva de inverno",{
  "A guia mostra o interior do depósito. Há duas pilhas de lenha, um saco de farinha quase vazio e apenas três pedras de aquecimento.",
  {"guide","A próxima caravana chega em poucos dias. Se não encontrarmos mais suprimentos, vamos mandar gente de volta para o frio."},
  "Ela desenrola uma folha com o custo das provisões e a coloca sobre a caixa de madeira."
 },{
  C("Financiar a reserva (12 ouro)","winter_7",{cost=12,once="winter_aid",set={winter_aid=true},faction={demons=10}}),
  C("Registrar a necessidade para o conselho","winter_7",{set={winter_report=true}}),
  C("Retornar à aldeia","border")
 })
 S("winter_7","Uma rota que não desaparece",{
  "A guia fixa um mapa na parede da estação. Desenha uma seta ligando a trilha à aldeia e escreve o nome do responsável pelo abrigo.",
  {"guide","Vou enviar uma cópia à comandante. Quem vier depois não precisa ficar perdido na serra."},
  "Do lado de fora, duas famílias se acomodam junto à primeira fogueira acesa daquela tarde."
 },{
  C("Levar o relatório à aldeia","border",{set={border_pass=true},once="winter_reported"}),
  C("Voltar à aldeia","border"),
  C("Entregar a notícia a Lilith","tavern",{requires={lilith_family=true},set={lilith_family_safe=true},relation={lilith=5},once="lilith_message",minutes=90})
 })
 -- A mina revela o custo material do aumento de extração.
 S("mine_1","A mina dos cristais frios",{
  "O chão treme quando você se aproxima da entrada da mina. Um homem de mãos limpas discute com trabalhadores cobertos de pó azul.",
  {"supervisor","Vocês vão voltar ao turno. O contrato não espera!"},
  "Uma mineira ergue a lanterna e aponta para dentro do túnel. Um enorme corpo de pedra permanece entre as ferramentas e os veios de cristal.",
  {"miner","Então entre o senhor primeiro."},
  "O supervisor percebe sua presença e encerra a discussão."
 },{
  C("Ouvir a equipe de mineiros","mine_2"),
  C("Examinar o guardião","mine_3"),
  C("Voltar à aldeia","border")
 })
 S("mine_2","O turno que dobrou",{
  "A mineira abre um caderno manchado de pó. Mostra as marcas diárias de produção. Nas últimas semanas, os números dobraram.",
  {"miner","O templo pediu mais cristais. A máquina nova nunca desliga."},
  "Ela indica um limite anotado em tinta vermelha.",
  {"miner","O guardião foi construído para impedir que escavássemos além disso. Se ele não nos deixar entrar, a montanha não desaba em cima da gente."},
  "Ao fundo, uma máquina continua rangendo."
 },{
  C("Copiar o limite e examinar a máquina","mine_4",{set={mine_limit=true}}),
  C("Ver o guardião pessoalmente","mine_3"),
  C("Voltar à entrada","mine_1")
 })
 S("mine_3","A máquina que diz não",{
  "Um estrondo faz o túnel estremecer. O golem se ergue até quase tocar o teto. Os braços são blocos de rocha unidos por fios de luz, e um círculo vermelho pulsa no lugar do peito.",
  "O supervisor aponta para o guardião.",
  {"supervisor","Quebre essa coisa! A produção precisa continuar."},
  "A mineira agarra o braço dele.",
  {"miner","Olhe para cima, seu idiota."},
  "Uma rachadura atravessa a pedra acima da máquina. O golem estende os braços diante da passagem. A escavadeira continua rangendo, e ninguém se aproxima dos cristais."
 },{
  {label="Enfrentar o golem",enemy="golem",win="mine_5",flee="border",once="mine_golem"},
  C("Examinar o relatório de segurança","mine_2"),
  C("Interromper a extração excessiva","mine_4",{requires={mine_limit=true}}),
  C("Retornar pela passagem liberada","mine_5",{requires={mine_golem=true}})
 })
 S("mine_4","A alavanca de emergência",{
  "A alavanca fica atrás da máquina maior. A mineira limpa a placa até que as inscrições apareçam.",
  {"miner","Esta desliga só a escavadeira nova. As outras ferramentas ficam como estão."},
  "O supervisor estende a mão, como se pretendesse impedi-la.",
  {"supervisor","A minha bonificação depende dessa máquina!"},
  "Um estrondo ecoa no túnel. Os trabalhadores se afastam do teto."
 },{
  C("Registrar o desligamento e a cota segura","mine_5",{once="mine_safe",set={mine_safe=true},faction={demons=5}}),
  C("Levar a informação aos trabalhadores","mine_5",{requires={mine_safe=true}}),
  C("Retornar à aldeia","border")
 })
 S("mine_5","O cristal de pagamento",{
  "Com a escavadeira parada, os trabalhadores recolhem as ferramentas sob a supervisão da mineira. Ela separa um cristal lapidado pela metade, mostra o recibo ao supervisor e coloca a peça sobre uma caixa.",
  {"miner","Aceite pelo trabalho. O artesão da aldeia consegue transformar isso num foco, se preferir. Foi retirado antes da ordem de aumentar a produção."},
  "Ela sopra o pó da superfície. A pedra brilha por um instante sobre a caixa."
 },{
  C("Lapidar o foco mágico","mine_6",{item="crystal",once="mine_reward",minutes=60}),
  C("Vender a peça","mine_6",{gold=22,once="mine_reward"}),
  C("Deixar o pagamento com os mineiros","mine_6")
 })
 S("mine_6","O contrato que mudou a extração",{
  "De volta ao escritório, a mineira abre a gaveta do supervisor e encontra uma folha com a ordem de aumento das remessas.",
  "Ela bate o dedo na data.",
  {"miner","Foi nessa semana que o guardião começou a nos impedir de entrar."},
  "Do lado de fora, os trabalhadores discutem a escala dos próximos turnos. O supervisor olha pela janela, mas não participa da conversa."
 },{
  C("Copiar a ordem e apoiar o conselho","mine_7",{once="mine_vote",set={mine_coop=true,mine_order=true},faction={guild=7}}),
  C("Copiar apenas a ordem","mine_7",{set={mine_order=true}}),
  C("Retornar à aldeia","border")
 })
 S("mine_7","O primeiro turno seguro",{
  "Na entrada da mina, a mineira afixa o registro de produção. Os trabalhadores se reúnem diante dele para discutir o próximo turno.",
  "O supervisor observa o quadro. Ninguém volta ao túnel enquanto as condições de segurança não forem conferidas.",
  "Você dobra a cópia da ordem de extração. O selo do templo está gravado no rodapé."
 },{
  C("Voltar à aldeia","border"),
  C("Levar a ordem ao arquivo","archive",{requires={permit=true}}),
  C("Comprar suprimentos","market")
 })
 -- Azura guarda um registro independente da primeira guerra.
 S("stars_1","O observatório da dragonesa",{
  "Azura abre as asas e salta sobre o trecho destruído da escadaria. O vento agita sua túnica e levanta poeira junto aos degraus. Ela pousa do outro lado e vira a cabeça.",
  {"azura","Ah. Você não tem asas."},
  "Ela aponta um caminho lateral. Depois espera, com a paciência de quem já viu montanhas inteiras mudarem de forma.",
  "Você alcança o topo. Uma torre circular parece furar as nuvens. No teto, lentes de cristal giram lentamente, mesmo sem ninguém para operá-las.",
  {"azura","Minha astrônoma guardava os mapas aqui. A porta não abre desde que ela morreu."},
  "Ela toca a pedra com uma garra.",
  {"azura","Eu poderia arrancá-la. Mas, desta vez, gostaria que alguma coisa sobrevivesse ao meu bom humor."}
 },{
  C("Examinar o mosaico","stars_2"),
  C("Consultar as anotações","stars_3"),
  C("Voltar à caverna","dragon")
 })
 S("stars_2","O piso do observatório",{
  "O piso diante da porta é composto de oito placas de pedra. Entre elas, um espaço vazio deixa à mostra uma parte do trilho. Uma das placas está junto ao espaço vazio. Ao tocá-la, você sente que ela pode deslizar pelo trilho.",
  "Azura recolhe a cauda e se senta perto da escada.",
  {"azura","Vou ficar aqui. A última coisa de que precisamos é que eu esmague outra peça."}
 },{C("Ler as anotações da astrônoma","stars_3"),C("Voltar à entrada","stars_1")},"mosaic")
 S("stars_3","A ordem das estrelas",{
  "Na parede há um desenho desbotado feito pela astrônoma. Os números seguem as fileiras do piso, e o último quadrado permanece vazio.",
  "Azura sopra a poeira de um caderno.",
  {"azura","Ela dizia que aquele espaço pertencia a uma estrela que ainda não havia encontrado."},
  "Você compara o desenho com o piso. O vazio está representado no canto inferior direito."
 },{
  C("Retornar ao mosaico","stars_2",{set={star_hint=true}}),
  C("Voltar à caverna","dragon")
 })
 S("mosaic_open","O céu de mil anos atrás",{
  "As placas se encaixam e uma engrenagem desperta sob o chão. A porta se abre para um salão escuro. As lentes no teto começam a girar.",
  "Em seguida, as estrelas invadem a sala.",
  "Pontos de luz pairam sobre sua cabeça, e constelações percorrem as paredes. Sob elas, a projeção de Eldória se estende da serra ao mar. Você reconhece Valdória e a linha que a liga ao norte.",
  "Azura se aproxima da mesa. Seus olhos acompanham um símbolo no centro da rede.",
  {"azura","A estação. E... a marca."},
  "Você ergue o pulso. Os dois desenhos coincidem, e uma estrela que permanecia apagada começa a brilhar."
 },{
  C("Copiar as coordenadas","stars_5",{once="star_map",set={star_map=true,passage=true}}),
  C("Perguntar a Azura sobre a história da estação","stars_6"),
  C("Voltar à caverna","dragon")
 })
 S("stars_5","Uma conversa acima das nuvens",{
  "Azura serve duas taças perto da janela. O vento move a chama das velas. A cidade lá embaixo parece um punhado de pontos luminosos.",
  {"hero","Você vê isso há quanto tempo?"},
  "Ela gira a taça.",
  {"azura","Tempo suficiente para lembrar quando as pessoas atravessavam aquela serra para vender frutas, e não para fugir."},
  "Ela olha novamente para o horizonte.",
  {"azura","Às vezes sinto falta de conversar com alguém que não quer me pedir nada."}
 },{
  C("Perguntar pelo testemunho dela","stars_6"),
  C("Convidá-la para outro encontro","stars_7",{relation={azura=3},once="star_date",minutes=45}),
  C("Agradecer e retornar","dragon")
 })
 S("stars_6","A última caravana do acordo",{
  "Azura abre um mapa antigo e apoia duas moedas sobre as bordas.",
  {"azura","Eu vi as primeiras carroças. Havia uma guerra, e as cidades precisavam de energia. Depois a guerra acabou."},
  "Ela empurra uma das moedas pela linha que leva a Valdória.",
  {"azura","As carroças continuaram. Os guardas trocaram de uniforme. Não me perguntaram o que eu pensava daquilo."},
  "Ela fecha o mapa.",
  {"azura","Não vi quem assinou as ordens. Só posso contar o que vi."}
 },{
  C("Pedir autorização para citar seu relato","stars_7",{once="dragon_testimony",set={dragon_testimony=true},relation={azura=2}}),
  C("Respeitar o relato particular","stars_7"),
  C("Voltar ao observatório","stars_1")
 })
 S("stars_7","O que fica depois de uma estrela",{
  "Azura recolhe os mapas e fecha o livro. Uma corrente de vento faz as folhas restantes tremerem.",
  "Antes de guardar o mapa, ela aponta o desenho de uma mão sem brasão e compara o símbolo à marca em seu pulso.",
  {"azura","Você disse que procuravam um guerreiro? Curioso. Esta marca não parece a de um guerreiro."},
  "Elizabeth vibra na bainha.",
  {"elizabeth","Finalmente alguém presta atenção."}
 },{
  C("Voltar à caverna","dragon"),
  C("Levar o relato ao arquivo","archive",{requires={permit=true}}),
  C("Retornar à aldeia","border")
 })
 -- Os remédios ligam os comprovantes falsos ao bloqueio atual.
 S("smug_1","O armazém das entregas inexistentes",{
  "Uma carroça chega ao armazém quando as janelas ainda estão fechadas. O cocheiro entrega uma folha a um homem que espera perto da porta dos fundos.",
  "A mercadora reconhece os selos nas caixas.",
  {"merchant","São as mesmas caixas do posto. Veja os números."},
  "O homem recolhe a folha e desaparece no corredor. O portão fica aberto por alguns instantes."
 },{
  C("Examinar os números das caixas","smug_2"),
  C("Seguir o intermediário","smug_3"),
  C("Voltar ao posto","cargo_5",{requires={crossed=true}}),
  C("Voltar à estrada","road_saved")
 })
 S("smug_2","Três caixas, um comprovante",{
  "Você se aproxima de três caixas empilhadas. Os destinos escritos na madeira são diferentes, mas o número do comprovante é o mesmo.",
  "A mercadora retira do bolso a cópia que guardou no posto. Compara os algarismos e aponta o carimbo no verso.",
  {"merchant","Escritório do tesoureiro. Outra vez."},
  "Passos ecoam no corredor. Ela dobra o papel antes que alguém perceba."
 },{
  C("Guardar os números e procurar o comprador","smug_4",{set={smug_note=true}}),
  C("Seguir o intermediário","smug_3"),
  C("Retornar à estrada","road_saved")
 })
 S("smug_3","O mercado clandestino",{
  "O intermediário abre uma porta lateral. Dentro da sala, frascos ocupam prateleiras inteiras. Dois viajantes contam moedas diante do balcão.",
  {"broker","Recebo os lotes que o templo não usa. Os meus preços são melhores que os da praça."},
  "A mercadora aponta uma caixa onde ainda está escrito o nome da aldeia.",
  {"merchant","Eles pagaram por isso."},
  "O intermediário recolhe a caixa sem responder."
 },{
  C("Confrontar o responsável pela venda","smug_4"),
  C("Propor verificar os livros de compra","smug_5",{requires={smug_note=true}}),
  C("Sair e buscar mais provas","smug_2")
 })
 S("smug_4","A porta fechada",{
  "Um homem de capuz surge na porta do depósito. Runas se acendem ao redor de sua mão. O intermediário se afasta para trás do balcão.",
  {"broker","Não preciso de uma briga aqui dentro."},
  "O homem de capuz olha para a mercadora, depois para as caixas abertas. A luz nas runas aumenta.",
  "A mercadora aperta o envelope contra o peito."
 },{
  {label="Enfrentar o contrabandista",enemy="smuggler",win="smug_6",flee="road_saved",once="smug_fight"},
  C("Apresentar os números e exigir devolução","smug_5",{requires={smug_note=true}}),
  C("Retornar à estrada","road_saved"),
  C("Verificar a carga recuperada","smug_6",{requires={smug_fight=true}})
 })
 S("smug_5","Um acordo que deixa rastros",{
  "O intermediário tira um livro de dentro do balcão e o abre na página dos pagamentos. Vários recibos trazem a mesma assinatura.",
  {"broker","Eu pagava ao representante do tesoureiro. Se devolver essas caixas, ele vai descobrir."},
  "Você vê a mercadora puxar uma cadeira para perto da mesa.",
  {"merchant","Então deixe o seu nome no registro de devolução. Não vou atravessar a serra carregando outra mentira."},
  "Ele encara a pena e, por fim, a aproxima do papel."
 },{
  C("Registrar o acordo e os pagamentos","smug_6",{once="smug_proof",set={smug_proof=true,distribution_proof=true}}),
  C("Voltar à estrada","road_saved")
 })
 S("smug_6","O estoque recuperado",{
  "A mercadora manda chamar os carregadores da guilda. Quando eles chegam, começam a conferir os frascos e separar as caixas. A mercadora entrega a lista ao responsável pelo transporte.",
  "Num armário aberto, você encontra o livro de recibos. As folhas registram caixas destinadas às aldeias e pagamentos feitos por comerciantes de Valdória.",
  "Um voluntário chama da porta. As primeiras caixas estão prontas para sair."
 },{
  C("Copiar o livro e ajudar na distribuição","smug_7",{once="smug_done",set={smug_done=true,smug_proof=true,distribution_proof=true},minutes=90,faction={demons=7}}),
  C("Receber a recompensa da guilda e guardar os recibos","smug_7",{once="smug_done",set={smug_done=true,smug_proof=true,distribution_proof=true},gold=16}),
  C("Voltar à estrada","road_saved")
 })
 S("smug_7","Dois registros da mesma entrega",{
  "No posto, a curandeira risca os números da lista antiga e registra as caixas que finalmente chegaram. Coloca uma cópia do recibo da guilda junto ao comprovante do templo.",
  {"healer","Agora tenho os dois papéis. E tenho os remédios."},
  "Ela fecha o livro e se apressa para atender uma mulher que espera junto à janela."
 },{
  C("Ir ao arquivo real","archive",{requires={permit=true}}),
  C("Voltar à aldeia","border",{requires={crossed=true}}),
  C("Retornar à estrada","road_saved")
 })
 -- Estratégia: uma carga real, capacidades reais e consequências para a evacuação.
 S("relief_1","O celeiro de emergência",{
  "Seis caixas ocupam o celeiro. O intendente bate na lateral de uma carroça pequena.",
  {"quartermaster","A ponte não aguenta uma maior. Tenho duas destas, e a carga toda precisa chegar ao abrigo."},
  "Ele separa as caixas e coloca uma folha com os pesos sobre uma mesa.",
  "Do lado de fora, um cavalo puxa as rédeas enquanto os carregadores aguardam."
 },{
  C("Organizar a carga das carroças","relief_2"),
  C("Consultar o intendente","relief_3"),
  C("Voltar ao posto de defesa","strategy")
 })
 S("relief_2","Seis caixas e duas carroças",{
  "O intendente abre o quadro de distribuição. Seis pedras representam as caixas, cada uma marcada com o respectivo peso. Dois espaços foram desenhados para as carroças.",
  {"quartermaster","Dez unidades em cada uma. Nem uma a mais."},
  "Ele se vira para acalmar os cavalos. As pedras permanecem sobre a mesa."
 },{C("Consultar a capacidade","relief_3"),C("Voltar ao celeiro","relief_1")},"relief")
 S("relief_3","A capacidade da passagem",{
  "O intendente mede a largura da roda e aponta o desenho da passagem.",
  {"quartermaster","Só temos duas carroças disponíveis. A ponte suporta as duas pequenas, desde que nenhuma ultrapasse o limite."},
  "Ele volta ao quadro e confere os pesos. Os cavalos esperam junto à entrada do celeiro."
 },{
  C("Organizar as caixas","relief_2",{set={relief_hint=true}}),
  C("Solicitar ajuda de Azura","relief_4",{requires={dragon_ally=true}}),
  C("Voltar ao posto de defesa","strategy")
 })
 S("relief_4","As asas sobre a passagem",{
  "Uma sombra cobre o celeiro. As pessoas erguem os olhos. Azura desce das nuvens e pousa longe dos telhados; o vento de suas asas arranca o chapéu do intendente e espalha palha pela rua.",
  {"azura","Onde querem as caixas?"},
  "O intendente recupera o chapéu, depois aponta para a estrada.",
  "Ela examina a carga. Os moradores começam a se aproximar, e um carregador oferece cordas.",
  {"azura","Muito bem. Agora amarrem tudo. E, por favor, não confundam a minha cauda com uma alça."},
  "Você vê a dragonesa abrir as asas. O vento agita as bandeiras do celeiro, e os carregadores apertam as últimas cordas."
 },{
  C("Enviar a carga com cobertura aérea","relief_done",{set={relief_air=true},minutes=60}),
  C("Manter a rota terrestre","relief_2"),
  C("Voltar ao celeiro","relief_1")
 })
 S("relief_done","O abrigo recebe as caixas",{
  "No abrigo, os responsáveis abrem o depósito. Conferem os números das caixas e chamam os carregadores para dentro.",
  "Uma cozinheira põe uma panela sobre a mesa. O cheiro de comida quente se espalha pelo salão.",
  {"healer","Finalmente chegou tudo. Hoje não teremos de dividir uma porção entre duas famílias."},
  "Ela aproxima um prato da sua cadeira."
 },{
  C("Comer e recuperar o fôlego","relief_6",{once="relief_meal",food=35,energy=10,minutes=30}),
  C("Ajudar a descarregar","relief_6",{once="relief_help",minutes=90,energy=-6,faction={demons=5}}),
  C("Acompanhar a decisão do conselho","relief_6")
 })
 S("relief_6","O ponto de distribuição",{
  "Na aldeia, o conselho reúne os mapas sobre uma mesa. O intendente aponta a sala vazia da escola e os armários do posto de socorro.",
  "Uma mulher aponta a rota que liga os dois prédios.",
  {"commander","Precisamos de um lugar onde os moradores encontrem a próxima reserva sem depender de quem estiver de guarda."},
  "O intendente anota os nomes dos responsáveis por cada local."
 },{
  C("Usar o posto de socorro","relief_7",{requires={medicine=true},once="relief_station",set={relief_station=true}}),
  C("Organizar a reserva na escola","relief_7",{once="relief_station",set={relief_station=true},minutes=60}),
  C("Deixar o plano com o conselho","relief_7")
 })
 S("relief_7","A rota preparada",{
  "O intendente prega a lista de suprimentos na porta do celeiro. A comandante risca uma marca no mapa e chama o batedor.",
  {"commander","Avise as famílias. A rota do abrigo já tem comida."},
  "Um grupo de moradores começa a reunir os pertences perto das carroças. Desta vez, há um destino indicado no mapa."
 },{
  C("Retornar ao posto de defesa","strategy"),
  C("Visitar a aldeia","border"),
  C("Levar o relatório à audiência","demoncourt",{requires={border_pass=true}})
 })
 V("border",{winter_aid=true},"O abrigo do norte está recebendo caravanas graças à reserva organizada.")
 V("border",{mine_safe=true},"A equipe da mina confirma que a máquina excedente permanece desligada.")
 V("border",{smug_done=true},"Os registros do posto já incluem os remédios recuperados do armazém.")
 V("border",{relief_station=true},"A rota de evacuação possui um ponto de distribuição permanente.")
 V("tavern",{lilith_family_safe=true},"Lilith recebeu a lista dos refugiados. Dois nomes de sua família aparecem entre os que chegaram em segurança.")
 A("border",C("Investigar as entregas de medicamentos","smug_1",{requires={distribution_proof=true}}))
 A("strategy",C("Preparar retirada pelo abrigo do norte","strategy_report",{requires={winter_aid=true},set={evac=true},once="winter_strategy",minutes=60}))
 A("strategy_report",C("Retirar civis pela rota abastecida","strategy_win",{requires={relief_station=true,evac=true},set={protected=true},once="relief_retreat",faction={demons=10},minutes=60}))
end