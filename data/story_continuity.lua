-- Continuidade: as escolhas concluídas e os lugares revisitados reconhecem o estado do mundo.
return function(W)
 local H=require("data.story_builder")(W)
 local C,A,R,V=H.C,H.A,H.R,H.V
 local function requireFlag(c,k,v)
  c.requires=c.requires or {}; c.requires[k]=v
 end
 local function restrict(id,destination,flag,value)
  for _,c in ipairs(W.scenes[id].choices) do if c.to==destination then requireFlag(c,flag,value) end end
 end
 local function gateScene(id,key,value)
  for _,c in ipairs(W.scenes[id].choices) do if c.enemy then requireFlag(c,key,value) end end
 end
 -- Quando a negociação é interrompida para o reparo, seu estado não se perde.
 -- As transições políticas precisam sempre da investigação central e do portal conhecido.
 for id,scene in pairs(W.scenes) do
  for _,c in ipairs(scene.choices) do
   if c.to=="peace" and id~="source_7" then
    c.set=c.set or {}; c.set.peace_ready=true
   end
   if c.to=="war" then
    c.set=c.set or {}; c.set.war_started=true
   end
   if c.to=="council" or c.to=="war" or c.to=="royal_trial" or c.to=="peace" or c.to=="royal_reform" or c.to=="demon_end" then
    requireFlag(c,"letter",true)
    requireFlag(c,"seal",true)
    requireFlag(c,"heard_seraphina",true)
    requireFlag(c,"source_seen",true)
    requireFlag(c,"war_resolved",false)
   end
  end
 end
 -- Rotas de viagem não recriam obstáculos que já foram removidos.
 A("town",C("Viajar à fronteira pela rota conhecida","border",{requires={crossed=true},minutes=90}))
 A("road",C("Retomar a viagem com a mercadora","road_saved",{requires={road_deal=true,war_resolved=false}}))
 A("road",C("Reencontrar a mercadora na trilha","road_saved",{requires={road_bypass=true,war_resolved=false}}))
 A("road",C("Cruzar a estrada reaberta","border",{requires={crossed=true,war_resolved=true},minutes=90}))
 A("road",C("Cruzar pela rota já conhecida","border",{requires={crossed=true,war_resolved=false},minutes=90}))
 A("source_4",C("Entrar na sala desimpedida","source_5",{requires={source_guard=true}}))
 A("guild",C("Voltar à rotina da reconstrução","epilogue",{requires={war_resolved=true}}))
 A("town",C("Acompanhar a reconstrução","epilogue",{requires={war_resolved=true}}))
 A("border",C("Acompanhar a reconstrução","epilogue",{requires={war_resolved=true}}))
 -- Encerra portas de entrada de arcos cujos fatos já ocorreram.
 local completed={
  {"castle","debt_4","sword"},
  {"town","forest","slime_cleared"},
  {"guild","sewer_1","sewer_done"},
  {"tavern","ghost_1","ghost_done"},
  {"border","winter_1","winter_reported"},
  {"border","mine_1","mine_order"},
  {"border","smug_1","smug_done"},
  {"road_saved","smug_1","smug_done"},
  {"strategy","relief_1","relief_station"}
 }
 for _,a in ipairs(completed) do restrict(a[1],a[2],a[3],false) end
 -- Após a resolução, a simulação segue em tempos de reconstrução, sem reencenar o conflito.
 for _,a in ipairs({
  {"town","rumors"},{"town","road"},{"guild","road"},{"road","road_saved"},
  {"border","winter_1"},{"border","mine_1"},{"border","strategy"},{"border","smug_1"},
  {"border","demoncourt"},{"crown","town"},{"demoncourt","seraphina_talk"},
  {"demoncourt","demoncourt"},{"dragon","dragon_test"},{"archive","chronicle_1"},{"archive","temple_1"},
  {"vault","source_1"},{"tavern_talk","winter_1"}
 }) do restrict(a[1],a[2],"war_resolved",false) end
 -- A corte continua visitável depois da guerra, mas não para renovar o conflito.
 A("border",C("Visitar Seraphina","demoncourt",{requires={war_resolved=true}}))
 for _,id in ipairs({"forest","road","war","source_4","strategy_report","temple_5","mine_3","smug_4","winter_4"}) do gateScene(id,"war_resolved",false) end
 R("forest",{slime_cleared=true},{
  "A roda do moinho gira sem interrupção. O ajudante acena de cima da ponte e ergue o cristal recuperado.",
  "No lugar onde o slime estava, agora corre um fio de água limpa."
 })
 R("road",{road_deal=true},{
  "A mercadora acena de cima da carroça. O comprovante do pedágio continua amassado entre seus dedos."
 })
 R("road",{road_bypass=true},{
  "A mercadora reconhece a trilha de manutenção que você indicou. Os carregadores aguardam longe da barreira do templo, prontos para seguir."
 })
 R("road",{bandit=true},{
  "Os carregadores retiraram a barreira da estrada. A mercadora espera perto dos cavalos, com a bolsa de cartas no colo."
 })
 R("road",{war_resolved=true},{
  "A estrada foi reaberta pelo acordo que encerrou o conflito. Os viajantes apresentam registros de transporte aos responsáveis pela manutenção, e nenhuma tropa do templo exige pedágio."
 })
 R("crown",{war_resolved=true},{
  "Eleonora inclina a lamparina sobre um mapa cheio de marcas de reparos. O antigo quadro de tropas está encostado de frente para a parede.",
  {"eleonora","A crise terminou. Agora precisamos fazer o acordo funcionar quando ninguém mais estiver prestando atenção."}
 })
 R("demoncourt",{heard_seraphina=true},{
  "Seraphina ergue os olhos do mapa quando você entra. Afasta uma pilha de cartas e indica a cadeira diante dela."
 })
 R("demoncourt",{war_resolved=true},{
  "Seraphina acompanha a distribuição de energia para as aldeias e a situação dos antigos postos militares. Ela reconhece que a reconstrução levará mais tempo que a disputa pela estação.",
  {"seraphina","Se veio discutir outra guerra, encontrará apenas uma rainha ocupada com relatórios de abastecimento."}
 })
 R("border",{war_resolved=true},{
  "Na rua principal, trabalhadores substituem as pedras partidas do reservatório. A curandeira confere os registros de distribuição enquanto duas famílias amarram seus pertences para voltar ao norte.",
  "Uma criança encosta uma pedra azul na parede. A luz acende, e ela corre para chamar a mãe."
 })
 R("town",{war_resolved=true},{
  "A praça de Valdória recupera parte do movimento. As bancas recebem novas mercadorias e os canais brilham com o fornecimento restaurado. Alguns preços ainda refletem os meses de escassez.",
  "Um grupo de aprendizes descarrega sacos diante da guilda. Da taverna, alguém grita pedindo que tragam mais pão."
 })
 R("archive",{war_resolved=true},{
  "O arquivo real conserva as cópias do acordo e os documentos que explicam a crise. O arquivista permite consultas e mantém um inventário público das ordens de transporte.",
  "O arquivista retira um livro recém-encadernado da prensa. Na primeira página, os selos das duas coroas secam lado a lado."
 })
 R("vault",{seal=true},{
  "A placa do acordo original permanece no centro da sala. Dois engenheiros comparam seus diagramas à pequena rede de cristal que repousa sobre a mesa."
 })
 R("source_1",{conduit_solved=true},{
  "Os encaixes do conduto brilham em sequência. A engenheira observa o medidor e faz um sinal de aprovação ao colega.",
  "A água corre sem o antigo ruído de metal vibrando."
 })
 R("dragon",{dragon_ally=true},{
  "Azura afasta alguns livros e empurra uma cadeira na sua direção. Há uma carta de agradecimento da aldeia entre os mapas.",
  {"azura","Hoje prefiro uma conversa sem generais. Mas, se trouxe um mapa interessante, deixe-o sobre a mesa."}
 })
 R("dragon",{war_resolved=true},{
  "Azura observa as luzes da serra do alto da caverna. A fonte voltou a alimentar as casas. Ela deixou os mapas antigos à disposição dos engenheiros e voltou a cuidar do observatório.",
  {"azura","Um encontro agora seria apenas um encontro. Sem discursos sobre profecias, por favor."}
 })
 R("tavern",{ghost_done=true},{
  "Lilith limpa o balcão enquanto os clientes conversam. Da escada, um hóspede do quarto sete pede outra manta. Ela olha para você e sorri."
 })
 R("tavern",{war_resolved=true},{
  "O Chifre Dourado recebe viajantes dos dois lados da serra. Lilith confere as entregas de ingredientes e reclama que a paz não tornou as canecas capazes de se lavar sozinhas.",
  "Ela coloca uma caneca diante de um viajante de chifres e outra diante de um comerciante de Valdória. Os dois discutem o preço da cerveja."
 })
 R("after_7",{life_returned=true},{
  "Você atravessa o portal. O brilho da estação se transforma na luz familiar do seu quarto. A marca desaparece do seu pulso e a voz de Elizabeth se cala. Pela primeira vez desde o ritual, você reconhece o silêncio de casa."
 })
 -- Revisão literária: o texto não deve atribuir ao personagem uma ação que ele não escolheu.
 local function choicesTo(id,to,fn)
  for _,choice in ipairs(W.scenes[id].choices) do
   if choice.to==to then fn(choice) end
  end
 end
 local function remember(choice,flag)
  choice.set=choice.set or {}; choice.set[flag]=true
 end
 -- O encontro inicial de Lilith acontece uma vez; o trabalho, as refeições e as
 -- visitas seguintes não repetem a apresentação da espada.
 for _,choice in ipairs(W.scenes.tavern.choices) do remember(choice,"tavern_known") end
 R("tavern",{tavern_known=true,ghost_done=false,war_resolved=false},{
  "Lilith recolhe uma caneca vazia quando você entra. Reconhece sua presença e aponta uma cadeira perto do balcão.",
  {"lilith","Voltou. Vou começar a cobrar aluguel daquele lugar."},
  "Um cliente pede outra rodada. Ela pega a caneca dele e volta a atender o salão."
 })
 -- A curandeira e a mercadora não precisam voltar a pedir a mesma carta.
 R("border",{letter_delivered=true,war_resolved=false},{
  "A curandeira está junto à porta do posto. Acena para você e chama um ajudante que transporta baldes entre as casas.",
  {"healer","Mostrei sua carta à emissária. Se precisar falar com Seraphina, procure-a no palácio."},
  "Ela retorna à mesa, onde duas pessoas aguardam atendimento."
 })
 R("road_saved",{letter=true},{
  "A mercadora confere as cordas que prendem a carga. A carroça espera fora da estrada principal.",
  {"merchant","Ainda temos de atravessar a serra. Quero entregar essas caixas antes que os frascos estraguem."}
 })
 -- Perguntar pelo hóspede sem ter visitado o quarto não traz o caderno às mãos.
 R("ghost_3",{ghost_recipe=false},{
  "Lilith sobe com você até o quarto sete. Ela apanha o caderno que ficou sobre a mesa e abre a capa.",
  {"lilith","Era da Mara. Engenheira, do norte. Veio buscar peças para a estação e adoeceu no caminho."},
  "Ela folheia as páginas até encontrar uma anotação na contracapa.",
  {"lilith","O companheiro dela trabalha perto do mercado. Nunca consegui encontrá-lo."},
  "Ela lê o endereço e devolve o caderno à mesa. A aliança continua ao lado dele."
 })
 R("ghost_3",{ghost_recipe=true},{
  "Lilith reconhece o caderno que você trouxe. Abre a capa e passa o dedo sobre o nome escrito na primeira página.",
  {"lilith","Mara. Engenheira, do norte. Veio buscar peças para a estação e adoeceu no caminho."},
  "Ela encontra um endereço anotado na contracapa.",
  {"lilith","O companheiro dela trabalhava perto do mercado. Procurei por ele, mas não consegui encontrá-lo."},
  "Vocês retornam ao quarto para conferir a aliança. Lilith deixa o caderno sobre a mesa."
 })
 choicesTo("ghost_6","ghost_7",function(choice) remember(choice,"ghost_done") end)
 V("ghost_7",{engineer_note=true},"Entre as anotações que você guardou, o desenho dos dois ramais mostra a placa que bloqueava uma das saídas.")
 -- O retorno de uma tarefa não significa que o jogador aceitou sua recompensa.
 for _,choice in ipairs(W.scenes.winter_7.choices) do remember(choice,"winter_reported") end
 R("mine_7",{mine_coop=true},{
  "Os trabalhadores prendem um quadro de cotas junto à entrada da mina. A mineira entrega ao supervisor o acordo que acabaram de aprovar.",
  {"miner","Nenhum turno começa sem a nossa autorização."},
  "Você dobra a cópia da ordem de extração. O selo do templo está gravado no rodapé."
 })
 R("source_4",{source_guard=true},{
  "Os guardas desocuparam a escadaria. O comandante derrotado está sentado junto à parede, sob a vigilância dos próprios homens.",
  "A engenheira passa com a caixa de ferramentas e faz um sinal para que você a acompanhe."
 })
 R("source_4",{source_access=true},{
  "O guarda reconhece a autorização que você apresentou. Afasta a lança e permite que os engenheiros entrem na sala de manutenção.",
  "O ruído da água ainda ecoa sob a escadaria."
 })
 -- Não apresentar o mesmo adversário como invicto depois de um treino vencido.
 R("arena_4",{arena_duel=true},{
  "Bóris está fora da arena, conversando com o árbitro. Quando percebe sua presença, ergue a mão em cumprimento.",
  {"boris","Já me deu trabalho suficiente. Se quer a decisão do árbitro, vá falar com ele."}
 })
 R("mirror_2",{mirror_duel=true},{
  "O espelho está apagado. O mago recolhe os cristais que sobraram do exercício e encontra sua folha de avaliação.",
  {"mage","Já tenho o resultado do seu duelo. Venha ver."}
 })
 -- A partida pelo portal precisa mostrar a despedida, sem duplicar a cena
 -- nem sugerir que Elizabeth atravessou junto do protagonista.
 W.scenes.after_7.variants={}
 R("after_7",{life_returned=true},{
  "Antes de atravessar o círculo, você retira Elizabeth da cintura e a deixa sobre a mesa do mago.",
  {"elizabeth","Até mais, {hero}."},
  "Você entra no portal. O calor da luz dura apenas um instante. Quando abre os olhos, está diante da cama do seu quarto.",
  "A marca azul desaparece do pulso. Você espera ouvir mais um comentário de Elizabeth, mas o quarto permanece em silêncio."
 })
 -- A paz não depende de ter conhecido Azura ou Lilith pessoalmente.
 choicesTo("after_3","stars_5",function(choice) requireFlag(choice,"dragon_ally",true) end)

 -- Condições não devem apresentar opções de final antes de o jogador descobrir o assunto.
 -- Custos, atributos e horários ainda são mostrados como requisitos normais da simulação.
 for _,scene in pairs(W.scenes) do
  for _,c in ipairs(scene.choices) do if c.requires and c.reveal==nil then c.hideLocked=true end end
 end
end