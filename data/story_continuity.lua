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
  "A comporta está desimpedida. O ajudante do moinho mostra o cristal recuperado e agradece pela intervenção. O fluxo local está estável, embora a rede principal ainda dependa da estação sob a serra.",
  "Não há motivo para enfrentar a criatura novamente."
 })
 R("road",{road_deal=true},{
  "A mercadora guarda o comprovante do pedágio e mantém a caravana perto da passagem. A cobrança permitiu viajar, mas os documentos ainda podem explicar por que a carga demorou tanto."
 })
 R("road",{road_bypass=true},{
  "A mercadora reconhece a trilha de manutenção que você indicou. Os carregadores aguardam longe da barreira do templo, prontos para seguir."
 })
 R("road",{bandit=true},{
  "O antigo capitão não controla mais a barreira. A mercadora e os carregadores organizaram a passagem. A carta da curandeira ainda identifica o destino da próxima viagem."
 })
 R("road",{war_resolved=true},{
  "A estrada foi reaberta pelo acordo que encerrou o conflito. Os viajantes apresentam registros de transporte aos responsáveis pela manutenção, e nenhuma tropa do templo exige pedágio."
 })
 R("crown",{war_resolved=true},{
  "Eleonora recebe relatórios da reconstrução. O mapa militar foi substituído por uma lista de obras e inspeções da fonte.",
  {"eleonora","A crise terminou. Agora precisamos fazer o acordo funcionar quando ninguém mais estiver prestando atenção."}
 })
 R("demoncourt",{heard_seraphina=true},{
  "Seraphina consulta os relatórios das aldeias e espera as informações que você conseguiu verificar. Ela prefere discutir a estação e os termos de distribuição, em vez de repetir o relato da primeira audiência."
 })
 R("demoncourt",{war_resolved=true},{
  "Seraphina acompanha a distribuição de energia para as aldeias e a situação dos antigos postos militares. Ela reconhece que a reconstrução levará mais tempo que a disputa pela estação.",
  {"seraphina","Se veio discutir outra guerra, encontrará apenas uma rainha ocupada com relatórios de abastecimento."}
 })
 R("border",{war_resolved=true},{
  "As casas da aldeia voltaram a receber energia. Os poços ainda precisam de reparos e as famílias continuam decidindo se retornam ao norte. A curandeira mantém os registros de distribuição abertos aos moradores.",
  "Agora é possível viajar, trabalhar e visitar a região sem repetir a evacuação que encerrou o conflito."
 })
 R("town",{war_resolved=true},{
  "A praça de Valdória recupera parte do movimento. As bancas recebem novas mercadorias e os canais brilham com o fornecimento restaurado. Alguns preços ainda refletem os meses de escassez.",
  "A guilda oferece trabalho, Lilith administra o Chifre Dourado e a administração da cidade acompanha as obras."
 })
 R("archive",{war_resolved=true},{
  "O arquivo real conserva as cópias do acordo e os documentos que explicam a crise. O arquivista permite consultas e mantém um inventário público das ordens de transporte.",
  "A antiga disputa agora faz parte de uma história que pode ser examinada, não reencenada."
 })
 R("vault",{seal=true},{
  "A sala de registros conserva o acordo original. Você já possui uma cópia do selo e conhece a função da sua marca. Os engenheiros usam os diagramas antigos para comparar a rede atual com a construção inicial."
 })
 R("source_1",{conduit_solved=true},{
  "O conduto reparado permanece alinhado. Os engenheiros monitoram o reservatório auxiliar e a distribuição, de acordo com as condições autorizadas.",
  "Não há necessidade de desmontar novamente o circuito."
 })
 R("dragon",{dragon_ally=true},{
  "Azura o recebe perto da mesa onde costuma guardar mapas. Já não precisa testar suas prioridades: a ajuda à aldeia demonstrou por que você veio à montanha.",
  {"azura","Hoje prefiro uma conversa sem generais. Mas, se trouxe um mapa interessante, deixe-o sobre a mesa."}
 })
 R("dragon",{war_resolved=true},{
  "Azura observa as luzes da serra do alto da caverna. A fonte voltou a alimentar as casas. Ela deixou os mapas antigos à disposição dos engenheiros e voltou a cuidar do observatório.",
  {"azura","Um encontro agora seria apenas um encontro. Sem discursos sobre profecias, por favor."}
 })
 R("tavern",{ghost_done=true},{
  "Lilith limpa o balcão enquanto os clientes conversam. O quarto sete está aberto e o desenho da antiga engenheira foi preservado. A taverna possui trabalho, refeições e quartos para viajantes."
 })
 R("tavern",{war_resolved=true},{
  "O Chifre Dourado recebe viajantes dos dois lados da serra. Lilith confere as entregas de ingredientes e reclama que a paz não tornou as canecas capazes de se lavar sozinhas.",
  "Há trabalho, refeições e uma mesa onde as conversas já não precisam começar com a guerra."
 })
 R("after_7",{life_returned=true},{
  "Você atravessa o portal. O brilho da estação se transforma na luz familiar do seu quarto. A marca desaparece do seu pulso e a voz de Elizabeth se cala. Pela primeira vez desde o ritual, você reconhece o silêncio de casa."
 })
 -- Condições não devem apresentar opções de final antes de o jogador descobrir o assunto.
 -- Custos, atributos e horários ainda são mostrados como requisitos normais da simulação.
 for _,scene in pairs(W.scenes) do
  for _,c in ipairs(scene.choices) do if c.requires and c.reveal==nil then c.hideLocked=true end end
 end
end