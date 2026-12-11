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

Use o mouse/toque para navegar, roda ou arraste para rolar. O jogo salva automaticamente após ações; F5 salva, F9 carrega. A campanha 0.3 tem 150 cenas narrativas; ainda é uma base expansível, não um romance finalizado.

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

## Campanha 0.3 — 150 cenas

As 45 cenas anteriores continuam disponíveis. Os módulos `data/valdoria.lua`, `data/frontier.lua` e `data/chronicles.lua` adicionam 35 cenas cada (15 arcos de 7 cenas). Cada cena possui texto próprio e escolhas editáveis, sem preencher o contador com repetições artificiais. Novas pistas, recompensas, relações e decisões alteram a campanha principal; `variants` acrescenta trechos de narração conforme as flags do save.

### Enigmas manipuláveis

- Conduto: gire as nove peças até conectar a entrada à saída, sem vazamentos.
- Mosaico: toque nas peças adjacentes ao espaço vazio para deslocá-las.
- Cronologia e quatro selos: toque em duas peças para trocar suas posições.
- Balança e carroças: toque nos pesos para mudar sua distribuição; a soma e a capacidade são calculadas pelo motor.

Os tabuleiros registram movimentos, tentativas e progresso, e são salvos. Testar uma solução errada não entrega a resposta. As recompensas de solução são únicas. Os enigmas anteriores permanecem disponíveis para compatibilidade.

### Combate e conjuração

O combate continua por turnos. Escolha Conjurar magia para abrir o grimório, então selecione um feitiço. Toque ou clique no círculo ativo quando o anel externo alcançar sua borda. O resultado depende da precisão temporal e espacial; o anel verde indica a janela válida. Inteligência amplia a tolerância. Falhas consomem mana; o adversário reage após a conjuração. A barreira reduz dano, restauração cura, gelo pode impedir uma reação e projéteis atravessam a guarda física. Feitiços mais fortes exigem nível/inteligência e têm sequências mais longas.

A conjuração usa padrões visuais temporizados originais, sem músicas externas. O tempo da simulação não corre enquanto o jogador lê ou durante a animação; um turno avança o relógio após a resolução. A sessão temporária de conjuração não é gravada no save; o resultado é gravado ao voltar ao combate.

### Validação

O GitHub Actions verifica sintaxe e executa `tests/core.lua`. O teste `tests/love_smoke.lua` renderiza leitura, combate, enigmas e magia em três resoluções usando LÖVE e um display virtual. Testes em um aparelho Android continuam necessários. 
