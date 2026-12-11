-- Conspirações e desfechos: 35 cenas autorais.
return function(W)
 local function S(id,title,text,choices) assert(not W.scenes[id],id); W.scenes[id]={title=title,text=text,choices=choices} end
 local function C(label,to,extra) local c=extra or {}; c.label=label; c.to=to; return c end
 local function A(id,label,to) table.insert(W.scenes[id].choices,C(label,to)) end
 W.items.tome={name="Grimório de prata",slot="weapon",attack=4,magic=9}
 W.items.badge={name="Insígnia da reconstrução",slot="offhand",defense=5}
 W.enemies.archmage={name="Arquimago do templo",hp=96,attack=16,defense=3,xp=125,gold=44,pattern={"magic","guard","heavy","magic"}}
 W.enemies.mirror={name="Reflexo encantado",hp=60,attack=13,defense=2,xp=65,gold=15,pattern={"guard","magic","heavy"}}
 -- 11. O crime de mil anos
 A("archive","Reconstruir a cronologia histórica","chronicle_1")
 S("chronicle_1","Quatro fragmentos de história","O arquivista encontra quatro registros separados. A tinta de um deles corresponde à época da fundação dos reinos; outro foi escrito décadas depois. O problema é que alguém trocou as etiquetas de todas as caixas.",{C("Examinar os documentos","chronicle_2"),C("Consultar os escribas","chronicle_3"),C("Voltar","archive")})
 S("chronicle_2","O quadro dos acontecimentos","O quadro permite rearranjar quatro acontecimentos. As datas completas desapareceram, mas as relações entre eles sobreviveram em cartas. Organize os fragmentos antes de apresentar qualquer acusação.",{C("Consultar as cartas","chronicle_3"),C("Guardar os fragmentos","chronicle_1")})
 W.scenes.chronicle_2.puzzle="chronicle"
 S("chronicle_3","Uma data antes da outra","Uma carta diplomática menciona o tratado como algo já firmado quando o carregamento foi retirado. Uma segunda carta relata a escassez logo depois da retirada. A ordem de mobilização é posterior à escassez.",{C("Reorganizar o quadro","chronicle_2",{set={chronicle_hint=true}}),C("Retornar ao arquivo","archive")})
 S("chronicle_proof","A cronologia reconstruída","Os acontecimentos finalmente fazem sentido juntos. O tratado prometia cooperação, a retirada precedeu a crise e a mobilização foi a resposta à escassez. O arquivista ressalta que uma sequência não prova, por si só, a intenção de cada participante.",{C("Certificar a cronologia","chronicle_5",{set={chronicle_evidence=true},once="chronicle_evidence"}),C("Investigar os responsáveis","chronicle_5")})
 S("chronicle_5","A assinatura de uma morta","Uma das assinaturas pertence a uma rainha morta antes da mobilização. O documento posterior pode ter sido falsificado. A restauração da tinta revela o brasão de um grupo que ainda controla parte do templo.",{C("Levar a prova ao julgamento","chronicle_6"),C("Investigar o templo","temple_1")})
 S("chronicle_6","O arquivo ganha testemunhas","Dois escribas aceitam verificar os documentos. Um deles teme perder o cargo. O arquivista cria cópias autenticadas, de modo que a investigação não dependa de um único exemplar.",{C("Distribuir as cópias","chronicle_7",{set={public_archive=true},faction={guild=7},once="archive_copies"}),C("Guardar cópias protegidas","chronicle_7",{set={public_archive=true},once="archive_copies"})})
 S("chronicle_7","Uma história que pode ser lida","O arquivo abre uma exposição sobre o conflito. Parte dos visitantes discorda das conclusões, mas agora pode consultar as fontes. Elizabeth exige uma seção sobre a história das espadas falantes.",{C("Voltar à biblioteca","archive"),C("Visitar a rainha","crown")})
 -- 12. O templo de quatro selos
 A("archive","Entrar no templo abandonado","temple_1")
 S("temple_1","A capela dos nomes apagados","A capela foi interditada pela Igreja, mas ninguém retirou os bancos. Uma fileira de estátuas perdeu as placas de identificação. Uma porta de bronze protege o antigo escritório do tesoureiro.",{C("Examinar os quatro selos","temple_2"),C("Ler o mural","temple_3"),C("Sair","archive")})
 S("temple_2","A fechadura dos selos","Quatro selos correm por um trilho. Cada um representa uma figura diferente, e as peças podem trocar de posição. A fechadura reage à disposição física, não a uma palavra secreta.",{C("Estudar o mural","temple_3"),C("Voltar","temple_1")})
 W.scenes.temple_2.puzzle="seals"
 S("temple_3","A liturgia do tesoureiro","O mural descreve uma chave que abre o dia, o sol que anuncia a lua e a coroa que encerra o rito. Uma nota do tesoureiro reclama que o sacerdote esquece a ordem sempre que está atrasado.",{C("Rearranjar os selos","temple_2",{set={seal_hint=true}}),C("Voltar ao arquivo","archive")})
 S("seals_open","O escritório atrás do altar","A porta se abre sobre uma sala cheia de livros-caixa. Uma gaveta contém comprovantes de pagamentos a mercenários. Outra guarda um grimório coberto de prata, reservado aos responsáveis pela defesa do templo.",{C("Copiar os pagamentos","temple_5",{set={temple_payments=true},once="temple_proof"}),C("Examinar o grimório","temple_5",{item="tome",once="temple_tome"})})
 S("temple_5","O arquimago não gostou","O responsável pela segurança aparece no corredor. Ele afirma que os documentos pertencem à Igreja e que sua divulgação iniciará uma guerra. Você lembra que a guerra já começou.",{{label="Duelar com o arquimago",enemy="archmage",win="temple_6",flee="archive",once="temple_mage"},C("Mostrar as cópias verificadas","temple_6",{requires={public_archive=true}}),C("Recuar com o que encontrou","archive")})
 S("temple_6","O pacto da capela","O arquimago admite que o fundo pagava expedições, mas nega conhecer a origem dos cristais. Ele oferece testemunhar se houver proteção. As provas tornam mais difícil atribuir todo o conflito à população demoníaca.",{C("Aceitar o depoimento","temple_7",{set={temple_witness=true},once="temple_witness",faction={crown=5}}),C("Preservar apenas os documentos","temple_7")})
 S("temple_7","A porta que ficou aberta","O arquivista cataloga o material e entrega cópias aos representantes das aldeias. A capela já não é um depósito de segredos. O antigo tesoureiro, porém, continua desaparecido.",{C("Voltar ao arquivo","archive"),C("Levar as provas ao conselho","council",{requires={seal=true,letter=true}})})
 -- 13. O salão dos reflexos
 A("castle","Visitar o salão de treinamento mágico","mirror_1")
 S("mirror_1","Uma espada e um espelho","O mago explica que o salão produz reflexos capazes de imitar feitiços. Ele afirma que é absolutamente seguro, depois pede que você assine um termo de responsabilidade. Elizabeth comenta que isso é um padrão.",{C("Entrar no salão","mirror_2"),C("Estudar magia primeiro","mirror_3"),C("Voltar","castle")})
 S("mirror_2","O rival com a sua cara","O reflexo tem seu rosto, seu nome e uma expressão irritantemente confiante. Ele conhece suas técnicas, mas não sabe quais você pretende usar. Os cristais da sala brilham antes de cada conjuração.",{{label="Aceitar o desafio mágico",enemy="mirror",win="mirror_4",flee="castle",once="mirror_duel"},C("Observar os cristais","mirror_3"),C("Sair","castle")})
 S("mirror_3","O intervalo entre as runas","O mago demonstra uma magia de barreira: os círculos de energia convergem, e o contato no instante certo fortalece a proteção. Inteligência amplia a tolerância do ritual. Nenhuma teoria substitui inteiramente a prática.",{C("Estudar os fundamentos","mirror_2",{stat={int=1},once="mirror_study",minutes=90}),C("Praticar com o reflexo","mirror_2")})
 S("mirror_4","O reflexo se desfaz","A cópia perde a forma e vira uma poça de luz. O mago registra a vitória como 'resultado aceitável'. Elizabeth protesta que qualquer resultado em que ela não seja quebrada deveria ser classificado como extraordinário.",{C("Pedir a avaliação","mirror_5"),C("Voltar ao castelo","castle")})
 S("mirror_5","A lição que sobrou","O mago explica que uma conjuração mal executada ainda consome mana, enquanto uma barreira precisa pode evitar o pior de um golpe. Ele entrega um manual com exercícios de atenção, não uma receita infalível.",{C("Aceitar o manual","mirror_6",{xp=30,xpOnce="mirror_xp"}),C("Perguntar sobre os magos da guerra","mirror_6")})
 S("mirror_6","Um mago fora da torre","O professor confessa que ensinou alguns dos combatentes que agora servem à Igreja. Esperava que a magia fosse usada para proteger, mas não escolheu o destino dos alunos. Ele oferece ajuda para reconhecer o padrão dos antigos colegas.",{C("Pedir orientação para o duelo final","mirror_7",{set={mage_support=true},once="mage_support"}),C("Agradecer e sair","mirror_7")})
 S("mirror_7","O diploma torto","O diploma chegou com seu nome correto, {hero}, mas com a profissão errada: encanador arcano. O mago promete corrigir quando encontrar o carimbo. Elizabeth prefere manter a versão atual.",{C("Voltar ao castelo","castle"),C("Investigar o templo","temple_1")})
 -- 14. A batalha pela fonte
 A("war","Investigar a fonte antes do ataque","source_1")
 A("vault","Examinar a rota até a fonte","source_1")
 S("source_1","A fonte que sustenta dois povos","Um conjunto de aquedutos mágicos leva energia para as cidades. A rota principal está cheia de rachaduras. Destruir o mecanismo deixaria aldeias humanas e demoníacas sem proteção contra o frio.",{C("Examinar os condutos","source_2"),C("Consultar os engenheiros","source_3"),C("Voltar às ruínas","vault")})
 S("source_2","O conduto partido","Nove fragmentos de tubo precisam formar uma passagem contínua. Você pode girá-los individualmente. A entrada e a saída estão assinaladas; nenhum encaixe pode vazar.",{C("Pedir os diagramas","source_3"),C("Abandonar a manutenção","source_1")})
 W.scenes.source_2.puzzle="conduit"
 S("source_3","Dois engenheiros, três opiniões","Uma engenheira humana e um engenheiro demoníaco discutem a pressão ideal do aqueduto. Ambos concordam que o mecanismo deve formar um circuito sem extremidades soltas. Uma terceira opinião é a de Elizabeth, que sugere contratar um encanador.",{C("Reparar o conduto","source_2",{set={source_diagram=true}}),C("Proteger os engenheiros","source_4")})
 S("source_4","Os guardas da última porta","Uma patrulha do templo chega antes de os engenheiros terminarem. O comandante exige que a fonte permaneça sob controle da Igreja. Os trabalhadores se refugiam atrás das máquinas.",{{label="Enfrentar o comandante",enemy="inquisitor",win="source_5",flee="vault",once="source_guard"},C("Usar as provas para negociar","source_5",{requires={temple_payments=true}}),C("Retirar os engenheiros","source_3")})
 S("source_5","Uma válvula para cada reino","Os engenheiros demonstram que a fonte pode distribuir energia para ambos os lados, desde que as válvulas sejam mantidas em equilíbrio. Um acordo escrito não substitui a manutenção do mecanismo.",{C("Reparar antes de assinar","source_2",{requires={conduit_solved=false}}),C("Registrar o plano de manutenção","source_6",{requires={conduit_solved=true},set={source_plan=true}}),C("Levar o projeto ao conselho","source_6")})
 S("source_6","O plano de reconstrução","Você reúne as informações necessárias para propor uma administração compartilhada. A ideia não agrada os proprietários dos cristais, mas os engenheiros aceitam fiscalizar o consumo de forma pública.",{C("Obter o aval das aldeias","source_7",{set={source_plan=true},once="source_plan_public",faction={demons=6}}),C("Consultar a rainha","crown"),C("Voltar à fonte","source_1")})
 S("source_7","A energia volta a circular","Quando o mecanismo funciona, pequenas luzes reaparecem nas casas. Se ainda houver guerra, o fornecimento continua ameaçado. Os engenheiros lembram que proteger a fonte exige um acordo duradouro.",{C("Levar a proposta ao conselho","council",{requires={seal=true,letter=true}}),C("Retornar à fronteira","border")})
 -- 15. A vida que resta
 A("epilogue","Participar da reconstrução","after_1")
 S("after_1","Um reino sem profecias","A primeira semana de paz tem menos desfiles do que reuniões. As aldeias precisam de telhados, estradas e pessoas dispostas a trabalhar. Ninguém sabe exatamente o que fazer com um herói desempregado.",{C("Ajudar na reconstrução","after_2"),C("Visitar seus amigos","after_3"),C("Voltar à vida cotidiana","town")})
 S("after_2","A assembleia dos trabalhadores","Representantes das aldeias discutem como usar os recursos. As estradas favorecem o comércio, os abrigos protegem os refugiados e a manutenção da fonte evita outra crise. Você pode apoiar uma prioridade sem prometer resolver tudo.",{C("Apoiar os abrigos","after_4",{set={rebuild_shelter=true},once="rebuild_choice"}),C("Apoiar as estradas","after_4",{set={rebuild_road=true},once="rebuild_choice"}),C("Apoiar a fonte","after_4",{set={rebuild_source=true},once="rebuild_choice"}),C("Voltar","after_1")})
 S("after_3","Uma mesa sem títulos","Lilith reúne Morgana e Azura em uma mesa grande demais para a taverna. A rainha demoníaca envia uma carta de desculpas por não comparecer. Pela primeira vez, os nomes não estão em listas de inimigos.",{C("Brindar aos amigos","after_5",{relation={lilith=2,morgana=2,azura=2},once="after_toast",minutes=60}),C("Ajudar no salão","tavern"),C("Sair","after_1")})
 S("after_4","A primeira prestação de contas","O conselho publica os gastos e aceita perguntas da população. Você reconhece alguns dos refugiados que ajudou na estrada. Um guarda entrega uma insígnia, não por uma batalha, mas pelo serviço prestado.",{C("Aceitar a insígnia","after_5",{item="badge",once="after_badge"}),C("Deixar o reconhecimento aos trabalhadores","after_5",{faction={guild=5},once="after_badge"})})
 S("after_5","A pergunta que ninguém fez","Eleonora pergunta o que você realmente quer agora que não precisa seguir a profecia. O título de herói abre portas, mas não escolhe uma casa, um trabalho ou uma companhia. A resposta pode mudar com o tempo.",{C("Construir uma vida em Valdória","after_6",{set={life_home=true}}),C("Continuar viajando","after_7",{set={life_travel=true}}),C("Pedir mais tempo","after_7")})
 S("after_6","Um lugar para voltar","O conselho oferece um pequeno quarto próximo à praça enquanto a reconstrução prossegue. Você pode voltar a trabalhar, fazer visitas ou sair em outra aventura. Elizabeth pede uma prateleira à altura da dignidade dela.",{C("Descansar no quarto","after_6",{rest=true,minutes=480,food=10}),C("Ir à praça","town"),C("Visitar Lilith","tavern")})
 S("after_7","O próximo capítulo","O mapa de Eldória está cheio de espaços que você ainda não visitou. As histórias de quem conheceu continuam mesmo quando você parte. Seu nome, {hero}, aparece no fim de uma crônica e no início de muitas outras.",{C("Recomeçar a explorar","town"),C("Visitar a fronteira","border"),C("Retornar ao castelo","castle")})
 -- Consequências cruzadas: os arcos secundários alteram a campanha central.
 local function V(id,requires,text)
  local scene=W.scenes[id]; scene.variants=scene.variants or {}
  table.insert(scene.variants,{requires=requires,text=text})
 end
 V("town",{sewer_done=true},"A praça está mais limpa desde a intervenção nos canais. O prefeito finalmente ordenou a manutenção das comportas.")
 V("town",{arena_champ=true},"Um vendedor anuncia pequenas figuras do campeão do torneio. O rosto esculpido continua terrivelmente errado.")
 V("tavern",{ghost_done=true},"A antiga receita do quarto sete virou a especialidade da casa. Lilith não cobra taxa de assombração.")
 V("tavern",{tavern_owner=true},"Lilith deixa o livro-caixa aberto para você. A sociedade significa trabalho, não apenas uma cadeira reservada.")
 V("castle",{debt_proof=true},"O escrivão reconhece {hero} e esconde discretamente o formulário de cobrança.")
 V("border",{winter_aid=true},"A estação do norte envia notícias de novas caravanas acolhidas. Algumas famílias já se mudaram para perto do abrigo.")
 V("border",{mine_safe=true},"Os mineiros relatam menos acidentes desde que a máquina foi desligada.")
 V("border",{smug_done=true},"Os voluntários anunciam a chegada dos remédios recuperados.")
 V("border",{relief_station=true},"O posto de distribuição mantém uma lista pública de suprimentos.")
 V("road",{bridge_fund=true},"As tábuas novas da ponte diminuem o tempo da travessia.")
 V("dragon",{star_map=true},"Azura pendurou uma cópia do mapa estelar perto de seu tesouro.")
 V("council",{chronicle_evidence=true},"Os escribas colocam a cronologia certificada sobre a mesa. O inquisidor evita olhar para os documentos.")
 V("council",{temple_payments=true},"Os comprovantes do templo dificultam a tentativa de negar os pagamentos a mercenários.")
 V("council",{source_plan=true},"Os engenheiros apresentam o projeto de administração compartilhada da fonte.")
 V("war",{protected=true},"Os relatórios indicam que parte dos refugiados já está fora da zona de confronto.")
 V("war",{mage_support=true},"O professor do salão de reflexos enviou orientações sobre os conjuradores do templo.")
 V("epilogue",{rebuild_shelter=true},"As primeiras verbas da reconstrução são destinadas aos abrigos.")
 V("epilogue",{rebuild_road=true},"As estradas recebem os primeiros reparos do acordo de reconstrução.")
 V("epilogue",{rebuild_source=true},"A equipe conjunta prioriza a manutenção da fonte.")
 V("epilogue",{life_home=true},"Seu quarto em Valdória permanece reservado.")
 V("epilogue",{life_travel=true},"O mapa da próxima viagem espera sobre sua mesa.")
 table.insert(W.scenes.royal_trial.choices,C("Expor os pagamentos do templo","royal_reform",{requires={temple_payments=true,chronicle_evidence=true}}))
 table.insert(W.scenes.council.choices,C("Apresentar o plano técnico e os testemunhos","peace",{requires={source_plan=true,dragon_testimony=true,chronicle_evidence=true},set={public_proof=true}}))
 table.insert(W.scenes.council.choices,C("Convocar os escribas e o arquimago","peace",{requires={public_archive=true,temple_witness=true,smug_proof=true},set={public_proof=true}}))
 table.insert(W.scenes.war.choices,C("Negociar a defesa e distribuição de suprimentos","peace",{requires={relief_station=true,protected=true,source_plan=true}}))
 table.insert(W.scenes.strategy.choices,C("Usar a estação de refugiados do norte","strategy_report",{requires={winter_aid=true},set={evac=true},once="winter_strategy",minutes=60}))
 table.insert(W.scenes.after_1.choices,C("Voltar para seu quarto","after_6",{requires={life_home=true}}))
 -- Não reabrir a guerra depois de um desfecho consolidado.
 for _,id in ipairs({"demoncourt","crown","war","council","royal_trial","royal_reform"}) do
  for _,choice in ipairs(W.scenes[id].choices) do
   if choice.to=="war" or choice.to=="council" or choice.to=="peace" or choice.to=="demon_end" or choice.win=="demon_end" or choice.win=="peace" or choice.to=="royal_reform" or choice.win=="royal_reform" then
    choice.requires=choice.requires or {}; choice.requires.war_resolved=false
   end
  end
  table.insert(W.scenes[id].choices,C("Acompanhar a reconstrução","epilogue",{requires={war_resolved=true}}))
 end
end
