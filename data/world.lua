-- Catálogo compartilhado e ponto de entrada da campanha 0.4.
local W={
 items={
  bread={name="Pão",food=30,price=3},
  sword={name="Espada Elizabeth",slot="weapon",attack=6},
  clothes={name="Roupas simples",slot="body",defense=2},
  potion={name="Poção",heal=35,price=8},
  shield={name="Escudo de treino",slot="offhand",defense=4},
  coat={name="Casaco de viagem",slot="body",defense=4},
  staff={name="Cajado rúnico",slot="weapon",attack=3,magic=5},
  letter={name="Carta da curandeira"},
  ledger={name="Cópia das contas de transporte"},
  seal={name="Selo do primeiro acordo"},
  ring={name="Anel de âmbar",slot="offhand",defense=1,magic=2},
  ink={name="Tinta das estrelas"},
  amulet={name="Amuleto da parteira",slot="offhand",defense=3},
  cloak={name="Manto dos viajantes",slot="body",defense=6},
  crystal={name="Cristal da fronteira",slot="weapon",attack=5,magic=7},
  tome={name="Grimório de prata",slot="weapon",attack=4,magic=9},
  badge={name="Insígnia da reconstrução",slot="offhand",defense=5}
 },
 people={eleonora="Eleonora",morgana="Morgana",lilith="Lilith",azura="Azura",seraphina="Seraphina"},
 speakers={
  hero={color={.19,.36,.64}},
  eleonora={name="Eleonora"},
  morgana={name="Morgana"},
  mage={name="Mago"},
  elizabeth={name="Elizabeth"},
  lilith={name="Lilith"},
  azura={name="Azura"},
  seraphina={name="Seraphina"},
  archivist={name="Arquivista"},
  merchant={name="Mercadora"},
  guard={name="Guarda"},
  healer={name="Curandeira"},
  guildmaster={name="Mestre da guilda"},
  trainer={name="Treinador"},
  boris={name="Bóris"},
  referee={name="Árbitro"},
  mara={name="Mara"},
  artisan={name="Artesão"},
  keeper={name="Zelador"},
  guide={name="Guia"},
  miner={name="Mineira"},
  supervisor={name="Supervisor"},
  quartermaster={name="Intendente"},
  commander={name="Comandante"},
  messenger={name="Mensageiro"},
  broker={name="Intermediário"},
  engineer={name="Engenheira"},
  technician={name="Engenheiro"},
  inquisitor={name="Inquisidor"},
  archmage={name="Arquimago"}
 },
 scenes={},
 enemies={
  slime={name="Slime do canal",hp=24,attack=5,xp=30,gold=8,pattern={"attack","heavy"}},
  bandit={name="Capitão mercenário",hp=43,attack=9,defense=2,xp=48,gold=18,pattern={"attack","guard","heavy"}},
  sentinel={name="Sentinela de pedra",hp=58,attack=12,defense=4,xp=70,gold=22,pattern={"guard","heavy","attack"}},
  inquisitor={name="Inquisidor do templo",hp=78,attack=15,defense=3,xp=100,gold=40,pattern={"heavy","magic","guard"}},
  shade={name="Sombra do cartório",hp=46,attack=10,defense=1,xp=45,gold=14,pattern={"magic","guard","heavy"}},
  ratking={name="Rato encantado",hp=37,attack=8,defense=1,xp=35,gold=10,pattern={"attack","heavy","guard"}},
  wolf={name="Lobo de cristal",hp=48,attack=12,defense=2,xp=50,gold=12,pattern={"attack","heavy","attack","guard"}},
  golem={name="Golem da mina",hp=72,attack=13,defense=5,xp=75,gold=20,pattern={"guard","heavy","magic"}},
  smuggler={name="Contrabandista rúnico",hp=55,attack=11,defense=2,xp=55,gold=25,pattern={"magic","attack","guard"}},
  archmage={name="Arquimago do templo",hp=96,attack=16,defense=3,xp=125,gold=44,pattern={"magic","guard","heavy","magic"}},
  mirror={name="Reflexo encantado",hp=60,attack=13,defense=2,xp=65,gold=0,pattern={"guard","magic","heavy"},nonlethal=true},
  duelist={name="Bóris",hp=40,attack=8,defense=2,xp=35,gold=0,pattern={"attack","guard","heavy"},nonlethal=true},
  station_guard={name="Comandante da estação",hp=56,attack=11,defense=3,xp=55,gold=15,pattern={"guard","heavy","magic"}}
 }
}
require("data.story_main")(W)
require("data.story_city")(W)
require("data.story_frontier")(W)
require("data.story_final")(W)
require("data.story_character")(W)
require("data.story_continuity")(W)
return W
