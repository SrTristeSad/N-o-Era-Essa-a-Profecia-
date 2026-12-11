local W = {
 items={
  bread={name="Pão",food=30,price=3},
  sword={name="Espada Elizabeth",slot="weapon",attack=6},
  clothes={name="Roupas simples",slot="body",defense=2},
  potion={name="Poção",heal=35,price=8}
 },
 people={eleonora="Eleonora",morgana="Morgana",lilith="Lilith"},
 speakers={
  hero={color={.19,.36,.64}},
  eleonora={name="Eleonora",color={.57,.23,.39}},
  morgana={name="Morgana",color={.32,.29,.53}},
  mage={name="Mago",color={.48,.34,.16}},
  elizabeth={name="Elizabeth",color={.13,.43,.34}},
  lilith={name="Lilith",color={.63,.22,.30}}
 },
 scenes={
  start={title="A invocação deu merda",blocks={
   {text="Você acorda em um círculo mágico, vestindo apenas uma cueca. A rainha Eleonora anuncia que você deve salvar o mundo. Morgana joga algumas roupas aos seus pés."},
   {speaker="hero",text="Quanto vocês pagam?"},
   {text="O mago fecha o livro da profecia, preocupado."}
  },choices={
   {label="Negociar uma recompensa",to="castle",gold=20,relation={eleonora=1}},
   {label="Aceitar as roupas e provocar Morgana",to="castle",relation={morgana=-1}},
   {label="Flertar com a rainha",to="castle",relation={eleonora=2}}
  }},
  castle={title="O castelo",blocks={
   {text="Uma espada fala de dentro de um pedestal."},
   {speaker="elizabeth",text="Finalmente alguém com coragem suficiente para me pegar!"},
   {text="Você tem a impressão de que essa arma vai dar trabalho."}
  },choices={
   {label="Recolher Elizabeth",item="sword",once="sword",to="castle"},
   {label="Ir à cidade",to="town",minutes=30}
  }},
  town={title="A cidade de Valdória",text="A praça fervilha de mercadores e aventureiros. Lilith, uma súcubo adulta, administra uma pequena taverna. Há trabalho, comida e rumores de monstros nos arredores.",choices={
   {label="Trabalhar na taverna (+12 ouro)",gold=12,minutes=180,energy=-12,to="town"},
   {label="Comprar pão",price=3,item="bread",to="town"},
   {label="Comprar poção",price=8,item="potion",to="town"},
   {label="Dormir na taverna (5 ouro)",cost=5,minutes=480,rest=true,to="town"},
   {label="Conversar com Lilith",relation={lilith=1},minutes=30,to="talk"},
   {label="Investigar a floresta",to="forest",minutes=60},
   {label="Voltar ao castelo",to="castle",minutes=30}
  }},
  talk={title="Uma proposta comercial",blocks={
   {speaker="lilith",text="Quero abrir a melhor taverna do reino. Você parece um investimento de alto risco."},
   {speaker="hero",text="Isso foi um elogio?"},
   {speaker="lilith",text="Ainda estou fazendo as contas."}
  },choices={{label="Voltar à praça",to="town"}}},
  forest={title="A floresta",text="Um slime bloqueia a estrada. Ele parece mais interessado na sua mochila do que na profecia.",choices={{label="Enfrentar o slime",enemy="slime"},{label="Voltar à cidade",to="town"}}},
  victory={title="Uma vitória pegajosa",text="Você derrotou o slime. A glória é sua. A gosma também.",choices={{label="Voltar à cidade",to="town"},{label="Explorar novamente",to="forest"}}}
 },
 enemies={slime={name="Slime",hp=24,attack=5,xp=30,gold=8}}
}
require("data.campaign")(W)
require("data.valdoria")(W)
require("data.frontier")(W)
require("data.chronicles")(W)
return W
