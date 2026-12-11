# Não Era Essa a Profecia!

RPG narrativo e simulador de vida em Lua/LÖVE2D. A leitura é o centro da experiência; o motor de regras é independente da interface e do roteiro.

## Executar

Instale LÖVE 11.x (https://love2d.org), baixe o repositório e arraste a pasta que contém `main.lua` sobre o executável do LÖVE, ou execute `love .` nessa pasta.

## Estrutura

- `core/game.lua`: estado, escolhas, necessidades, equipamentos, combate e progressão.
- `core/save.lua`: persistência local sem execução de código salvo.
- `data/world.lua`: cenas, itens, personagens e inimigos editáveis.
- `main.lua`: interface de leitura, abas e controles.
- `tests/core.lua`: testes do motor (`lua tests/core.lua`, a partir da raiz).

Use o mouse/toque para navegar, roda ou arraste para rolar. O jogo salva automaticamente após ações; F5 salva, F9 carrega. A primeira versão é uma demonstração do núcleo, não a campanha completa.

## Núcleo expandido (0.2)

- `core/simulation.lua`: relógio por ações, clima, tensão de guerra, prosperidade, notícias, preços, reputação e renda diária. Não avança enquanto o jogador está lendo.
- `data/campaign.lua`: 39 cenas adicionais, rotas diplomáticas e militares, vida na taverna, enigmas, investigação e estratégia.
- Combate: ataque normal, golpe pesado, defesa, análise, magia, recuo e consumíveis. A intenção do inimigo é exibida antes da escolha. Ataques pesados gastam energia, magia gasta mana e atravessa a guarda.
- O diário exibe pistas, notícias e reputação. O jogador pode continuar a vida cotidiana após o final da guerra.
- A interface preserva a narrativa central, hífens e destaque apenas das falas do protagonista. No celular, os painéis deslizam sobre o texto.

### Regras de conteúdo

Uma escolha pode conter `to`, `requires` (flags), `set` (flags), `once`, `xpOnce`, `price` (preço dinâmico), `cost`, `consume`, `item`, `stat`, `period`, `minInt`, `faction`, `relation`, `minutes`, `enemy`, `win` e `flee`. O motor resolve essas regras e salva o estado. Os identificadores de cenas e flags devem permanecer estáveis para manter saves compatíveis.

### Testes

Execute `lua tests/core.lua` da raiz. Há verificações de referências, inventário, combate, progresso, simulação, puzzles e serialização. A renderização no Android ainda requer teste real.
