-- Atos III–V: reconstrução histórica, decisão sobre a fonte e desfechos (35 cenas).
return function(W)
 local H=require("data.story_builder")(W)
 local S,C,A,V=H.S,H.C,H.A,H.V
 local final={letter=true,seal=true,heard_seraphina=true,source_seen=true,war_resolved=false}
 S("chronicle_1","O arquivo das quatro datas",{
  "O arquivista coloca a carta da curandeira ao lado das contas de transporte. Agora há um problema concreto a investigar: o acordo original era temporário, mas os carregamentos continuaram. Quatro conjuntos de documentos sobreviveram sem as etiquetas originais.",
  "Se conseguir organizar os acontecimentos, você poderá demonstrar a sequência sem depender da interpretação do templo."
 },{
  C("Organizar os documentos","chronicle_2"),
  C("Examinar as referências cruzadas","chronicle_3"),
  C("Voltar ao arquivo","archive")
 })
 S("chronicle_2","A cronologia incompleta",{
  "Quatro placas representam o tratado, a retirada da energia, a escassez e a mobilização. O arquivista pede que você reconstrua a ordem dos acontecimentos a partir das referências preservadas. Cada documento pode ser deslocado sobre o quadro.",
  "Ele não quer que você escolha uma versão conveniente. Quer que todas as relações entre as datas sejam respeitadas."
 },{C("Reexaminar as cartas antigas","chronicle_3"),C("Retornar à mesa","chronicle_1")},"chronicle")
 S("chronicle_3","A carta que cita outra carta",{
  "O primeiro carregamento menciona um tratado que já havia sido assinado. Um relatório da serra registra a escassez depois da retirada. Uma ordem militar afirma que a mobilização foi decidida em resposta às reservas baixas.",
  "A cronologia permite distinguir o acordo inicial, a violação e a reação dos povos. Não demonstra, sozinha, quem tomou cada decisão."
 },{
  C("Levar as relações ao quadro","chronicle_2",{set={chronicle_hint=true}}),
  C("Voltar ao arquivo","archive")
 })
 S("chronicle_proof","A ordem dos acontecimentos",{
  "As quatro placas se alinham. O arquivista confere as referências e reconhece a sequência: houve um acordo, depois a retirada, em seguida a escassez e por fim a mobilização. Os relatórios contradizem a versão de que a ameaça demoníaca teria iniciado a apropriação.",
  "Ele prepara uma cópia certificada. O selo físico da estação ainda será necessário para demonstrar os termos exatos."
 },{
  C("Certificar a cronologia","chronicle_5",{once="chronicle_evidence",set={chronicle_evidence=true}}),
  C("Examinar as assinaturas","chronicle_5"),
  C("Voltar ao arquivo","archive")
 })
 S("chronicle_5","A assinatura impossível",{
  "Uma ordem de manutenção supostamente renovada após o cessar-fogo possui a assinatura de uma rainha morta anos antes. A tinta pertence a uma remessa posterior. A cópia pode ter sido reutilizada para justificar a continuidade do desvio.",
  "No verso há uma referência ao escritório do tesoureiro, hoje dentro de uma capela interditada. É a próxima pista verificável."
 },{
  C("Pedir que o arquivista certifique a cópia","chronicle_6",{set={forged_order=true}}),
  C("Investigar a capela","temple_1",{requires={chronicle_evidence=true}}),
  C("Retornar ao arquivo","archive")
 })
 S("chronicle_6","Uma prova que pode sobreviver",{
  "Dois escribas comparam o papel com documentos da época. Eles aceitam testemunhar sobre a data e a assinatura, não sobre a intenção de quem criou o documento. O arquivista sugere guardar exemplares em lugares diferentes.",
  "Você pode distribuir cópias aos representantes da guilda e das aldeias. Assim, uma apreensão não será suficiente para apagar o caso."
 },{
  C("Distribuir cópias certificadas","chronicle_7",{once="archive_copies",set={public_archive=true},faction={guild=7}}),
  C("Guardar cópias protegidas no arquivo","chronicle_7",{once="archive_copies",set={public_archive=true}}),
  C("Voltar ao arquivo","archive")
 })
 S("chronicle_7","O registro que não depende da coroa",{
  "O arquivista entrega o inventário das cópias. Você possui uma cronologia verificável, uma suspeita de falsificação e uma direção para continuar investigando. A capela do tesoureiro poderá explicar quem financiou as remessas depois do prazo.",
  "A pesquisa não substitui a visita à estação, mas evita que você chegue lá acreditando apenas na palavra de uma das rainhas."
 },{
  C("Investigar o escritório do tesoureiro","temple_1",{requires={chronicle_evidence=true}}),
  C("Voltar ao arquivo","archive"),
  C("Consultar Eleonora","crown")
 })
 S("temple_1","A capela interditada",{
  "O arquivo registra a capela como depósito do antigo tesoureiro. O corredor cheira a pedra úmida. Alguém retirou as placas com nomes dos administradores, mas deixou um mecanismo de quatro selos diante da porta.",
  "Morgana havia garantido que seu passe permite consultar registros públicos; esta sala, porém, foi fechada pelo templo. Você poderá investigar o mecanismo e terá de responder pela entrada."
 },{
  C("Examinar os selos","temple_2"),
  C("Ler o mural da capela","temple_3"),
  C("Voltar ao arquivo","archive")
 })
 S("temple_2","A fechadura dos quatro selos",{
  "Quatro peças de bronze podem trocar de lugar em um trilho. A chave, o sol, a lua e a coroa representam a ordem usada pelo tesoureiro para abrir o escritório. Um erro não dispara armadilhas, mas a fechadura permanece fechada.",
  "Há um mural com a sequência do rito na parede do corredor."
 },{C("Consultar o mural","temple_3"),C("Voltar à capela","temple_1")},"seals")
 S("temple_3","A liturgia da contabilidade",{
  "O mural mostra uma chave diante do nascer do sol. A lua ocupa a posição seguinte, e a coroa encerra o desenho. O tesoureiro transformava uma instrução simples de manutenção em um ritual solene.",
  {"hero","Nem para esconder as contas eles conseguiram fugir da burocracia."}
 },{
  C("Retornar à fechadura","temple_2",{set={seal_hint=true}}),
  C("Voltar ao arquivo","archive")
 })
 S("seals_open","Os livros do tesoureiro",{
  "A porta abre sobre caixas etiquetadas com o ano da última ampliação da rede. Você encontra pagamentos a mercenários, ordens de remessa e cópias da autorização supostamente renovada. Um grimório de prata repousa ao lado de um manual da estação.",
  "Os documentos ligam a administração atual à continuidade do desvio. Eles também explicam por que os postos de saúde registravam entregas inexistentes."
 },{
  C("Copiar os pagamentos","temple_5",{once="temple_proof",set={temple_payments=true}}),
  C("Guardar o grimório de manutenção","temple_5",{item="tome",once="temple_tome"}),
  C("Recuar ao arquivo","archive")
 })
 S("temple_5","O guardião dos livros",{
  "Um arquimago surge no corredor quando a porta é aberta. Ele não é o inquisidor que dirige o templo: foi contratado para guardar os registros. Alega que a divulgação dos documentos provocará uma guerra.",
  "Você pode demonstrar que as cópias já estão preservadas, convencê-lo a prestar depoimento ou enfrentar sua tentativa de apreender o material."
 },{
  {label="Defender os documentos",enemy="archmage",win="temple_6",flee="archive",once="temple_mage"},
  C("Mostrar que as cópias foram distribuídas","temple_6",{requires={public_archive=true}}),
  C("Recolher o depoimento do guardião derrotado","temple_6",{requires={temple_mage=true}}),
  C("Sair sem entregar os registros","archive"),
  C("Voltar à sala dos livros","seals_open")
 })
 S("temple_6","A ordem do inquisidor",{
  "O arquimago admite que recebeu instruções para impedir o acesso às contas. Ele conhece os pagamentos, mas não participou da primeira apropriação ocorrida há séculos. Em troca de proteção para testemunhar, aceita identificar o escritório que emitiu as ordens recentes.",
  "O depoimento permite separar os responsáveis contemporâneos das pessoas que apenas herdaram uma instituição."
 },{
  C("Aceitar o depoimento e registrar seus limites","temple_7",{once="temple_witness",set={temple_witness=true},faction={crown=5}}),
  C("Preservar somente os documentos","temple_7"),
  C("Voltar ao arquivo","archive")
 })
 S("temple_7","O fim do segredo",{
  "Os documentos são catalogados. A guilda confirma que os pagamentos a mercenários correspondem aos registros das caravanas; o arquivista confronta a assinatura com as ordens de extração. Ainda falta verificar a estrutura física da fonte e decidir como restaurá-la.",
  "A investigação passa a oferecer alternativas ao confronto militar."
 },{
  C("Voltar ao arquivo real","archive"),
  C("Levar as provas ao julgamento","royal_trial",{requires=final}),
  C("Levar as provas ao conselho","council",{requires=final})
 })
 -- O salão ensina a magia em um contexto que não interrompe a história.
 S("mirror_1","A lição do mago",{
  "O mago da invocação recebe você na sala de treinamento. Ele ainda tenta compreender a marca, mas reconhece que a energia da antiga rede pode ser canalizada em feitiços simples. Um espelho de treinamento reproduz um adversário sem enviar tropas à fronteira.",
  {"hero","Dessa vez o ritual vem com manual?"},
  "Ele coloca um manual sobre a mesa, depois tira outro debaixo dele. Finalmente entrega o certo."
 },{
  C("Entrar no salão dos reflexos","mirror_2"),
  C("Estudar a técnica de conjuração","mirror_3"),
  C("Voltar ao castelo","castle")
 })
 S("mirror_2","Um adversário feito de luz",{
  "O espelho projeta uma cópia de você. A imagem prepara magias, guarda e golpes pesados de acordo com os padrões ensinados pelo mago. O salão permite que você reconheça essas intenções antes de agir.",
  "A cópia não tem vontade própria nem conhece o que acontecerá na serra. Ela existe para testar sua atenção."
 },{
  {label="Enfrentar o reflexo",enemy="mirror",win="mirror_4",flee="castle",once="mirror_duel"},
  C("Rever as técnicas","mirror_3"),
  C("Consultar a avaliação","mirror_4",{requires={mirror_duel=true}}),
  C("Voltar ao castelo","castle")
 })
 S("mirror_3","O tempo de uma runa",{
  "O mago desenha círculos no ar. A energia se concentra em cada ponto e precisa ser liberada no momento certo. Uma conjuração precisa produz um efeito mais forte; um erro gasta mana sem alcançar a mesma potência.",
  "Ele explica que estudar amplia a tolerância do ritual, e que uma barreira pode ser melhor que um ataque quando o inimigo prepara uma magia."
 },{
  C("Estudar os fundamentos","mirror_2",{stat={int=1},once="mirror_study",minutes=90}),
  C("Praticar contra o reflexo","mirror_2"),
  C("Voltar ao castelo","castle")
 })
 S("mirror_4","O reflexo se desfaz",{
  "A imagem perde forma e se transforma em pequenos pontos de luz. O mago registra os feitiços e as reações que você usou. Elizabeth reclama que a avaliação não inclui comentários sobre elegância.",
  "O treinamento não torna ninguém invencível, mas você agora reconhece padrões de conjuração usados pelos guardas rúnicos."
 },{
  C("Pedir a avaliação","mirror_5"),
  C("Voltar ao castelo","castle")
 })
 S("mirror_5","Um erro que pode ser estudado",{
  "O mago compara o ritmo das runas com o relatório do salão. Ele explica como manter a defesa, recuperar concentração e evitar gastar mana quando um golpe comum seria suficiente. O manual permite revisar a teoria depois.",
  "Você pode usar o conhecimento para enfrentar o arquimago ou escolher outra forma de resolver a investigação."
 },{
  C("Aceitar a avaliação e o manual","mirror_6",{xp=30,xpOnce="mirror_xp"}),
  C("Perguntar pelos conjuradores do templo","mirror_6")
 })
 S("mirror_6","Os antigos alunos",{
  "O mago reconhece que alguns conjuradores que protegem a estação foram seus alunos. Ele não sabe quais aceitaram as ordens do inquisidor, mas conhece a origem das técnicas. Sugere que você observe o brilho das runas antes de cada ataque.",
  "Ele oferece uma carta explicando que sua marca permite operar a rede, independentemente da interpretação original da profecia."
 },{
  C("Levar a carta de orientação","mirror_7",{once="mage_support",set={mage_support=true}}),
  C("Agradecer pelo treinamento","mirror_7")
 })
 S("mirror_7","O diploma errado",{
  "A declaração traz seu nome, {hero}, e o título de operador arcano. Uma anotação burocrática ao lado diz 'encanador de emergência'. O mago oferece corrigir a profissão quando encontrar o carimbo.",
  {"elizabeth","Não peça para corrigir. Pela primeira vez, o papel combina com a situação."}
 },{
  C("Voltar ao castelo","castle"),
  C("Consultar o arquivo real","archive"),
  C("Ir à praça","town")
 })
 -- O mecanismo físico é a condição comum de todos os finais políticos.
 S("source_1","A fonte sob a serra",{
  "A escadaria da estação desce até uma câmara iluminada por água e cristais. A energia circula por dois ramais. Um deles conduz a Valdória; o outro deveria alimentar a fronteira, mas uma comporta de metal impede a circulação. Ao lado da comporta há um encaixe com o desenho de sua marca.",
  "Os engenheiros das duas margens confirmam que abrir a válvula sem reparar o conduto danificaria os dois sistemas. Restaurar a distribuição exige acesso à máquina e um caminho sem vazamentos."
 },{
  C("Consultar os engenheiros","source_3",{set={source_seen=true}}),
  C("Negociar a entrada na sala de manutenção","source_4",{set={source_seen=true}}),
  C("Operar o conduto autorizado","source_2",{requires={source_access=true,conduit_solved=false},set={source_seen=true}}),
  C("Rever o mecanismo já reparado","source_6",{requires={conduit_solved=true},set={source_seen=true}}),
  C("Retornar às ruínas","vault")
 })
 S("source_2","O conduto da distribuição",{
  "Nove peças de condução ocupam o quadro. A entrada azul recebe energia do reservatório; a saída dourada leva ao distribuidor. Gire cada fragmento até que a rede forme uma passagem contínua e todas as conexões estejam fechadas.",
  "A engenheira segura a válvula principal enquanto você organiza as peças. Sua marca autoriza o teste do mecanismo, mas não determina como os governantes dividirão o fluxo."
 },{C("Consultar o diagrama técnico","source_3"),C("Recuar à sala principal","source_1")},"conduit")
 S("source_3","Uma válvula para cada lado",{
  "Uma engenheira humana e um engenheiro demoníaco comparam seus diagramas. Os dois conhecem apenas parte da máquina desde que a administração separou as equipes. Juntos, confirmam que a rede foi projetada para distribuir energia a ambos os lados.",
  "O reparo pode restabelecer o fornecimento, mas os controles da sala estão sob vigilância do templo. Será necessário obter acesso antes de operar o quadro."
 },{
  C("Registrar o diagrama e pedir acesso","source_4",{set={source_diagram=true,source_seen=true}}),
  C("Operar o quadro com autorização","source_2",{requires={source_access=true,conduit_solved=false}}),
  C("Voltar à sala principal","source_1")
 })
 S("source_4","A autorização do templo",{
  "Um comandante do templo guarda a sala de manutenção. Sua ordem é impedir que a antiga distribuição seja alterada. Os engenheiros apresentam o risco de colapso, mas ele teme desobedecer ao inquisidor.",
  "O selo original demonstra que a marca possui autoridade técnica para operar o quadro. Os comprovantes, a carta do mago ou uma negociação também podem mudar a posição do comandante."
 },{
  C("Mostrar o selo e a carta da fronteira","source_5",{requires={seal=true,letter=true},set={source_access=true,source_seen=true}}),
  C("Apresentar a orientação do mago","source_5",{requires={mage_support=true},set={source_access=true,source_seen=true}}),
  {label="Enfrentar a guarda que bloqueia a manutenção",enemy="station_guard",win="source_5",flee="vault",once="source_guard"},
  C("Usar o acesso já conquistado","source_5",{requires={source_access=true}}),
  C("Retornar à sala principal","source_1")
 })
 S("source_5","A sala de manutenção aberta",{
  "O corredor até o quadro está livre. Os engenheiros desligam a parte danificada sem interromper a alimentação atual de Valdória. A energia fica retida em um reservatório auxiliar. Você precisa reparar o conduto antes de testar a distribuição.",
  "Ninguém deve abrir as duas válvulas de uma só vez enquanto o circuito estiver incompleto."
 },{
  C("Autorizar a manutenção e operar o quadro","source_2",{requires={conduit_solved=false},set={source_access=true,source_seen=true}}),
  C("Conferir o circuito reparado","source_6",{requires={conduit_solved=true},set={source_access=true,source_seen=true}}),
  C("Retornar à sala principal","source_1")
 })
 S("source_6","A prova de que a rede pode funcionar",{
  "O teste do circuito indica passagem contínua da energia. Os engenheiros confirmam que a rede pode atender às duas regiões, embora a distribuição precise respeitar a capacidade da fonte. A autorização neutra permite destravar o controle; não substitui um acordo sobre quem ficará responsável por ele.",
  "O mago envia uma mensagem: quando a fonte estiver estabilizada, o portal de convocação poderá ser aberto em sentido inverso."
 },{
  C("Registrar o plano técnico compartilhado","source_7",{requires={conduit_solved=true},set={source_plan=true,source_seen=true},once="source_plan_public",faction={demons=6}}),
  C("Conferir as próximas decisões","source_7",{requires={conduit_solved=true},set={source_plan=true,source_seen=true}}),
  C("Retornar ao quadro","source_1")
 })
 S("source_7","Uma solução, várias decisões",{
  "Os engenheiros entregam o relatório final: o conduto está reparado e o fluxo pode ser dividido de forma controlada. Agora a disputa não é mais sobre a possibilidade técnica, mas sobre quem administrará a estação.",
  "Você pode reunir as rainhas, retomar um julgamento, concluir o acordo iniciado ou apoiar uma vitória militar. O mecanismo não escolherá por você."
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
  "As delegações recolhem os postos de combate. A estação volta a funcionar de acordo com o desfecho escolhido. A reconstrução começa antes que os bardos terminem de compor suas versões da história.",
  "Os engenheiros, trabalhadores e moradores pedem ajuda para decidir como usar os primeiros recursos. Se quiser, você pode deixar a política e continuar sua vida."
 },{
  C("Participar da assembleia de reconstrução","after_2"),
  C("Encontrar os companheiros na taverna","after_3"),
  C("Decidir onde viver","after_5"),
  C("Voltar à praça","town")
 })
 S("after_2","A primeira verba",{
  "O conselho apresenta três necessidades. O abrigo do norte ainda recebe famílias; as estradas dificultam o comércio; a fonte precisa de manutenção preventiva. O orçamento não permite tratar as três como prioridade máxima.",
  "Sua recomendação será publicada com as justificativas. Outros moradores poderão discordar e acompanhar os gastos."
 },{
  C("Priorizar os abrigos","after_4",{once="rebuild_choice",set={rebuild_shelter=true}}),
  C("Priorizar as estradas","after_4",{once="rebuild_choice",set={rebuild_road=true}}),
  C("Priorizar a manutenção da fonte","after_4",{once="rebuild_choice",set={rebuild_source=true}}),
  C("Consultar as contas da reconstrução","after_4",{requires={rebuild_choice=true}}),
  C("Voltar à cidade","town")
 })
 S("after_3","Uma mesa sem coroas",{
  "Lilith reserva uma mesa no Chifre Dourado. Morgana deixa a armadura no posto; Azura faz questão de usar a entrada em forma humanoide. Seraphina envia uma mensagem à taverna, e Eleonora promete uma visita quando as audiências acabarem.",
  "As pessoas que você conheceu possuem planos que não dependem mais da missão. É uma oportunidade de agradecer, aprofundar uma amizade ou simplesmente ouvir o que elas desejam fazer."
 },{
  C("Brindar com os companheiros","after_5",{once="after_toast",relation={lilith=2,morgana=2,azura=2},minutes=60}),
  C("Conversar com Lilith sobre o futuro","tavern_talk"),
  C("Visitar Azura no observatório","stars_5"),
  C("Voltar à praça","town")
 })
 S("after_4","A prestação de contas",{
  "A assembleia publica a primeira lista de gastos. Os representantes da fronteira conferem os números com os moradores de Valdória. Ainda há discussões, mas os registros já não ficam sob controle de uma única instituição.",
  "Um guarda oferece uma insígnia da reconstrução. Ela representa serviço prestado, não um título que obrigue você a continuar governando."
 },{
  C("Aceitar a insígnia","after_5",{item="badge",once="after_badge"}),
  C("Deixar o reconhecimento aos trabalhadores","after_5",{once="after_badge",faction={guild=5}}),
  C("Voltar à assembleia","after_1")
 })
 S("after_5","A escolha que era sua desde o início",{
  "O mago retorna à câmara da invocação. Com a rede restaurada, os símbolos formam um caminho estável até o lugar de onde você veio. Ele admite que a primeira convocação foi um erro. Desta vez, nenhum ritual será realizado sem sua autorização.",
  {"elizabeth","Você pode ficar. Pode viajar. Pode voltar. Nenhuma dessas opções precisa de uma profecia."},
  "Do outro lado da janela, Valdória continua sua rotina. O portal está disponível, mas atravessá-lo encerrará esta aventura."
 },{
  C("Construir uma vida em Eldória","after_6",{set={life_home=true}}),
  C("Continuar viajando por Eldória","after_7",{set={life_travel=true,life_returned=false}}),
  C("Atravessar o portal e voltar ao meu mundo","after_7",{requires={war_resolved=true,conduit_solved=true},set={life_returned=true},once="return_home"}),
  C("Adiar a decisão","epilogue")
 })
 S("after_6","Uma casa, não um pedestal",{
  "Você pode usar um quarto junto à praça como base enquanto procura uma casa definitiva. A cidade oferece trabalho, comércio e companhia. Lilith continua administrando a taverna, Morgana continua cuidando da guarda e Azura mantém seu observatório.",
  "Escolher permanecer não significa abandonar as aventuras. Significa que elas passam a fazer parte da vida que você constrói."
 },{
  C("Descansar no quarto","after_6",{rest=true,minutes=480}),
  C("Ir à praça","town"),
  C("Visitar Lilith","tavern"),
  C("Visitar Azura","dragon"),
  C("Rever a decisão sobre o portal","after_5")
 })
 S("after_7","A última página, por enquanto",{
  "A história de Eldória continuará, com ou sem o escolhido que os sacerdotes esperavam encontrar. O que importa é o caminho que você percorreu e as pessoas que encontraram uma saída com sua ajuda."
 },{
  C("Continuar a viajar","town",{requires={life_returned=false}}),
  C("Revisitar a fronteira","border",{requires={life_returned=false}}),
  C("Voltar ao portal","after_5",{requires={life_returned=false}}),
  C("Começar uma nova aventura (reinicia o progresso atual)",nil,{requires={life_returned=true},restart=true})
 })
 V("after_7",{life_returned=true},"A luz do portal envolve você. Ao abrir os olhos, reconhece o quarto de onde partiu. A marca em seu pulso se apaga. A voz de Elizabeth, pela primeira vez, fica em silêncio. Você voltou para casa. Fim da aventura.")
 V("after_7",{life_returned=false},"Elizabeth pede que você compre um mapa maior. A próxima viagem não precisa de uma coroação nem de um discurso. Basta escolher a estrada.")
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