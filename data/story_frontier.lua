-- Ato II: a realidade da fronteira, os aliados e a origem dos bloqueios (35 cenas).
return function(W)
 local H=require("data.story_builder")(W)
 local S,C,A,V=H.S,H.C,H.A,H.V
 S("winter_1","A estrada das famílias",{
  "Uma fila de carroças deixa o norte. A guia explica que não está fugindo de um exército; está levando famílias a um lugar onde os cristais ainda aquecem as casas. A rota atravessa uma estação abandonada e um vale onde animais encantados buscam calor.",
  "Você acompanha a guia enquanto ela confere a lista de passageiros. Alguns nomes correspondem a localidades mencionadas na carta da curandeira."
 },{
  C("Reconhecer a trilha antes das carroças","winter_2",{minutes=30}),
  C("Examinar a estação de abrigo","winter_3"),
  C("Retornar à aldeia","border")
 })
 V("winter_1",{lilith_family=true},"Você mostra à guia os nomes da família de Lilith. Ela reconhece a aldeia e promete verificar a lista de chegada.")
 S("winter_2","Pegadas de cristal",{
  "As pegadas de um lobo brilham perto das rodas. Ele permanece longe do grupo, mas acompanha a carroça onde estão as pedras de aquecimento. Um trecho de estrada desabou e obrigará as famílias a reduzir a velocidade.",
  "Existe uma torre velha perto do caminho. Você pode usá-la para proteger o grupo ou tentar afastar o animal antes da chegada das carroças."
 },{
  C("Levar o grupo à torre","winter_3"),
  C("Afastar o lobo","winter_4"),
  C("Usar a trilha de manutenção","winter_5",{requires={passage=true},minutes=45})
 })
 S("winter_3","A estação que perdeu o teto",{
  "A torre já serviu aos técnicos da rede antiga. Duas paredes estão de pé; uma janela se abre para o vento. As famílias usam caixas e mantas para improvisar uma proteção. A guia separa comida suficiente para uma única noite.",
  "Você percebe o mesmo desenho de duas válvulas gravado na pedra. O ramal que aquecia a torre está inativo."
 },{
  C("Compartilhar pão com o grupo","winter_5",{consume="bread",once="winter_food",faction={demons=3}}),
  C("Reforçar a parede e organizar a partida","winter_5",{minutes=60,energy=-8}),
  C("Vigiar a estrada","winter_4"),
  C("Voltar à aldeia e pedir ajuda","border")
 })
 S("winter_4","O animal faminto de calor",{
  "O lobo se aproxima dos cristais. A guia afasta as crianças e os carregadores cobrem os sacos de energia. O animal tem placas cristalinas no dorso; a falta de energia o tornou agressivo.",
  "Uma luz rúnica forte pode desviá-lo. Se não souber conjurá-la, terá de lutar ou recuar para o abrigo."
 },{
  {label="Defender a caravana",enemy="wolf",win="winter_5",flee="border",once="winter_wolf"},
  C("Criar uma luz rúnica para desviar o lobo","winter_5",{minInt=8,energy=-5,minutes=15,set={wolf_safe=true}}),
  C("Recuar para a torre","winter_3"),
  C("Retomar a rota liberada","winter_5",{requires={winter_wolf=true}})
 })
 S("winter_5","Os nomes na lista de chegada",{
  "A caravana chega à estação de descanso. A guia marca os nomes das famílias e envia uma lista para a curandeira. Um velho guarda oferece um manto de viagem que seu filho deixou antes de partir para trabalhar em outra aldeia.",
  "A estação não tem um abastecimento regular; será necessário organizar novas entregas para que outras famílias possam usar o abrigo."
 },{
  C("Aceitar o manto","winter_6",{item="cloak",once="winter_cloak"}),
  C("Deixar o manto com o grupo","winter_6",{once="winter_cloak",faction={demons=5}}),
  C("Ajudar a organizar a estação","winter_6")
 })
 V("winter_5",{lilith_family=true},"Entre os nomes recebidos, você encontra dois parentes de Lilith. Estão em segurança na estação; a guia prepara uma mensagem para a taverna.")
 S("winter_6","A reserva de inverno",{
  "A guia calcula a quantidade de lenha, alimentos e cristais necessária para uma semana. Uma reserva financiada agora permitirá receber a próxima caravana antes que a situação piore.",
  "Ela não pede que você resolva todos os problemas do norte. Pede ajuda para manter aberta uma única estação."
 },{
  C("Financiar a reserva (12 ouro)","winter_7",{cost=12,once="winter_aid",set={winter_aid=true},faction={demons=10}}),
  C("Registrar a necessidade para o conselho","winter_7",{set={winter_report=true}}),
  C("Retornar à aldeia","border")
 })
 S("winter_7","Uma rota que não desaparece",{
  "A guia fixa um mapa das rotas no interior da torre. Agora a aldeia conhece um abrigo que poderá servir durante uma eventual retirada. A lista de necessidades segue para o posto de defesa.",
  "Você não ganhou uma guerra. Ganhou a possibilidade de salvar pessoas quando a guerra chegar."
 },{
  C("Levar o relatório à aldeia","border",{set={border_pass=true},once="winter_reported"}),
  C("Voltar à aldeia","border"),
  C("Entregar a notícia a Lilith","tavern",{requires={lilith_family=true},set={lilith_family_safe=true},relation={lilith=5},once="lilith_message",minutes=90})
 })
 -- A mina revela o custo material do aumento de extração.
 S("mine_1","A mina dos cristais frios",{
  "O supervisor da mina espera diante do túnel. Os cristais eram usados para armazenar energia da fonte, mas a produção cresceu muito nos últimos meses. Um golem de manutenção passou a bloquear a extração.",
  "Os trabalhadores temem que a administração da fronteira feche o local. Você pode investigar o mecanismo ou aceitar um contrato para afastar o guardião."
 },{
  C("Ouvir a equipe de mineiros","mine_2"),
  C("Examinar o guardião","mine_3"),
  C("Voltar à aldeia","border")
 })
 S("mine_2","O turno que dobrou",{
  "Uma mineira mostra o registro de produção. O supervisor recebeu uma ordem de aumentar as remessas de cristais para Valdória. O golem possui um limite de segurança gravado em sua programação rúnica; foi construído para evitar desabamentos.",
  "A última máquina continua funcionando sem autorização do guardião. O relatório indica que desligá-la interromperia a ameaça."
 },{
  C("Copiar o limite e examinar a máquina","mine_4",{set={mine_limit=true}}),
  C("Ver o guardião pessoalmente","mine_3"),
  C("Voltar à entrada","mine_1")
 })
 S("mine_3","A máquina que diz não",{
  "O golem ergue os braços diante dos trabalhadores, mas não ataca quem permanece longe dos cristais. Uma luz em seu peito indica excesso de extração. O supervisor insiste que destruí-lo será mais rápido que revisar o contrato.",
  "Você pode abrir caminho pela força ou desligar a máquina que provoca a reação."
 },{
  {label="Enfrentar o golem",enemy="golem",win="mine_5",flee="border",once="mine_golem"},
  C("Examinar o relatório de segurança","mine_2"),
  C("Interromper a extração excessiva","mine_4",{requires={mine_limit=true}}),
  C("Retornar pela passagem liberada","mine_5",{requires={mine_golem=true}})
 })
 S("mine_4","A alavanca de emergência",{
  "O relatório identifica uma alavanca que desliga apenas a máquina excedente. As outras ferramentas podem permanecer em funcionamento. O supervisor reclama que perderá uma bonificação; os mineiros lembram que o turno só precisa ser seguro.",
  "Quando você puxa a alavanca, a vibração da montanha diminui. O golem volta a se posicionar ao lado do túnel."
 },{
  C("Registrar o desligamento e a cota segura","mine_5",{once="mine_safe",set={mine_safe=true},faction={demons=5}}),
  C("Levar a informação aos trabalhadores","mine_5",{requires={mine_safe=true}}),
  C("Retornar à aldeia","border")
 })
 S("mine_5","O cristal de pagamento",{
  "A equipe separa uma peça de cristal que já estava fora da montanha, incluída no pagamento previsto pelo supervisor. Um artesão pode transformá-la em um foco mágico; o comerciante da aldeia também aceita comprá-la.",
  "Você não precisa retirar mais minério para receber pelo trabalho."
 },{
  C("Lapidar o foco mágico","mine_6",{item="crystal",once="mine_reward",minutes=60}),
  C("Vender a peça","mine_6",{gold=22,once="mine_reward"}),
  C("Deixar o pagamento com os mineiros","mine_6")
 })
 S("mine_6","O contrato que mudou a extração",{
  "A mineira encontra a ordem original no armário do supervisor. O templo aumentou as remessas no mesmo período em que os cristais das aldeias começaram a perder carga. O documento não mostra que o supervisor sabia das consequências.",
  "Você pode guardar a ordem e apoiar a criação de um conselho de trabalhadores que respeite a cota."
 },{
  C("Copiar a ordem e apoiar o conselho","mine_7",{once="mine_vote",set={mine_coop=true,mine_order=true},faction={guild=7}}),
  C("Copiar apenas a ordem","mine_7",{set={mine_order=true}}),
  C("Retornar à aldeia","border")
 })
 S("mine_7","O primeiro turno seguro",{
  "Os mineiros retomam o trabalho dentro das condições acordadas, ou aguardam a revisão do contrato se o guardião foi destruído. A ordem de produção é uma prova adicional sobre a pressão exercida na rede durante os últimos meses.",
  "A administração da fonte terá de considerar a capacidade real da montanha, não apenas as metas de extração."
 },{
  C("Voltar à aldeia","border"),
  C("Levar a ordem ao arquivo","archive",{requires={permit=true}}),
  C("Comprar suprimentos","market")
 })
 -- Azura guarda um registro independente da primeira guerra.
 S("stars_1","O observatório da dragonesa",{
  "Azura leva você a uma torre no alto da montanha. Ela viveu durante boa parte da história de Eldória e conservou instrumentos dos antigos astrônomos. Uma porta trancada protege o registro do céu na época em que a rede foi construída.",
  {"azura","Eu poderia arrancar a porta, mas preferia não destruir o único mapa que ainda tenho."},
  {"hero","Finalmente alguém que não me pede para resolver arqueologia com uma espada."}
 },{
  C("Examinar o mosaico","stars_2"),
  C("Consultar as anotações","stars_3"),
  C("Voltar à caverna","dragon")
 })
 S("stars_2","O piso do observatório",{
  "O mapa celeste é montado com oito peças e um espaço vazio. Cada fragmento desliza apenas para uma posição adjacente. Quando o desenho estiver completo, o mecanismo alinhará as lentes do observatório.",
  "Azura se afasta para não pisar em nenhuma das peças."
 },{C("Ler as anotações da astrônoma","stars_3"),C("Voltar à entrada","stars_1")},"mosaic")
 S("stars_3","A ordem das estrelas",{
  "A astrônoma numerou os fragmentos da esquerda para a direita, de cima para baixo. O último espaço representa uma estrela que não pôde observar. A solução deve deixar o espaço vazio no canto inferior direito.",
  "O diário também menciona que o movimento das constelações permitia calcular a posição das antigas estações."
 },{
  C("Retornar ao mosaico","stars_2",{set={star_hint=true}}),
  C("Voltar à caverna","dragon")
 })
 S("mosaic_open","O céu de mil anos atrás",{
  "As lentes se alinham. Pontos de luz surgem sobre uma mesa circular, acompanhados de linhas que representam a rede antiga. Uma estação conecta Valdória e as terras demoníacas, e um símbolo neutro identifica a chave de manutenção.",
  "Azura confirma que o símbolo corresponde à marca em seu pulso. O mapa indica onde ficava o mecanismo original de retorno e distribuição."
 },{
  C("Copiar as coordenadas","stars_5",{once="star_map",set={star_map=true,passage=true}}),
  C("Perguntar a Azura sobre a história da estação","stars_6"),
  C("Voltar à caverna","dragon")
 })
 S("stars_5","Uma conversa acima das nuvens",{
  "Azura prepara duas taças e aponta para as luzes da serra. Lembra-se da época em que viajantes dos dois lados vendiam mercadorias na mesma estrada. Você pergunta como ela suporta viver durante tantos séculos.",
  {"azura","Não suportamos todos os dias. Apenas encontramos motivos novos para atravessá-los."},
  "Ela não exige um compromisso em troca do mapa. Se houver interesse, vocês podem conhecer um ao outro sem misturar a conversa com o conflito."
 },{
  C("Perguntar pelo testemunho dela","stars_6"),
  C("Convidá-la para outro encontro","stars_7",{relation={azura=3},once="star_date",minutes=45}),
  C("Agradecer e retornar","dragon")
 })
 S("stars_6","A última caravana do acordo",{
  "Azura afirma ter visto os primeiros cristais serem levados para Valdória durante uma guerra antiga. Era uma medida de emergência aprovada pelas coroas. Depois do cessar-fogo, os carregamentos continuaram e os guardas mudaram de uniforme.",
  "Ela não viu a decisão administrativa que manteve o desvio. Seu testemunho pode confirmar a cronologia dos carregamentos, desde que seja apresentado com essa limitação."
 },{
  C("Pedir autorização para citar seu relato","stars_7",{once="dragon_testimony",set={dragon_testimony=true},relation={azura=2}}),
  C("Respeitar o relato particular","stars_7"),
  C("Voltar ao observatório","stars_1")
 })
 S("stars_7","O que fica depois de uma estrela",{
  "Antes de deixar a torre, você vê o símbolo da testemunha projetado sobre o mapa. Azura recorda que a rede foi construída para ser operada por alguém fora das disputas entre coroas.",
  {"azura","O mago procurava um campeão. Talvez a profecia tenha encontrado um fiscal."},
  {"hero","Eu devia ter cobrado por hora."}
 },{
  C("Voltar à caverna","dragon"),
  C("Levar o relato ao arquivo","archive",{requires={permit=true}}),
  C("Retornar à aldeia","border")
 })
 -- Os remédios ligam os comprovantes falsos ao bloqueio atual.
 S("smug_1","O armazém das entregas inexistentes",{
  "Os comprovantes do posto indicam que caixas de remédios passaram por um armazém humano antes de serem dadas como entregues. A mercadora conhece o endereço. O estabelecimento permanece fechado durante o dia, embora carroças entrem pelos fundos.",
  "Você pode verificar os números de transporte ou acompanhar o intermediário que recebe as caixas."
 },{
  C("Examinar os números das caixas","smug_2"),
  C("Seguir o intermediário","smug_3"),
  C("Voltar ao posto","cargo_5",{requires={crossed=true}}),
  C("Voltar à estrada","road_saved")
 })
 S("smug_2","Três caixas, um comprovante",{
  "As caixas possuem destinos diferentes e o mesmo número de recebimento. O documento original pertence a uma remessa que nunca atravessou a serra. Alguém marcou a entrega como concluída para justificar a retirada do estoque.",
  "Você copia o número e encontra uma referência ao escritório do tesoureiro do templo."
 },{
  C("Guardar os números e procurar o comprador","smug_4",{set={smug_note=true}}),
  C("Seguir o intermediário","smug_3"),
  C("Retornar à estrada","road_saved")
 })
 S("smug_3","O mercado clandestino",{
  "O intermediário leva você a uma sala onde os frascos são vendidos a viajantes. Ele afirma que compra os lotes do templo antes que sejam descartados. O preço é menor que o da cidade, mas os medicamentos pertenciam a postos que já haviam pago por eles.",
  "Ele evita responder quando você pergunta por que os comprovantes possuem destinos falsos."
 },{
  C("Confrontar o responsável pela venda","smug_4"),
  C("Propor verificar os livros de compra","smug_5",{requires={smug_note=true}}),
  C("Sair e buscar mais provas","smug_2")
 })
 S("smug_4","A porta fechada",{
  "Um contrabandista rúnico bloqueia a saída. Ele conhece a marca do templo nas caixas e tenta impedir que os comprovantes saiam do depósito. O intermediário recua: não quer lutar por uma venda que já não consegue justificar.",
  "Com os números copiados, você pode pressioná-lo a aceitar uma entrega fiscalizada. Sem eles, a alternativa é defender-se ou recuar."
 },{
  {label="Enfrentar o contrabandista",enemy="smuggler",win="smug_6",flee="road_saved",once="smug_fight"},
  C("Apresentar os números e exigir devolução","smug_5",{requires={smug_note=true}}),
  C("Retornar à estrada","road_saved"),
  C("Verificar a carga recuperada","smug_6",{requires={smug_fight=true}})
 })
 S("smug_5","Um acordo que deixa rastros",{
  "O intermediário abre os livros. Os pagamentos foram recebidos por um representante do tesoureiro; as caixas deveriam ser retiradas das remessas destinadas à fronteira. Ele aceita devolver a carga e assinar o registro de origem se não for obrigado a enfrentar o templo sozinho.",
  "Você promete entregar cópias à guilda e à curandeira, não imunidade que não possui autoridade para conceder."
 },{
  C("Registrar o acordo e os pagamentos","smug_6",{once="smug_proof",set={smug_proof=true,distribution_proof=true}}),
  C("Voltar à estrada","road_saved")
 })
 S("smug_6","O estoque recuperado",{
  "Com o depósito acessível, voluntários da guilda separam os medicamentos e conferem os rótulos. Os frascos não serão usados até que a curandeira verifique seu estado. Um livro de recibos permanece no armário do responsável.",
  "A recuperação demonstra que as aldeias foram prejudicadas também por um desvio de suprimentos recente."
 },{
  C("Copiar o livro e ajudar na distribuição","smug_7",{once="smug_done",set={smug_done=true,smug_proof=true,distribution_proof=true},minutes=90,faction={demons=7}}),
  C("Receber a recompensa da guilda e guardar os recibos","smug_7",{once="smug_done",set={smug_done=true,smug_proof=true,distribution_proof=true},gold=16}),
  C("Voltar à estrada","road_saved")
 })
 S("smug_7","Dois registros da mesma entrega",{
  "A curandeira registra o que de fato chegou ao posto. O arquivo da guilda conserva cópias dos recibos originais, e a relação entre o intermediário e o templo pode ser verificada.",
  "O caso não prova a autoria da antiga apropriação da fonte, mas revela por que as tentativas recentes de reposição falharam."
 },{
  C("Ir ao arquivo real","archive",{requires={permit=true}}),
  C("Voltar à aldeia","border",{requires={crossed=true}}),
  C("Retornar à estrada","road_saved")
 })
 -- Estratégia: uma carga real, capacidades reais e consequências para a evacuação.
 S("relief_1","O celeiro de emergência",{
  "A comandante reúne seis caixas de suprimentos. A rota até o abrigo do norte suporta duas carroças pequenas, e cada carroça aceita um peso limitado. A aldeia precisa enviar todas as caixas sem provocar um acidente na serra.",
  "O intendente oferece um quadro para distribuir as cargas. Se Azura estiver disposta a ajudar, também existe uma rota aérea."
 },{
  C("Organizar a carga das carroças","relief_2"),
  C("Consultar o intendente","relief_3"),
  C("Voltar ao posto de defesa","strategy")
 })
 S("relief_2","Seis caixas e duas carroças",{
  "O intendente coloca os pesos sobre a mesa. Você pode alternar cada caixa entre o depósito e as duas carroças. Ambas suportam exatamente dez unidades; nenhuma caixa deve ficar para trás.",
  "Quando a distribuição estiver correta, o responsável poderá liberar o transporte."
 },{C("Consultar a capacidade","relief_3"),C("Voltar ao celeiro","relief_1")},"relief")
 S("relief_3","A capacidade da passagem",{
  "A ponte de manutenção não suporta carroças maiores. O intendente confirma os limites e observa que caixas diferentes podem ter o mesmo peso. Não importa qual carroça receba cada uma, desde que a soma de ambas seja segura.",
  "Se a rota terrestre não funcionar, o conselho poderá solicitar ajuda à dragonesa."
 },{
  C("Organizar as caixas","relief_2",{set={relief_hint=true}}),
  C("Solicitar ajuda de Azura","relief_4",{requires={dragon_ally=true}}),
  C("Voltar ao posto de defesa","strategy")
 })
 S("relief_4","As asas sobre a passagem",{
  "Azura pousa longe dos telhados e aceita transportar parte da carga. Ela lembra que a ponte ainda precisa ser usada pelos moradores; sua ajuda resolve a urgência, mas não substitui a manutenção.",
  {"hero","Você tem algum formulário para eu assinar?"},
  {"azura","Não. Mas pode ajudar a descarregar."}
 },{
  C("Enviar a carga com cobertura aérea","relief_done",{set={relief_air=true},minutes=60}),
  C("Manter a rota terrestre","relief_2"),
  C("Voltar ao celeiro","relief_1")
 })
 S("relief_done","O abrigo recebe as caixas",{
  "Os responsáveis conferem os suprimentos ao chegar. O abrigo poderá receber mais famílias e manter uma reserva de alimentos durante a retirada. A comandante risca uma das pendências de seu mapa.",
  "A cozinheira oferece um prato quente. Pela primeira vez, o abastecimento da rota está registrado em vez de depender de promessas."
 },{
  C("Comer e recuperar o fôlego","relief_6",{once="relief_meal",food=35,energy=10,minutes=30}),
  C("Ajudar a descarregar","relief_6",{once="relief_help",minutes=90,energy=-6,faction={demons=5}}),
  C("Acompanhar a decisão do conselho","relief_6")
 })
 S("relief_6","O ponto de distribuição",{
  "O conselho discute onde manter a reserva. O posto de socorro tem pessoal treinado, se você ajudou a restabelecê-lo. A escola possui uma sala protegida e também pode receber alimentos.",
  "Uma reserva permanente permitirá organizar uma evacuação sem depender da próxima caravana."
 },{
  C("Usar o posto de socorro","relief_7",{requires={medicine=true},once="relief_station",set={relief_station=true}}),
  C("Organizar a reserva na escola","relief_7",{once="relief_station",set={relief_station=true},minutes=60}),
  C("Deixar o plano com o conselho","relief_7")
 })
 S("relief_7","A rota preparada",{
  "O intendente publica a lista de suprimentos. A comandante inclui o abrigo no plano de retirada e entrega cópias aos responsáveis pelas carroças.",
  "Os governantes poderão discutir o futuro da fonte, mas agora a população tem uma chance maior de sobreviver à discussão."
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