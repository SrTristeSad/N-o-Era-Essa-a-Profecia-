-- Atos III–V: reconstrução histórica, decisão sobre a fonte e desfechos (35 cenas).
return function(W)
 local H=require("data.story_builder")(W)
 local S,C,A,V=H.S,H.C,H.A,H.V
 local final={letter=true,seal=true,heard_seraphina=true,source_seen=true,war_resolved=false}
 S("chronicle_1","O arquivo das quatro datas",{
  "O arquivista fecha a porta da sala e afasta os livros que cobrem a mesa. Ao lado da carta da curandeira, coloca quatro caixas de madeira.",
  {"archivist","Encontrei as referências que faltavam. Alguém trocou as etiquetas, mas não conseguiu apagar todas as datas."},
  "Ele abre a primeira caixa. Folhas dobradas, cartas diplomáticas e relatórios militares se espalham diante de você.",
  {"archivist","Vamos ver se conseguimos pôr esta história na ordem em que aconteceu."}
 },{
  C("Organizar os documentos","chronicle_2"),
  C("Examinar as referências cruzadas","chronicle_3"),
  C("Voltar ao arquivo","archive")
 })
 S("chronicle_2","A cronologia incompleta",{
  "Quatro placas estão alinhadas sobre o quadro, cada uma acompanhada de um conjunto de folhas. Tratado, retirada, escassez, mobilização.",
  "O arquivista coloca uma lamparina ao lado dos documentos e puxa uma cadeira. Uma das folhas menciona o acordo como algo que já existia; outra cita a falta de cristais nas aldeias.",
  "Ele espera enquanto você examina os papéis."
 },{C("Reexaminar as cartas antigas","chronicle_3"),C("Retornar à mesa","chronicle_1")},"chronicle")
 S("chronicle_3","A carta que cita outra carta",{
  "O arquivista lê uma carta e separa o trecho que menciona a assinatura do tratado. Depois encontra o relatório escrito logo após a retirada dos primeiros carregamentos.",
  {"archivist","Aqui. A escassez veio depois. E esta ordem de mobilização foi escrita quando as aldeias já estavam pedindo ajuda."},
  "Ele coloca os três documentos lado a lado e marca as referências com tiras de papel."
 },{
  C("Levar as relações ao quadro","chronicle_2",{set={chronicle_hint=true}}),
  C("Voltar ao arquivo","archive")
 })
 S("chronicle_proof","A ordem dos acontecimentos",{
  "O arquivista passa a pena por cada linha do quadro. Volta à primeira carta, consulta a última e finalmente encosta as costas na cadeira.",
  {"archivist","Então eles já retiravam energia quando a fronteira ainda estava em paz."},
  "Ele olha para a versão oficial da história, aberta ao lado dos registros.",
  {"archivist","Este livro começa pela mobilização. Tudo o que aconteceu antes ficou de fora."},
  "Um novo pergaminho recebe o desenho das quatro placas."
 },{
  C("Certificar a cronologia","chronicle_5",{once="chronicle_evidence",set={chronicle_evidence=true}}),
  C("Examinar as assinaturas","chronicle_5"),
  C("Voltar ao arquivo","archive")
 })
 S("chronicle_5","A assinatura impossível",{
  "Uma assinatura chama sua atenção. O arquivista consulta a lista de governantes, volta ao papel e procura uma lupa.",
  {"archivist","Ela já estava morta quando escreveram esta ordem."},
  "Ele vira a folha. No verso, a tinta quase apagada conserva o nome do escritório do tesoureiro.",
  "O arquivista aproxima a lamparina. O selo do tesoureiro ainda é visível no canto inferior."
 },{
  C("Pedir que o arquivista certifique a cópia","chronicle_6",{set={forged_order=true}}),
  C("Investigar a capela","temple_1",{requires={chronicle_evidence=true}}),
  C("Retornar ao arquivo","archive")
 })
 S("chronicle_6","Uma prova que pode sobreviver",{
  "Depois de algum tempo, dois escribas chegam à sala. Um deles compara as assinaturas; o outro confere a data da morte da rainha. Ambos pedem que o documento permaneça sobre a mesa.",
  {"archivist","Preciso de três cópias."},
  "Um dos homens levanta a cabeça.",
  {"archivist","Uma aqui. Uma na guilda. Outra do outro lado da serra. Não quero que uma única visita dos guardas faça desaparecer tudo isto."},
  "Os escribas mergulham as penas no tinteiro."
 },{
  C("Distribuir cópias certificadas","chronicle_7",{once="archive_copies",set={public_archive=true},faction={guild=7}}),
  C("Guardar cópias protegidas no arquivo","chronicle_7",{once="archive_copies",set={public_archive=true}}),
  C("Voltar ao arquivo","archive")
 })
 S("chronicle_7","O registro que não depende da coroa",{
  "O arquivista amarra as folhas com um cordão e entrega o pacote. No alto da primeira página estão as datas e os selos dos escribas.",
  {"archivist","O escritório do tesoureiro ficava numa capela. Está fechado há anos. Talvez ainda encontremos os recibos lá."},
  "Ele tira um mapa do bolso e aponta uma rua estreita perto do templo."
 },{
  C("Investigar o escritório do tesoureiro","temple_1",{requires={chronicle_evidence=true}}),
  C("Voltar ao arquivo","archive"),
  C("Consultar Eleonora","crown")
 })
 S("temple_1","A capela interditada",{
  "A capela abandonada cheira a cera velha e umidade. As estátuas ainda estão nos nichos, mas suas placas foram arrancadas. Você ouve o eco dos próprios passos entre os bancos.",
  "No fundo do corredor, uma porta de bronze está presa por quatro peças móveis. Ao lado, um mural desbotado conserva parte de um desenho.",
  "Elizabeth vibra na bainha quando você chega perto.",
  {"elizabeth","Alguém não queria visitas."}
 },{
  C("Examinar os selos","temple_2"),
  C("Ler o mural da capela","temple_3"),
  C("Voltar ao arquivo","archive")
 })
 S("temple_2","A fechadura dos quatro selos",{
  "Quatro selos repousam num trilho: uma chave, um sol, uma lua e uma coroa. A superfície está desgastada pelos dedos de quem os movia antes de a capela ser fechada.",
  "Ao tocar uma das peças, você percebe que ela está solta dentro do trilho.",
  "Do outro lado da porta, não se ouve nada."
 },{C("Consultar o mural","temple_3"),C("Voltar à capela","temple_1")},"seals")
 S("temple_3","A liturgia da contabilidade",{
  "A luz da lamparina revela uma chave desenhada no começo do mural. Depois dela, o sol aparece no horizonte. A lua ocupa a terceira figura, e a última mostra uma coroa.",
  "Junto à última figura, alguém gravou uma reclamação sobre o horário do tesoureiro.",
  {"elizabeth","Mil anos e ainda não inventaram uma chave comum."}
 },{
  C("Retornar à fechadura","temple_2",{set={seal_hint=true}}),
  C("Voltar ao arquivo","archive")
 })
 S("seals_open","Os livros do tesoureiro",{
  "A fechadura cede. Um cheiro de papel úmido sai pela fresta. Você entra numa sala baixa, cercada de caixas e livros empilhados.",
  "Na primeira gaveta há recibos de pagamento a mercenários. Na segunda, cópias de remessas para Valdória. Entre as remessas, há nomes de aldeias da fronteira e datas posteriores ao encerramento da guerra.",
  "Sobre a mesa repousa um grimório de prata, aberto na página de um diagrama da estação.",
  "Passos ecoam do outro lado da porta."
 },{
  C("Copiar os pagamentos","temple_5",{once="temple_proof",set={temple_payments=true}}),
  C("Guardar o grimório de manutenção","temple_5",{item="tome",once="temple_tome"}),
  C("Recuar ao arquivo","archive")
 })
 S("temple_5","O guardião dos livros",{
  "Um homem de manto escuro surge no corredor. As runas em suas mangas se acendem quando ele vê os livros abertos.",
  {"archmage","Afaste-se da mesa."},
  "Ele estende a mão para os documentos.",
  {"archmage","Não sabe o que pode acontecer se essas folhas saírem daqui."},
  "Elizabeth vibra contra a bainha. O homem olha para a espada, depois para a marca em seu pulso."
 },{
  {label="Defender os documentos",enemy="archmage",win="temple_6",flee="archive",once="temple_mage"},
  C("Mostrar que as cópias foram distribuídas","temple_6",{requires={public_archive=true}}),
  C("Recolher o depoimento do guardião derrotado","temple_6",{requires={temple_mage=true}}),
  C("Sair sem entregar os registros","archive"),
  C("Voltar à sala dos livros","seals_open")
 })
 S("temple_6","A ordem do inquisidor",{
  "O arquimago se apoia na mesa e observa as cópias. Seu manto ainda traz o selo do templo.",
  {"archmage","Recebi ordens de guardar os registros. O inquisidor mandou retirar os recibos das remessas recentes."},
  "Ele aponta para uma assinatura.",
  {"archmage","Esse homem trabalha no escritório dele. Nasci muito depois do primeiro desvio da fonte. Só posso responder pelas ordens que recebi."},
  "Ele demora a continuar.",
  {"archmage","Se escrever meu nome, preciso que alguém me proteja quando descobrirem."}
 },{
  C("Aceitar o depoimento e registrar seus limites","temple_7",{once="temple_witness",set={temple_witness=true},faction={crown=5}}),
  C("Preservar somente os documentos","temple_7"),
  C("Voltar ao arquivo","archive")
 })
 S("temple_7","O fim do segredo",{
  "No arquivo, o representante da guilda examina as anotações trazidas da capela e procura os contratos da estrada.",
  {"archivist","Vamos conferir estas ordens com os registros das caravanas."},
  "Ele reúne os papéis com um cordão vermelho e os coloca junto aos documentos da estação.",
  "O arquivista afasta a lamparina para que você possa examinar os documentos mais uma vez."
 },{
  C("Voltar ao arquivo real","archive"),
  C("Levar as provas ao julgamento","royal_trial",{requires=final}),
  C("Levar as provas ao conselho","council",{requires=final})
 })
 -- O salão ensina a magia em um contexto que não interrompe a história.
 S("mirror_1","A lição do mago",{
  "Você encontra o mago tentando apagar um pequeno incêndio na manga. Ele esconde o tecido atrás das costas quando percebe sua presença.",
  {"mage","Ah, você veio estudar! Excelente."},
  "Ele abre um armário. De dentro, tira um espelho coberto de inscrições.",
  {"mage","Isto reproduz um adversário. Não deveria causar nenhum dano permanente."},
  "Você encara a manga queimada.",
  {"hero","Não deveria?"}
 },{
  C("Entrar no salão dos reflexos","mirror_2"),
  C("Estudar a técnica de conjuração","mirror_3"),
  C("Voltar ao castelo","castle")
 })
 S("mirror_2","Um adversário feito de luz",{
  "A superfície do espelho escurece. Uma figura atravessa o vidro e fica diante de você. Tem seu rosto, suas roupas e um sorriso confiante que você não se lembra de ter feito.",
  "Elizabeth vibra na bainha.",
  {"elizabeth","Ah, não. Dois de você."},
  "O reflexo ergue as mãos. Três círculos de luz aparecem no ar e se fecham sobre a palma dele.",
  "O mago desaparece atrás de uma coluna.",
  {"mage","Não se distraia com o rosto! Observe as runas!"},
  "Uma faísca atinge o chão entre vocês. A imagem assume posição de combate."
 },{
  {label="Enfrentar o reflexo",enemy="mirror",win="mirror_4",flee="castle",once="mirror_duel"},
  C("Rever as técnicas","mirror_3"),
  C("Consultar a avaliação","mirror_4",{requires={mirror_duel=true}}),
  C("Voltar ao castelo","castle")
 })
 S("mirror_3","O tempo de uma runa",{
  "O mago ergue a mão. Três círculos aparecem no ar; anéis de luz convergem sobre eles.",
  {"mage","Agora."},
  "Ele toca o primeiro quando as bordas se encontram. O círculo explode num brilho dourado. Tenta o seguinte cedo demais, e a luz apenas se apaga.",
  {"mage","A energia não espera. E se errar, ela já terá saído de você."},
  "Ele repete o movimento mais devagar, deixando que você acompanhe o ritmo."
 },{
  C("Estudar os fundamentos","mirror_2",{stat={int=1},once="mirror_study",minutes=90}),
  C("Praticar contra o reflexo","mirror_2"),
  C("Voltar ao castelo","castle")
 })
 S("mirror_4","O reflexo se desfaz",{
  "O reflexo se desfaz em pequenas partículas de luz. Você tenta recuperar o fôlego enquanto o mago anota alguma coisa.",
  {"mage","Interessante. Muito interessante."},
  {"hero","Isso quer dizer que eu fui bem?"},
  "Ele continua escrevendo.",
  {"elizabeth","Anote que a espada se comportou de maneira impecável."}
 },{
  C("Pedir a avaliação","mirror_5"),
  C("Voltar ao castelo","castle")
 })
 S("mirror_5","Um erro que pode ser estudado",{
  "O mago deixa a folha do combate sobre a mesa. Aponta dois momentos em que as runas do reflexo se acenderam antes do ataque.",
  {"mage","Quando essas runas aparecem, uma barreira pode salvar sua pele. E, se um golpe comum bastar, não desperdice mana."},
  "Ele abre um manual cheio de anotações e marca as páginas com pequenos pedaços de tecido.",
  {"mage","Leve isto. Eu já decorei metade e perdi a outra metade."}
 },{
  C("Aceitar a avaliação e o manual","mirror_6",{xp=30,xpOnce="mirror_xp"}),
  C("Perguntar pelos conjuradores do templo","mirror_6")
 })
 S("mirror_6","Os antigos alunos",{
  "O mago guarda o espelho e retira uma carta de uma gaveta.",
  {"mage","Alguns dos conjuradores da estação foram meus alunos. Reconheço as técnicas que usam."},
  "Ele escreve algumas linhas, pausa e acrescenta um desenho da sua marca.",
  {"mage","Se o comandante da estação insistir que você não pode tocar no mecanismo, mostre isto. Talvez ainda respeite a assinatura de quem o ensinou."}
 },{
  C("Levar a carta de orientação","mirror_7",{once="mage_support",set={mage_support=true}}),
  C("Agradecer pelo treinamento","mirror_7")
 })
 S("mirror_7","O diploma errado",{
  "O mago entrega o documento com um selo de cera. Você lê seu nome, {hero}, e a expressão 'operador arcano'. Ao lado, uma anotação menor diz 'encanador de emergência'.",
  {"hero","O que é isso?"},
  "Ele aproxima o papel do rosto.",
  {"mage","Ah. Usei o carimbo errado."},
  {"elizabeth","Deixe assim. É a primeira coisa que ele escreveu que faz sentido."}
 },{
  C("Voltar ao castelo","castle"),
  C("Consultar o arquivo real","archive"),
  C("Ir à praça","town")
 })
 -- O mecanismo físico é a condição comum de todos os finais políticos.
 S("source_1","A fonte sob a serra",{
  "A escadaria termina diante de uma caverna tão profunda que as luzes das paredes parecem estrelas distantes. Colunas de cristal atravessam o reservatório. Sob a água, uma estrutura enorme emite pulsos de luz. A marca em seu pulso responde a cada um deles.",
  "Você se aproxima da balaustrada. Dois rios de energia deveriam sair da mesma fonte. Um deles brilha como o céu de Valdória. O outro termina numa placa de metal negra, cercada de rachaduras luminosas.",
  "Uma engenheira segura um diagrama enquanto um homem de chifres aproxima uma lamparina da máquina. A placa vibra. Uma descarga percorre o teto.",
  {"engineer","Fique longe da válvula! A pressão está subindo do outro lado!"},
  "Ela percebe a luz em seu pulso e deixa o diagrama cair.",
  {"engineer","Espere... onde conseguiu essa marca?"}
 },{
  C("Consultar os engenheiros","source_3",{set={source_seen=true}}),
  C("Negociar a entrada na sala de manutenção","source_4",{set={source_seen=true}}),
  C("Operar o conduto autorizado","source_2",{requires={source_access=true,conduit_solved=false},set={source_seen=true}}),
  C("Rever o mecanismo já reparado","source_6",{requires={conduit_solved=true},set={source_seen=true}}),
  C("Retornar às ruínas","vault")
 })
 S("source_2","O conduto da distribuição",{
  "Nove fragmentos ocupam o quadro de manutenção. Os encaixes brilham fracamente, e as peças giram quando você encosta nelas. Um fio de energia azul se acumula na entrada.",
  "A engenheira mantém a mão sobre a alavanca principal.",
  {"engineer","Quando o último encaixe fechar, eu libero o teste."},
  "O homem de chifres se abaixa junto ao reservatório, esperando o seu sinal."
 },{C("Consultar o diagrama técnico","source_3"),C("Recuar à sala principal","source_1")},"conduit")
 S("source_3","Uma válvula para cada lado",{
  "A engenheira abre seu diagrama. O engenheiro da fronteira coloca outro sobre a mesma mesa. As linhas coincidem até o distribuidor central, onde os papéis passam a mostrar caminhos diferentes.",
  {"technician","O meu termina na aldeia. O seu termina em Valdória."},
  "Ela alinha as duas folhas contra a luz.",
  {"engineer","Porque isto era um único sistema."},
  "Os dois olham para a porta guardada por soldados do templo.",
  {"engineer","Só precisamos que nos deixem chegar ao quadro."}
 },{
  C("Registrar o diagrama e pedir acesso","source_4",{set={source_diagram=true,source_seen=true}}),
  C("Operar o quadro com autorização","source_2",{requires={source_access=true,conduit_solved=false}}),
  C("Voltar à sala principal","source_1")
 })
 S("source_4","A autorização do templo",{
  "O comandante espera no alto da escada. O selo do templo brilha na armadura. Dois guardas cruzam lanças diante da sala de manutenção.",
  {"commander","Ordens do inquisidor. Ninguém altera o fluxo."},
  "Uma descarga ilumina a caverna. A engenheira aponta para as rachaduras que se espalham pela placa de metal.",
  {"engineer","Se isso ceder, não vai restar fluxo para alterar! Nem aqui, nem em Valdória!"},
  "O comandante olha para os soldados. Um deles já se afastou da balaustrada.",
  "Elizabeth fala tão baixo que apenas você consegue ouvir.",
  {"elizabeth","Ele tem uma ordem. Nós temos uma montanha inteira prestes a desabar sobre essa ordem."},
  "O comandante estende a mão, esperando que você apresente o que trouxe."
 },{
  C("Mostrar o selo e a carta da fronteira","source_5",{requires={seal=true,letter=true},set={source_access=true,source_seen=true}}),
  C("Apresentar a orientação do mago","source_5",{requires={mage_support=true},set={source_access=true,source_seen=true}}),
  {label="Enfrentar a guarda que bloqueia a manutenção",enemy="station_guard",win="source_5",flee="vault",once="source_guard"},
  C("Usar o acesso já conquistado","source_5",{requires={source_access=true}}),
  C("Retornar à sala principal","source_1")
 })
 S("source_5","A sala de manutenção aberta",{
  "A porta da sala de manutenção está aberta. Os engenheiros passam carregando ferramentas. Um deles gira a válvula auxiliar, e o ruído do reservatório diminui.",
  "Na parede, o quadro de nove peças começa a brilhar. A engenheira seca as mãos no avental.",
  {"engineer","A água de Valdória vai continuar circulando por enquanto. Temos tempo para consertar este trecho."},
  "Ela indica o quadro e espera que você se aproxime."
 },{
  C("Autorizar a manutenção e operar o quadro","source_2",{requires={conduit_solved=false},set={source_access=true,source_seen=true}}),
  C("Conferir o circuito reparado","source_6",{requires={conduit_solved=true},set={source_access=true,source_seen=true}}),
  C("Retornar à sala principal","source_1")
 })
 S("source_6","A prova de que a rede pode funcionar",{
  "O último encaixe se fecha. Por um segundo, nada acontece.",
  "Então uma coluna de luz atravessa o reservatório. As runas da caverna acendem em círculos, primeiro junto aos pés dos engenheiros, depois até as torres do teto. A água percorre o conduto restaurado e entra no reservatório de teste do ramal norte.",
  "O engenheiro da fronteira corre até o medidor.",
  {"technician","Olhe o medidor! O ramal do norte voltou a receber energia!"},
  "Ele ri, abraça a colega por um instante e torna a olhar para a agulha. Lá no alto, a pedra da montanha vibra como um sino.",
  "Você sente a marca aquecer. O engenheiro nota a luz em seu pulso, anota os valores do teste e pede à colega que envie o resultado ao mago de Valdória.",
  "Elizabeth vibra na bainha, com uma animação que não demonstrava desde a invocação.",
  {"elizabeth","Parece que a sua porta está começando a abrir."}
 },{
  C("Registrar o plano técnico compartilhado","source_7",{requires={conduit_solved=true},set={source_plan=true,source_seen=true},once="source_plan_public",faction={demons=6}}),
  C("Conferir as próximas decisões","source_7",{requires={conduit_solved=true},set={source_plan=true,source_seen=true}}),
  C("Retornar ao quadro","source_1")
 })
 S("source_7","Uma solução, várias decisões",{
  "Os engenheiros colocam o relatório sobre a mesa. Dois pequenos reservatórios de teste brilham com a mesma intensidade.",
  {"engineer","É possível manter os dois lados. Mas alguém vai ter de controlar as válvulas quando o próximo governante resolver pedir mais do que a fonte aguenta."},
  "O engenheiro da fronteira assina a folha e passa a pena à colega.",
  "Você recolhe o relatório. No andar de cima, ainda se ouvem os passos dos soldados."
 },{
  C("Convocar o conselho","council",{requires=final}),
  C("Retomar o tratado negociado","peace",{requires={peace_ready=true,war_resolved=false}}),
  C("Retomar a reforma da coroa","royal_reform",{requires={trial_proved=true,war_resolved=false}}),
  C("Retomar o acordo com Seraphina após a conquista","demon_end",{requires={final_inquisitor=true,war_resolved=false}}),
  C("Voltar à aldeia e ouvir Seraphina","border"),
  C("Retornar ao castelo","castle"),
  C("Acompanhar a reconstrução","epilogue",{requires={war_resolved=true}})
 })
 -- O mundo após a decisão permanece jogável, salvo se o jogador decidir voltar para casa.
 S("after_1","A primeira semana sem ultimatos",{
  "Os soldados recolhem as tendas da estrada. Perto da ponte, trabalhadores substituem as tábuas partidas. Uma mulher leva uma cesta de pães para a equipe e volta a conversar com o guarda que anota as entregas.",
  "Na aldeia, uma pequena assembleia ocupa a sala da escola. Há lugares vazios junto à mesa. Do lado de fora, um vendedor já anunciou a volta das caravanas."
 },{
  C("Participar da assembleia de reconstrução","after_2"),
  C("Encontrar os companheiros na taverna","after_3"),
  C("Decidir onde viver","after_5"),
  C("Voltar à praça","town")
 })
 S("after_2","A primeira verba",{
  "Três folhas cobrem a mesa da assembleia. A primeira lista famílias sem abrigo; a segunda, estradas danificadas; a terceira, peças que a estação precisa substituir.",
  "O intendente coloca a bolsa do orçamento ao lado delas.",
  {"quartermaster","Temos dinheiro para começar uma dessas obras imediatamente. As outras vão ter de esperar."},
  "Os moradores começam a discutir. Uma mulher da fronteira mostra o cobertor que trouxe consigo desde a serra."
 },{
  C("Priorizar os abrigos","after_4",{once="rebuild_choice",set={rebuild_shelter=true}}),
  C("Priorizar as estradas","after_4",{once="rebuild_choice",set={rebuild_road=true}}),
  C("Priorizar a manutenção da fonte","after_4",{once="rebuild_choice",set={rebuild_source=true}}),
  C("Consultar as contas da reconstrução","after_4",{requires={rebuild_choice=true}}),
  C("Voltar à cidade","town")
 })
 S("after_3","Uma mesa sem coroas",{
  "Lilith junta duas mesas no meio da taverna. Morgana chega sem a armadura. O salão está cheio de viajantes dos dois lados da serra.",
  "Uma carta de Seraphina repousa sobre o balcão. Eleonora enviou outra, prometendo aparecer depois das audiências.",
  {"lilith","Hoje ninguém discute a estação enquanto eu estiver servindo comida."},
  "Elizabeth começa a protestar. Lilith coloca uma caneca vazia diante da espada.",
  {"lilith","Você não bebe. Mas é de longe a cliente que mais fala."},
  "Morgana ergue a taça. Os viajantes das mesas vizinhas fazem o mesmo. Por alguns segundos, os gritos da guerra parecem pertencer a outra vida."
 },{
  C("Brindar com os companheiros","after_5",{once="after_toast",relation={lilith=2,morgana=2,azura=2},minutes=60}),
  C("Conversar com Lilith sobre o futuro","tavern_talk"),
  C("Visitar Azura no observatório","stars_5"),
  C("Voltar à praça","town")
 })
 S("after_4","A prestação de contas",{
  "Os moradores se reúnem diante da lista de gastos. Um trabalhador pergunta pelo preço da madeira. O intendente abre o livro e mostra o recibo. Outra mulher aponta para o nome da própria aldeia na lista.",
  "Uma pequena insígnia é colocada sobre a mesa.",
  {"guard","É pelo trabalho que fez. Não precisa usar, se não quiser."},
  "Do lado de fora, os carpinteiros continuam descarregando as carroças."
 },{
  C("Aceitar a insígnia","after_5",{item="badge",once="after_badge"}),
  C("Deixar o reconhecimento aos trabalhadores","after_5",{once="after_badge",faction={guild=5}}),
  C("Voltar à assembleia","after_1")
 })
 S("after_5","A escolha que era sua desde o início",{
  "As mesmas velas cercam o círculo de mármore. Desta vez, não há sacerdotes observando. O mago abre o livro, gira um cristal e observa as runas se acenderem.",
  "A imagem surge no centro. É o seu quarto. Não um desenho, não uma lembrança. Você reconhece a posição da janela e os objetos que deixou sobre a mesa. Do outro lado do portal, nada se move.",
  {"mage","O caminho está estável. Desta vez, só atravessa se quiser."},
  "Você se aproxima. A luz toca suas mãos. Elizabeth permanece quieta, até que a bainha começa a vibrar.",
  {"elizabeth","Eu preparei um discurso enorme. Era muito bonito."},
  "Ela faz uma pausa.",
  {"elizabeth","Mas acho que vou esquecer tudo. Se for embora, não me deixe numa prateleira torta, está bem?"},
  "O mago se afasta para lhe dar espaço. Do corredor, chegam as vozes da guarda, o sino da praça e o vento passando pelas janelas. Você olha para o portal e, depois, para Eldória."
 },{
  C("Construir uma vida em Eldória","after_6",{set={life_home=true}}),
  C("Continuar viajando por Eldória","after_7",{set={life_travel=true,life_returned=false}}),
  C("Atravessar o portal e voltar ao meu mundo","after_7",{requires={war_resolved=true,conduit_solved=true},set={life_returned=true},once="return_home"}),
  C("Adiar a decisão","epilogue")
 })
 S("after_6","Uma casa, não um pedestal",{
  "O quarto junto à praça tem uma cama, uma janela e uma pequena prateleira. Da rua, chegam as vozes dos vendedores abrindo as bancas.",
  "Elizabeth está apoiada contra a parede, ao lado da cama. Sua voz chama a atenção para a prateleira.",
  {"elizabeth","Aquela prateleira poderia ser um pouco mais alta."},
  "Você abre a janela. A fumaça das primeiras fornadas sobe sobre os telhados. Não há sacerdotes esperando no corredor. A porta está destrancada."
 },{
  C("Descansar no quarto","after_6",{rest=true,minutes=480}),
  C("Ir à praça","town"),
  C("Visitar Lilith","tavern"),
  C("Visitar Azura","dragon"),
  C("Rever a decisão sobre o portal","after_5")
 })
 S("after_7","A última página, por enquanto",{
  "O mapa de Eldória repousa aberto sobre a mesa. Há estradas que você já conhece e lugares marcados apenas por desenhos de montanhas.",
  "Elizabeth vibra na bainha.",
  {"elizabeth","Essa região aqui. Nunca estive lá."},
  "A luz da manhã entra pela janela, iluminando os caminhos que seguem para além de Valdória."
 },{
  C("Continuar a viajar","town",{requires={life_returned=false}}),
  C("Revisitar a fronteira","border",{requires={life_returned=false}}),
  C("Voltar ao portal","after_5",{requires={life_returned=false}}),
  C("Começar uma nova aventura (reinicia o progresso atual)",nil,{requires={life_returned=true},restart=true})
 })
 V("after_7",{life_returned=true},"A luz do portal envolve você. Ao abrir os olhos, reconhece o quarto de onde partiu. A marca em seu pulso se apaga. A voz de Elizabeth, pela primeira vez, fica em silêncio. Você voltou para casa. Fim da aventura.")
 V("after_7",{life_returned=false},"Elizabeth pede que você compre um mapa maior. A próxima viagem não precisa de uma coroação nem de um discurso. Basta escolher a estrada.")
 V("after_3",{dragon_ally=true},"Azura surge na porta, entra de lado para não destruir o batente e reclama que ninguém reservou espaço para a sua cauda. Lilith arrasta mais duas cadeiras.")
 -- Provas e alianças conquistadas em outros atos abrem soluções adicionais.
 A("royal_trial",C("Expor a ordem de extração e o desvio de remédios","royal_reform",{requires={mine_order=true,smug_proof=true,chronicle_evidence=true,seal=true,source_seen=true,heard_seraphina=true,war_resolved=false},set={trial_proved=true}}))
 A("council",C("Apresentar o plano técnico e o testemunho de Azura","peace",{requires={source_plan=true,conduit_solved=true,dragon_testimony=true,chronicle_evidence=true,war_resolved=false},set={peace_basis="witness",peace_ready=true}}))
 A("council",C("Convocar os escribas e o arquimago","peace",{requires={public_archive=true,temple_witness=true,smug_proof=true,war_resolved=false},set={public_proof=true,peace_basis="archive",peace_ready=true}}))
 A("war",C("Negociar a retirada das tropas pela rota abastecida","peace",{requires={relief_station=true,protected=true,source_plan=true,conduit_solved=true,war_resolved=false},set={peace_basis="evacuation",peace_ready=true}}))
 V("council",{chronicle_evidence=true},"A cronologia certificada está sobre a mesa, pronta para ser comparada às contas.")
 V("council",{temple_payments=true},"Os pagamentos a mercenários aparecem no livro do tesoureiro.")
 V("council",{source_plan=true},"Os engenheiros entregam o relatório do circuito reparado.")
 V("war",{protected=true},"A comandante confirma que a rota de retirada protegeu parte da população.")
 V("war",{mage_support=true},"A carta do mago descreve as técnicas dos conjuradores da estação.")
 V("epilogue",{rebuild_shelter=true},"A reconstrução prioriza os abrigos e reservas das famílias.")
 V("epilogue",{rebuild_road=true},"As estradas recebem os primeiros reparos do orçamento.")
 V("epilogue",{rebuild_source=true},"A equipe conjunta fiscaliza a manutenção preventiva da fonte.")
 V("epilogue",{life_home=true},"Seu quarto em Valdória permanece disponível.")
 -- O jogador que abandonou um julgamento ou negociação pode retomar sua decisão.
 A("demoncourt",C("Retomar a decisão após a conquista","demon_end",{requires={final_inquisitor=true,war_resolved=false}}))
 A("crown",C("Retomar a reforma","royal_reform",{requires={trial_proved=true,war_resolved=false}}))
 A("council",C("Retomar o tratado","peace",{requires={peace_ready=true,war_resolved=false}}))
 -- Impede que uma resolução da guerra seja substituída por outra no mesmo save.
 for _,id in ipairs({"crown","demoncourt","war","council","royal_trial","royal_reform","peace","demon_end"}) do
  A(id,C("Acompanhar a reconstrução","epilogue",{requires={war_resolved=true}}))
 end
end