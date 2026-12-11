-- Encontros pessoais: arcos opcionais, acessíveis por convivência.
-- Nenhum deles é necessário para concluir a profecia.
return function(W)
 local H=require("data.story_builder")(W)
 local S,C,A,V=H.S,H.C,H.A,H.V

 S("lilith_evening","Depois da última caneca",{
  "Lilith tranca a porta da taverna e apaga duas das lamparinas. Uma vela continua acesa junto à mesa do canto. Há uma garrafa de vinho e dois copos limpos.",
  {"lilith","Hoje você não trabalha. E eu não vou ouvir nenhuma história sobre a profecia."},
  "Elizabeth vibra na bainha.",
  {"elizabeth","Então eu vou me retirar com dignidade."},
  "Lilith aponta para um suporte ao lado do balcão.",
  {"lilith","Ótimo. A dignidade dela fica ali."},
  "A súcubo espera você acomodar a espada e puxa uma cadeira. Aproxima o rosto, observando a sua expressão.",
  {"lilith","Sabe, eu passo o dia ouvindo homens dizerem que morreriam por mim. Quase nenhum se oferece para lavar a louça."},
  "Ela ri baixinho.",
  {"lilith","Mas gostei da sua companhia. Se você quiser me beijar, esta seria uma boa hora."}
 },{
  C("Beijá-la","lilith_kiss",{once="romance_lilith",set={romance_lilith=true},relation={lilith=5},minutes=20}),
  C("Dizer que gosto dela, mas prefiro ir devagar","tavern",{set={lilith_slow=true},minutes=20}),
  C("Agradecer pela noite e manter a amizade","tavern",{set={lilith_friend=true},minutes=20})
 })
 S("lilith_kiss","Uma súcubo sem truques",{
  "Lilith inclina a cabeça e encontra seus lábios. O beijo é breve no início; quando se afasta, ela não consegue esconder o sorriso.",
  {"lilith","Nada mal."},
  "Ela passa o polegar no canto da boca, pensativa.",
  {"lilith","Para alguém que chegou a este mundo de cueca, até que aprendeu depressa."},
  "Do suporte de espadas, vem uma voz indignada.",
  {"elizabeth","O que está acontecendo aí? Não consigo ver!"},
  "Lilith pega uma toalha e a coloca sobre o suporte.",
  {"lilith","É exatamente essa a ideia."},
  "Ela volta para a mesa e ergue o copo em sua direção."
 },{
  C("Ficar mais um pouco conversando","tavern",{minutes=45}),
  C("Despedir-me com um sorriso","tavern")
 })
 -- Reaproveita o convite já existente; não muda custo nem a recompensa original.
 for _,c in ipairs(W.scenes.tavern_talk.choices) do
  if c.once=="lilith_date" then c.to="lilith_evening" end
 end
 A("tavern",C("Convidar Lilith para conversar depois do expediente","lilith_evening",{requires={lilith_date=true,romance_lilith=false,lilith_friend=false},once="lilith_second_evening"}))
 V("tavern",{romance_lilith=true},"Quando passa pelo balcão, Lilith faz um carinho breve em sua mão e murmura que há uma mesa reservada para você. Elizabeth exige que a reserva inclua um lugar para a espada.")

 S("morgana_evening","Sem armadura",{
  "Ao fim do treinamento, Morgana está sentada nos degraus do pátio. A armadura repousa ao lado dela. Sem o metal, parece até estranha: uma mulher adulta de braços cansados, cabelo preso de qualquer jeito e uma caneca na mão.",
  {"morgana","Você aprendeu a não entrar de cabeça num golpe. Estou impressionada."},
  "Ela oferece a outra caneca. Por alguns instantes, vocês observam os recrutas recolherem as armas.",
  {"morgana","Lembra quando apareceu de cueca no salão? Passei uma semana impedindo os guardas de fazerem apostas sobre o tamanho da sua... coragem."},
  "Ela ergue uma sobrancelha.",
  {"morgana","Não se anime. A maioria apostava que você correria."},
  "Morgana ri pela primeira vez sem tentar esconder. Quando o pátio fica vazio, ela encosta a caneca na sua.",
  {"morgana","Fora daqui, não sou sua comandante. Se tiver algo para me dizer, pode dizer."}
 },{
  C("Dizer que gostaria de beijá-la","morgana_kiss",{requires={romance_morgana=false},once="morgana_invite",set={romance_morgana=true},relation={morgana=5},minutes=20}),
  C("Dizer que fico feliz por ter uma amiga como ela","armory",{set={morgana_friend=true},minutes=20}),
  C("Brindar ao treino e despedir-me","armory",{minutes=15})
 })
 S("morgana_kiss","A comandante perde a postura",{
  "Morgana para com a caneca a meio caminho dos lábios. Você quase acredita que acabou de cometer o erro mais perigoso do dia.",
  {"morgana","Gostaria, é?"},
  "Ela olha para a entrada do pátio. Depois coloca a caneca no degrau, aproxima-se por vontade própria e toca seu rosto.",
  {"morgana","Então não fique falando."},
  "Ela o beija. Quando se afasta, os passos de um recruta ecoam no corredor. Morgana recupera a expressão severa tão depressa que você quase começa a rir.",
  {"morgana","Uma palavra sobre isso na guilda e amanhã você treina com o escudo grande."},
  "O sorriso dela, porém, não combina com a ameaça."
 },{
  C("Prometer discrição e ficar com ela","armory",{minutes=30}),
  C("Voltar ao castelo","castle")
 })
 A("armory",C("Convidar Morgana para descansar depois do treino","morgana_evening",{requires={morgana_met=true,arena_duel=true,romance_morgana=false,morgana_friend=false},once="morgana_evening"}))
 V("armory",{romance_morgana=true},"Morgana deixa sua mão pousar sobre a sua por um instante quando entrega o equipamento. Depois ordena que você endireite as costas. O armeiro parece muito interessado em não perceber nada.")

 S("azura_evening","O perigo das camas de dragão",{
  "Azura conduz você até um terraço que se abre para o céu. O vento faz as cortinas dançarem. No centro, há almofadas suficientes para acomodar uma pequena família de gigantes.",
  {"azura","Não olhe assim. Com asas e cauda, qualquer cama comum vira um acidente."},
  "Ela se acomoda entre as almofadas e oferece uma taça.",
  {"azura","Há séculos, um cavaleiro tentou me impressionar com o tamanho da lança."},
  "Azura aproxima a taça dos lábios.",
  {"azura","Ficou preso na porta. A lança, quero dizer."},
  "Ela ri da própria piada. Depois se aproxima, sem tocar você.",
  {"azura","Com você é diferente. Não entrou aqui prometendo que me conquistaria. Gostaria de saber se um beijo lhe parece tão assustador quanto uma dragonesa."}
 },{
  C("Aceitar o convite e beijá-la","azura_kiss",{once="romance_azura",set={romance_azura=true},relation={azura=5},minutes=20}),
  C("Dizer que ainda estou me acostumando com ela","dragon",{set={azura_slow=true},minutes=20}),
  C("Explicar que prefiro sua amizade","dragon",{set={azura_friend=true},minutes=20})
 })
 S("azura_kiss","Um beijo e duas asas",{
  "Azura dobra uma das asas para protegê-los do vento. O rosto dela se aproxima do seu. Você sente o calor de sua respiração, e ela espera até que você diminua a distância.",
  "O beijo termina com uma risada. A ponta de um chifre acertou de leve sua testa.",
  {"azura","Desculpe. Em geral, sou eu quem acaba acertando as portas."},
  "Ela encosta a testa na sua, cuidadosamente desta vez.",
  {"azura","Podemos tentar de novo. Prometo manter a cabeça no lugar."},
  "Lá embaixo, a cidade parece minúscula. As estrelas não parecem tão distantes quanto antes."
 },{
  C("Ficar admirando o céu ao lado dela","dragon",{minutes=45}),
  C("Descer para a aldeia","border",{minutes=90})
 })
 for _,c in ipairs(W.scenes.stars_5.choices) do
  if c.once=="star_date" then c.to="azura_evening" end
 end
 A("dragon",C("Convidar Azura para outra noite no terraço","azura_evening",{requires={star_date=true,romance_azura=false,azura_friend=false},once="azura_second_evening"}))
 V("dragon",{romance_azura=true},"Azura inclina a cabeça ao vê-lo, tomando cuidado com os chifres. Um dos antigos pretendentes coloca duas taças sobre a mesa e finge que não está sorrindo.")

 S("eleonora_evening","Uma rainha sem plateia",{
  "Eleonora manda fechar a sala de audiências. Sem os conselheiros, afrouxa o fecho do manto e deixa a coroa sobre um banco.",
  {"eleonora","Sabe quanto pesa isso?"},
  "Ela aponta para a coroa. Depois observa a pilha de cartas.",
  {"eleonora","O pior é que toda vez que tiro a coroa, alguém acha que precisa me pedir autorização para colocá-la de novo."},
  "Ela se aproxima da janela e oferece uma taça.",
  {"eleonora","Você foi a primeira pessoa que vi nesta sala que não tentou me impressionar."},
  "A rainha ri.",
  {"eleonora","Também foi a primeira a aparecer de cueca. Admito que isso deixou uma impressão."},
  "Ela repousa a taça sobre o parapeito.",
  {"eleonora","Hoje não estamos negociando terras, favores ou cargos. Gostaria de saber se existe algo mais entre nós."}
 },{
  C("Dizer que gostaria de beijá-la","eleonora_kiss",{once="romance_eleonora",set={romance_eleonora=true},relation={eleonora=5},minutes=20}),
  C("Dizer que a respeito, mas prefiro uma amizade","crown",{set={eleonora_friend=true},minutes=20}),
  C("Pedir para conversar com mais calma em outra ocasião","crown",{minutes=15})
 })
 S("eleonora_kiss","Fora do protocolo",{
  "Eleonora deixa a taça de lado. Olha para você durante um instante, aproxima-se e o beija. O silêncio da sala torna o momento mais estranho e mais íntimo do que qualquer cerimônia.",
  "Quando ela se afasta, uma batida ecoa na porta.",
  {"guard","Majestade? Posso entrar?"},
  "Ela fecha os olhos.",
  {"eleonora","Se for um documento, jogue pela janela."},
  "Do outro lado, o guarda hesita.",
  {"guard","É... a janela do segundo andar, Majestade."},
  "Eleonora olha para você e começa a rir, baixinho, com a mão sobre a boca."
 },{
  C("Ficar com ela até a próxima audiência","castle",{minutes=30}),
  C("Despedir-me antes que a guarda entre","castle")
 })
 A("crown",C("Convidar Eleonora para uma conversa particular","eleonora_evening",{requires={war_resolved=true,crown_job=true,romance_eleonora=false,eleonora_friend=false},once="eleonora_evening"}))
 V("crown",{romance_eleonora=true},"Eleonora ergue os olhos quando você entra. A rainha mantém a postura até os conselheiros saírem; então sorri de um jeito que nenhuma audiência exige.")

 S("seraphina_evening","A rainha que não precisava de um herói",{
  "Seraphina o recebe numa varanda iluminada por pequenas chamas violetas. Sem as botas de guerra e o manto pesado, permanece apenas a mulher que passou noites olhando para mapas.",
  {"seraphina","Sempre achei irritante a parte das histórias em que a rainha demoníaca oferece metade do reino ao herói."},
  "Ela serve duas taças e se encosta à balaustrada.",
  {"seraphina","Metade do reino? Alguém precisa administrar a outra metade. E não vou dividir minha cama com uma pessoa incapaz de arrumar os próprios aposentos."},
  "Ela ri e observa as luzes recém-acendidas nas torres.",
  {"seraphina","Falando sério... gostei de ter alguém ao meu lado que me contradiz. Gostaria de conhecê-lo quando ninguém estiver ameaçando invadir coisa alguma."},
  "Ela estende a mão, deixando-a aberta entre vocês.",
  {"seraphina","Posso?"}
 },{
  C("Segurar a mão dela e aceitar um beijo","seraphina_kiss",{once="romance_seraphina",set={romance_seraphina=true},relation={seraphina=5},minutes=20}),
  C("Segurar a mão dela como amiga","demoncourt",{set={seraphina_friend=true},minutes=20}),
  C("Dizer que prefiro ir devagar","demoncourt",{minutes=15})
 })
 S("seraphina_kiss","Trégua particular",{
  "Seraphina entrelaça os dedos aos seus. Inclina a cabeça e o beija, sem a pressa de quem precisa voltar a uma batalha.",
  "Ao se afastar, observa sua expressão.",
  {"seraphina","Sobreviveu."},
  "Um sorriso aparece no canto dos lábios dela.",
  {"seraphina","Amanhã os bardos vão jurar que precisei de três maldições para conseguir isso."},
  "Ela toca a sua testa com a própria.",
  {"seraphina","Por uma noite, deixe que inventem o que quiserem."},
  "Ao longe, as torres continuam iluminadas. A rainha permanece junto à janela, segurando sua mão."
 },{
  C("Continuar conversando com ela","demoncourt",{minutes=45}),
  C("Despedir-me e voltar à aldeia","border")
 })
 A("demoncourt",C("Convidar Seraphina para uma conversa longe da corte","seraphina_evening",{requires={war_resolved=true,heard_seraphina=true,letter_shown=true,romance_seraphina=false,seraphina_friend=false},once="seraphina_evening"}))
 V("demoncourt",{romance_seraphina=true},"Seraphina pede que tragam duas taças. Ao dispensar os oficiais, diz que a próxima conversa não constará dos registros da corte.")
end