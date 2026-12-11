-- Ato I: chegada, cidade, primeiros sinais e saída para a fronteira (35 cenas).
return function(W)
 local H=require("data.story_builder")(W)
 local S,C,A,V=H.S,H.C,H.A,H.V
 S("debt_1","O preço de salvar o mundo",{
  "A pergunta sobre pagamento quebra a cerimônia. Eleonora manda os sacerdotes saírem e pede ao mago que permaneça. Ela tira vinte moedas de uma bolsa, mas não as apresenta como pagamento pela vitória. São um adiantamento para que você possa comer e se instalar.",
  {"eleonora","Não posso oferecer um contrato honesto enquanto nem sei o que o ritual fez com você."},
  {"hero","Já é uma negociação melhor que acordar pelado."},
  "Morgana joga uma túnica, uma calça e um pequeno saco de viagem em sua direção. O mago observa a marca em seu pulso."
 },{C("Vestir as roupas e ouvir a explicação","debt_4",{set={intro_funded=true}})})
 S("debt_2","O erro do mago",{
  "O mago explica que esperava convocar o campeão de uma profecia antiga. O ritual respondeu à expressão 'aquele que não pertence às sete coroas'. Ele interpretou isso como um guerreiro de outro mundo; o texto nunca prometeu força sobrenatural.",
  {"hero","Então vocês sequestraram um desconhecido por causa de uma interpretação de texto?"},
  "Ele não encontra uma resposta satisfatória. Eleonora manda trazer roupas e um saco com provisões. Morgana pede que a conversa continue longe dos sacerdotes, que já começam a discutir uma nova tradução."
 },{C("Seguir Morgana até a câmara adjacente","debt_4",{relation={morgana=1}})})
 S("debt_3","O direito de ir embora",{
  "Você recusa a missão. A cavaleira se posiciona entre você e o círculo, mas não desembainha a arma. Eleonora ordena que os guardas abram a porta.",
  {"eleonora","Não vou mantê-lo prisioneiro por um erro nosso. Contudo, o portal se fechou e a marca não responde ao ritual de retorno."},
  {"morgana","Há um quarto, comida e roupas. Podemos descobrir como enviá-lo de volta. Se preferir ir à cidade, ninguém o impedirá."},
  "Você não sente alívio completo, mas pelo menos descobre que o título de escolhido não é uma sentença."
 },{C("Aceitar ajuda para entender a marca","debt_4",{relation={eleonora=1}})})
 S("debt_4","A espada que acordou",{
  "A marca em seu pulso reage a uma espada guardada numa vitrine. O mago afirma que a arma permaneceu muda desde a primeira guerra. Quando você se aproxima, o metal vibra contra o vidro.",
  {"elizabeth","Finalmente! Mil anos esperando alguém me pegar."},
  {"hero","Eu deveria me preocupar com a escolha de palavras?"},
  "A espada se apresenta como Elizabeth. Reconhece a marca, mas suas lembranças da antiga estação estão incompletas. O mago sugere que levá-la poderá ajudá-lo a encontrar o mecanismo de retorno."
 },{
  C("Aceitar Elizabeth como companheira","debt_5",{item="sword",once="sword",set={sword=true,sword_willing=true}}),
  C("Levá-la emprestada até resolver o problema","debt_5",{item="sword",once="sword",set={sword=true,sword_loan=true}}),
  C("Voltar com Elizabeth à câmara de invocação","debt_6",{requires={sword=true}})
 })
 S("debt_5","Uma cavaleira e um inconveniente",{
  "Morgana demonstra como prender a espada à cintura. Elizabeth reclama da bainha, do ângulo e do cheiro de óleo. A cavaleira aperta os dentes.",
  {"morgana","Meu trabalho é defender a população e impedir que a rainha comece uma guerra baseada em mentiras. Não sou sua babá."},
  {"hero","Ótimo. Eu estava começando a temer que o emprego viesse com uma supervisora."},
  "Ela entrega uma autorização para circular pelo castelo. Se você precisar de equipamento ou treinamento, poderá procurá-la no pátio."
 },{C("Perguntar ao mago como voltar para casa","debt_6",{set={morgana_met=true}})})
 S("debt_6","O portal fechado",{
  "O mago examina a marca com uma lente. O desenho corresponde a uma estação da antiga rede de energia, não a um feitiço comum de viagem. O mesmo sistema alimentou o ritual de convocação. Enquanto o circuito estiver interrompido, não será possível abrir uma passagem estável de volta.",
  {"elizabeth","Se a rede ainda existir, podemos encontrar a estação de onde veio essa autorização."},
  "Você possui agora um objetivo próprio, mesmo que não aceite a missão da rainha: descobrir como restaurar a ligação entre os mundos."
 },{
  C("Pedir autorização para pesquisar a rede antiga","debt_7",{set={briefed=true,permit=true}}),
  C("Rever a situação e voltar ao corredor","castle",{requires={briefed=true}})
 })
 S("debt_7","A porta aberta",{
  "A rainha manda registrar seu nome, {hero}, como visitante estrangeiro. O documento permite circular pela cidade e consultar os registros públicos. A guilda poderá oferecer serviços, se você quiser financiar a viagem com o próprio trabalho.",
  {"eleonora","Não lhe peço uma promessa de heroísmo. Peço que, se descobrir por que as aldeias estão ficando sem energia, traga a informação."},
  "Do pátio, uma estrada desce para Valdória. Você pode falar com a rainha sobre os relatórios, preparar equipamento ou simplesmente começar a conhecer a cidade."
 },{
  C("Falar com a rainha sobre a missão","crown",{set={permit=true,briefed=true}}),
  C("Preparar-me no castelo","castle",{set={permit=true,briefed=true}}),
  C("Descer para a cidade","town",{set={permit=true,briefed=true},minutes=30})
 })
 -- O torneio é uma oportunidade de aprender, ganhar dinheiro e conquistar a guilda.
 S("arena_1","O torneio de outono",{
  "A guilda reúne combatentes para um torneio de exibição. O prêmio vem de inscrições e não do tesouro real. O campeão, Bóris, anuncia que pretende enfrentar o estrangeiro quando você se apresenta.",
  "A demonstração pode ensinar técnicas úteis antes de uma viagem à serra. Um treinador oferece uma explicação das regras; a luta termina quando o árbitro declara derrota."
 },{
  C("Ouvir o treinador","arena_2"),
  C("Conversar com Bóris","arena_3"),
  C("Voltar à guilda","guild")
 })
 S("arena_2","A distância de um golpe",{
  "O treinador mostra como reconhecer o movimento dos ombros antes de um golpe pesado. Ele aponta para os círculos gravados no piso: a magia também exige concentração e ritmo. O participante pode alternar ataque, defesa e conjuração.",
  {"hero","Posso aprender isso sem ser o primeiro idiota a perder os dentes?"},
  "O treinador entrega um protetor de boca e aponta para a arena."
 },{
  C("Praticar a concentração","arena_4",{stat={int=1},once="arena_int",minutes=60}),
  C("Entrar no duelo","arena_4"),
  C("Voltar à guilda","guild")
 })
 S("arena_3","Uma aposta suja",{
  "Bóris o chama ao lado da bilheteria. Ele oferece pagar parte do prêmio se você perder deliberadamente. A renda do torneio sustenta a família dele, mas a fraude também retira dinheiro de todos os outros competidores.",
  {"hero","Você sempre negocia a derrota antes de conhecer o adversário?"},
  "Ele responde que não quer arriscar a reputação. O contrato de apostas possui o nome de um funcionário da guilda."
 },{
  C("Levar o contrato ao árbitro","arena_5",{set={arena_honest=true},once="arena_report",faction={guild=5}}),
  C("Recusar a oferta e lutar","arena_4"),
  C("Abandonar o torneio","guild")
 })
 S("arena_4","O círculo de combate",{
  "Os espectadores se acomodam quando Bóris entra com escudo e lâmina de treino. O árbitro repete as regras: rendição encerra a disputa, e ninguém deve atacar o oponente depois dela.",
  "Bóris bate o escudo com a espada. Você reconhece a postura que o treinador explicou."
 },{
  {label="Aceitar o duelo",enemy="duelist",win="arena_6",flee="guild",once="arena_duel"},
  C("Consultar o árbitro","arena_5"),
  C("Receber a decisão da luta","arena_6",{requires={arena_duel=true}}),
  C("Retornar à guilda","guild")
 })
 S("arena_5","O árbitro confere os papéis",{
  "O árbitro recolhe os formulários de aposta. Se houver denúncia, examina os nomes e preserva o contrato; sem evidência, apenas confirma as regras do duelo. Ele não declara um lutador culpado por causa de um rumor.",
  "O torneio poderá prosseguir sob fiscalização, ou você poderá deixar o assunto com a guilda."
 },{
  C("Entregar o contrato da aposta","arena_7",{requires={arena_honest=true},set={arena_investigated=true},xp=20,xpOnce="arena_xp"}),
  C("Disputar o duelo sob fiscalização","arena_4"),
  C("Voltar à guilda","guild")
 })
 S("arena_6","A bandeira branca",{
  "Bóris larga a arma de treino e o árbitro ergue a mão. O vencedor é anunciado sem humilhar o derrotado. A multidão comemora; Elizabeth reclama que espadas de verdade merecem mais aplausos.",
  {"hero","Você nem entrou na luta se eu usei magia."},
  {"elizabeth","Detalhes administrativos."}
 },{
  C("Receber o prêmio","arena_7",{gold=25,once="arena_prize",set={arena_champ=true}}),
  C("Dividir o prêmio com os participantes","arena_7",{gold=12,once="arena_prize",set={arena_champ=true},faction={guild=8}}),
  C("Voltar sem retirar o prêmio","arena_7")
 })
 S("arena_7","O que a guilda lembra",{
  "O mestre da guilda registra o resultado ou a investigação. Se você conquistou a vitória, o quadro recebe seu nome. Se denunciou a fraude, o torneio passa a ter uma revisão das apostas. Nenhuma das duas coisas exige que você se torne um guerreiro profissional.",
  "Os contratos da fronteira continuam abertos."
 },{C("Consultar novos contratos","guild"),C("Voltar à praça","town")})
 -- A assombração está ligada ao desaparecimento de uma técnica da rede.
 S("ghost_1","O quarto que ninguém aluga",{
  "Lilith entrega a chave do quarto sete. Um hóspede morreu ali pouco antes de o bloqueio da serra começar. Desde então, aparecem desenhos de válvulas no espelho, e ninguém consegue dormir perto da janela.",
  {"lilith","Se for um fantasma, negocie. Se for um rato, cobre da guilda. Se for um cliente, diga que o aluguel está atrasado."}
 },{
  C("Examinar o quarto","ghost_2"),
  C("Perguntar quem era o hóspede","ghost_3"),
  C("Voltar ao salão","tavern")
 })
 S("ghost_2","O desenho no espelho",{
  "A cama está intacta, mas o espelho embaça apesar do quarto frio. Entre linhas tortas surge o desenho de uma válvula com duas saídas. Na mesa há um caderno de manutenção e uma aliança presa a um fio.",
  "Quando você toca no caderno, a imagem de uma mulher aparece perto da janela."
 },{
  C("Examinar a imagem e falar com ela","ghost_4"),
  C("Levar o caderno a Lilith","ghost_3",{set={ghost_recipe=true}}),
  C("Sair do quarto","tavern")
 })
 S("ghost_3","A engenheira sem túmulo",{
  "Lilith reconhece o caderno. A hóspede se chamava Mara, uma engenheira da fronteira que veio pedir peças de reposição. Morreu durante a estadia, depois de adoecer na estrada. O companheiro dela jamais recebeu seus pertences.",
  "Os desenhos não são uma ameaça: parecem uma tentativa de terminar uma tarefa interrompida."
 },{
  C("Voltar para ouvir a engenheira","ghost_4"),
  C("Procurar o destinatário dos pertences","ghost_5"),
  C("Deixar a investigação para depois","tavern")
 })
 S("ghost_4","A memória de Mara",{
  "A imagem aponta para a saída que falta no desenho. Mara explica, entre frases interrompidas, que a rede antiga possuía dois ramais. Durante uma inspeção recente, encontrou um deles bloqueado por uma placa de metal nova.",
  "Ela não viu quem instalou a placa. Tentou enviar um relatório ao supervisor, mas o mensageiro não o entregou. Antes de desaparecer novamente, pede que seu caderno e sua aliança cheguem à família."
 },{
  C("Prometer entregar os pertences","ghost_5",{set={ghost_promise=true,engineer_note=true}}),
  C("Registrar o relato e consultar Lilith","ghost_3",{set={engineer_note=true}}),
  C("Sair do quarto","tavern")
 })
 S("ghost_5","O endereço no caderno",{
  "O caderno contém o endereço de um artesão que trabalha perto do mercado. Ele confirma que conhece Mara: era o companheiro que ficou em Valdória enquanto ela inspecionava as estações. Você pode devolver os pertences sem divulgar o relato particular dela.",
  "Ao reconhecer a letra, o homem pede alguns minutos sozinho."
 },{
  C("Devolver o caderno e a aliança","ghost_6",{set={ghost_returned=true}}),
  C("Voltar ao quarto para buscar o caderno","ghost_2"),
  C("Retornar à taverna","tavern")
 })
 S("ghost_6","A mensagem entregue",{
  "O artesão permite que você copie o desenho técnico, desde que preserve as páginas pessoais. Ao voltar ao quarto, encontra o espelho limpo. A imagem de Mara surge uma última vez, agradece e desaparece quando você confirma a entrega.",
  "Lilith oferece uma pequena joia do achados e perdidos, não os pertences que acabaram de ser devolvidos."
 },{
  C("Aceitar a joia e a cópia técnica","ghost_7",{item="ring",once="ghost_reward",set={ghost_done=true,engineer_note=true,road_tip=true}}),
  C("Aceitar apenas a cópia","ghost_7",{once="ghost_reward",set={ghost_done=true,engineer_note=true,road_tip=true},relation={lilith=3}}),
  C("Encerrar a visita","ghost_7")
 })
 S("ghost_7","Um quarto novamente habitável",{
  "Lilith abre a janela e retira o aviso da porta. A história de Mara oferece uma pista verificável: a rede não foi construída para alimentar apenas um lado da serra. O caderno copiado poderá ser comparado aos registros da estação.",
  "A dona da taverna oferece uma noite de descanso pelo serviço."
 },{
  C("Aceitar o descanso","tavern",{rest=true,minutes=480,once="ghost_rest"}),
  C("Levar a pista ao arquivo","archive",{requires={permit=true}}),
  C("Voltar ao salão","tavern")
 })
 -- A caravana liga a primeira pista à realidade da fronteira.
 S("cargo_1","A carga da mercadora",{
  "A mercadora mostra a carga que precisa levar à fronteira: medicamentos e alimentos, não armas. A ponte mais curta está danificada, e a única passagem disponível tem uma trava de segurança que exige distribuição de peso.",
  "Você pode ajudar a equilibrar a carga, pagar por uma rota de manutenção ou voltar. A travessia é uma oportunidade de conhecer a aldeia sem depender de uma escolta militar."
 },{
  C("Examinar a balança","cargo_2"),
  C("Negociar com o guarda da passagem","cargo_3"),
  C("Retornar à estrada","road_saved")
 })
 S("cargo_2","A balança da ponte",{
  "Dois pratos de bronze controlam as travas do portão. O engenheiro da estrada deixou as instruções: cada plataforma suporta oito unidades. O portão abre quando todos os pesos são distribuídos corretamente.",
  "A mercadora mantém os cavalos afastados enquanto você opera o mecanismo."
 },{C("Pedir a rota alternativa","cargo_3"),C("Voltar à caravana","cargo_1")},"cargo")
 S("cargo_3","O guarda da manutenção",{
  "O guarda admite que a ponte não suporta carga irregular. Existe uma trilha de manutenção, mas ela exige que parte das caixas seja transportada separadamente. O custo cobre trabalhadores e animais extras.",
  "Ele não exige uma taxa arbitrária; explica por que a rota custa mais. A solução da balança continua disponível."
 },{
  C("Pagar o transporte adicional (8 ouro)","cargo_clear",{cost=8,set={cargo_alt=true}}),
  C("Resolver a balança","cargo_2"),
  C("Retornar à estrada","road_saved")
 })
 S("cargo_clear","A travessia da caravana",{
  "As caixas passam pela serra em segurança. Do outro lado, a mercadora encontra uma curandeira que espera há semanas pelos remédios. A região que o templo descreveu como uma fortaleza inimiga parece uma aldeia cansada.",
  "A carta da curandeira identifica o mesmo destino que você vê agora."
 },{
  C("Levar os remédios ao posto","cargo_5",{requires={letter=true},set={medicine=true,crossed=true},minutes=30}),
  C("Falar com a mercadora sobre a carta","road_saved",{requires={letter=false}}),
  C("Seguir à aldeia","border",{requires={letter=true},set={crossed=true}}),
  C("Voltar à estrada","road_saved")
 })
 S("cargo_5","O posto de socorro",{
  "A curandeira confere os frascos antes de guardá-los. Os registros oficiais indicavam que essa entrega havia ocorrido semanas atrás, embora as caixas ainda estivessem retidas no lado humano. Ela mostra os comprovantes duplicados.",
  "A informação não resolve a origem da crise, mas demonstra que existe um problema recente de distribuição, além da antiga disputa pela fonte."
 },{
  C("Registrar os comprovantes e aceitar a poção","cargo_6",{item="potion",once="cargo_medicine",set={medicine=true,distribution_proof=true,border_pass=true},faction={demons=5}}),
  C("Deixar as poções com os pacientes","cargo_6",{once="cargo_medicine",set={medicine=true,distribution_proof=true,border_pass=true},faction={demons=8}}),
  C("Retornar à aldeia","border")
 })
 S("cargo_6","O custo da próxima viagem",{
  "A mercadora calcula quanto será necessário para manter a rota aberta. A curandeira propõe compartilhar os comprovantes de cada entrega com os dois lados da fronteira. O guarda da passagem aceita enviar os custos por escrito.",
  "Uma viagem bem-sucedida pode se transformar em uma rota estável, desde que alguém organize a manutenção."
 },{
  C("Investir cinco moedas na manutenção","cargo_7",{cost=5,once="bridge_fund",set={bridge_fund=true},faction={guild=4}}),
  C("Entregar os registros ao posto","cargo_7",{set={cargo_report=true}}),
  C("Voltar à aldeia","border")
 })
 S("cargo_7","A primeira rota de ajuda",{
  "A mercadora marca a passagem no mapa dos viajantes. O posto agora possui um registro independente do templo. A emissária de Seraphina poderá verificar que você ajudou a levar suprimentos, em vez de chegar com uma ameaça.",
  "O trabalho não termina a guerra, mas muda a posição de quem precisa negociar."
 },{
  C("Ir à aldeia","border",{set={border_pass=true,crossed=true}}),
  C("Levar os registros ao arquivo real","archive",{requires={permit=true}}),
  C("Voltar à cidade","town")
 })
 -- O problema dos canais ensina a causa física da crise.
 S("sewer_1","A água que invade as casas",{
  "Um zelador pede ajuda à guilda. As válvulas que controlam o nível dos canais foram abertas para compensar a pressão na rede. Agora parte da água invade porões e túneis. Os moradores culpam os ratos; o zelador suspeita que a direção do fluxo mudou.",
  "Ele oferece uma pequena recompensa para quem identificar a causa, não apenas eliminar os animais."
 },{
  C("Seguir o canal inferior","sewer_2"),
  C("Examinar o mapa do zelador","sewer_3"),
  C("Voltar à guilda","guild")
 })
 S("sewer_2","A colônia deslocada",{
  "A água ocupa antigos ninhos. Os ratos transportam comida para um depósito acima do nível do canal. Um roedor enorme, alimentado por fragmentos de cristal, guarda a saída.",
  "Ele não sairia dali se o túnel abaixo continuasse inundado. Você precisa decidir se resolve o obstáculo imediato ou a causa."
 },{
  C("Aproximar-se do animal","sewer_4"),
  C("Retornar ao zelador","sewer_3"),
  C("Sair dos canais","guild")
 })
 S("sewer_3","A válvula invertida",{
  "O mapa identifica um ramal que deveria receber energia da serra. O zelador explica que o fluxo passou a voltar por ele após uma ordem recente do templo. A comporta local foi aberta para aliviar a pressão, inundando os túneis.",
  "Você pode desligar a comporta de emergência e registrar o número da estação de origem."
 },{
  C("Isolar o canal inundado","sewer_5",{minutes=30,set={sewer_water=true,canal_clue=true,road_tip=true},once="sewer_water"}),
  C("Afastar o animal antes de operar a válvula","sewer_4"),
  C("Voltar à superfície","guild")
 })
 S("sewer_4","O guardião das migalhas",{
  "O rato enorme mostra os dentes quando você se aproxima da comida. Ele está ferido e acuado. Elizabeth recomenda que você não confunda um animal defendendo a toca com um general inimigo.",
  "Uma porção de pão e a abertura da rota de fuga podem resolver o problema sem ferir a criatura."
 },{
  {label="Enfrentar o rato encantado",enemy="ratking",win="sewer_5",flee="guild",once="ratking"},
  C("Oferecer pão e liberar a saída","sewer_5",{consume="bread",set={rat_truce=true},once="rat_truce"}),
  C("Voltar ao zelador","sewer_3")
 })
 S("sewer_5","A comporta volta a respirar",{
  "Com o túnel desimpedido, o zelador fecha a passagem de emergência. O nível da água começa a baixar. O registro de manutenção confirma que o desvio recente foi ordenado pela administração do templo.",
  "A anotação indica uma estação na estrada da fronteira. É uma pista que pode ser verificada na origem."
 },{
  C("Copiar o registro e ajudar na limpeza","sewer_6",{set={sewer_clean=true,sewer_water=true,canal_clue=true,road_tip=true},minutes=60,energy=-8}),
  C("Registrar a estação e subir","sewer_6",{set={sewer_water=true,canal_clue=true,road_tip=true}})
 })
 S("sewer_6","Um relatório que não cabe num poema",{
  "O mestre da guilda recebe o relatório. A população recuperou os porões, os animais podem voltar aos túneis e o número da estação será incluído na próxima inspeção. Ele oferece a remuneração prevista.",
  {"hero","Posso acrescentar que enfrentei uma terrível ameaça subterrânea?"},
  "O zelador responde que pode, desde que também escreva o nome da comporta consertada."
 },{
  C("Receber a recompensa","sewer_7",{gold=18,once="sewer_reward",set={sewer_done=true}}),
  C("Destinar a recompensa à manutenção","sewer_7",{faction={guild=6},once="sewer_reward",set={sewer_done=true}}),
  C("Encerrar o serviço","sewer_7",{set={sewer_done=true}})
 })
 S("sewer_7","O retorno à praça",{
  "O bairro recupera o abastecimento normal. A solução local não corrige a pressão na rede inteira, mas dá tempo aos moradores. Você sabe agora que a estação da fronteira está ligada aos problemas de Valdória.",
  "Elizabeth exige um banho antes de qualquer outra missão."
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