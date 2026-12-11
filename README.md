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
