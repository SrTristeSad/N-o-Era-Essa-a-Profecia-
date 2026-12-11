# Não Era Essa a Profecia! — 0.4.4

RPG narrativo, simulador de vida e fantasia de humor irreverente, em Lua/LÖVE2D 11.5.

## Executar

Instale o LÖVE (https://love2d.org), baixe este repositório e arraste a pasta que contém `main.lua` sobre o executável do LÖVE, ou execute `love .` na raiz. O workflow **Pacotes de teste** gera o arquivo universal .love, o Windows portátil e tenta compilar um APK de teste. Confira os resultados e os artefatos na aba Actions.

Mouse ou toque para escolher, deslizar ou rolar. No celular, mochila, equipamentos, status e diário abrem em painéis sobre a leitura. Apenas as falas do protagonista são azuis; os diálogos utilizam hífens, sem nomes como etiquetas. O jogo salva após ações; F5 salva e F9 carrega.

## Revisão literária 0.4.4

O prólogo aprovado foi preservado. A revisão corrige trechos da campanha e dos encontros pessoais, incluindo a posição dos objetos, a sequência de movimentos, referências a pistas opcionais e reações em visitas repetidas. Os dois caminhos da assombração do quarto sete reconhecem o caderno e a aliança; o encerramento da tarefa não depende de aceitar a recompensa. O portal apresenta uma única despedida. Permanecem as 160 cenas, os IDs, as regras, a arte e o formato de salvamento. Novas flags de continuidade são registradas durante as escolhas, sem reiniciar a campanha.

## Livro vivo — ilustrações 2D (0.4.3)

`ui/illustrations.lua` desenha dez famílias de ambientes com geometria 2D original, cores chapadas e pequenos movimentos localizados. Não usa imagens geradas, texturas externas, modelos 3D, shaders ou bloom. As 160 cenas estão mapeadas para esses ambientes; o despertar de Elizabeth, o portal e o salão dos reflexos recebem composições próprias. A arte da vela tem corpo de cera imóvel, pavio desenhado separadamente e chama cujo ponto inferior fica cerca de 2,5 pixels lógicos acima da cera. A chama oscila, sem deformar o corpo da vela.

A água, nuvens, bandeiras, estrelas, runas e clima animam-se em um relógio visual independente da simulação. Cenas externas consideram o horário e o clima; a neve do arco de inverno é localizada. A faixa de arte ocupa no máximo 164 pixels lógicos de altura e reduz proporcionalmente em telas estreitas. Ela não é desenhada quando está fora da região rolável. Toque ou clique sobre a ilustração para pausar/retomar (ou pressione F6). O relógio visual pausa também quando o app perde foco, abre a conjuração ou exibe um painel móvel.

A narrativa, escolhas e arquivos de save permanecem os mesmos. Não há animações de corpo de personagens nesta etapa; elas exigem ilustrações e partes próprias para preservar o estilo. O teste de renderização valida os ambientes em três resoluções, quatro climas e múltiplas fases; também exporta uma folha de contato PNG na aba Actions.

## Campanha 0.4.2 — aventura e personagens

160 cenas distintas, divididas em cinco atos interligados: a invocação, Valdória, a fronteira, a investigação da rede antiga e a escolha do destino de Eldória. A marca do protagonista, a espada Elizabeth, o portal de retorno e a crise da fonte possuem a mesma origem narrativa. As rotas de Eleonora, Seraphina e a negociação dependem de provas e ações anteriores. O jogador pode trabalhar, estudar, desenvolver relacionamentos, explorar, resolver enigmas e continuar vivendo em Eldória após o desfecho. O retorno pelo portal encerra a aventura.

A revisão 0.4.1 substitui a prosa das 150 cenas principais e revisa os textos de revisita. O protagonista reage com medo e confusão à invocação, e os diálogos, acontecimentos e observações revelam a trama. Instruções de jogo permanecem nos tabuleiros, escolhas e diário; as falas não mostram etiquetas com nomes. O personagem começa sem equipamento e recebe roupas e provisões durante a chegada. As cenas, escolhas principais e o formato de save da 0.4 permanecem compatíveis.

Na revisão 0.4.2, 41 cenas da campanha foram aprofundadas e dez novas cenas opcionais de convivência com Lilith, Morgana, Azura, Eleonora e Seraphina foram integradas. O humor vem de situações e personalidades; o romance depende de escolhas voluntárias e não é necessário para resolver o conflito. Os acontecimentos mágicos, ruínas, confrontos e decisões finais ganharam maior dimensão épica.

Os textos e as transições em uso estão em:

- `data/story_builder.lua`: API declarativa de autoria de cenas, blocos de narração, falas, escolhas e alternativas.
- `data/story_main.lua`: 45 cenas da trama central e dos locais principais.
- `data/story_city.lua`: 35 cenas de chegada e investigação local.
- `data/story_frontier.lua`: 35 cenas de exploração, aliados e estratégia na fronteira.
- `data/story_final.lua`: 35 cenas de investigação histórica, confronto e desfechos.
- `data/story_character.lua`: dez cenas adicionais de encontros pessoais, com decisões de amizade, romance ou aproximação gradual.
- `data/story_continuity.lua`: condições narrativas, retornos, locais revisitados e consequências cruzadas.
- `data/world.lua`: catálogo e carregamento da campanha.

Os arquivos `data/campaign.lua`, `data/valdoria.lua`, `data/frontier.lua` e `data/chronicles.lua` são rascunhos da 0.3 preservados como referência. Não são carregados pelo jogo 0.4.

### Save da campanha

A reescrita altera o significado das escolhas e das flags. Para evitar colocar um jogador antigo em uma etapa contraditória, a campanha 0.4 começa do prólogo e grava em `save-v04.dat`. O antigo `save.dat` não é apagado nem sobrescrito; se existir, somente seu nome é reaproveitado na nova aventura. Não há migração automática do progresso narrativo antigo.

## Núcleo

- `core/game.lua`: personagem, inventário, equipamento, progressão, escolhas, combate e objetivos da história.
- `core/simulation.lua`: tempo por ação, clima, notícias, reputação, preços e renda. A tensão diminui e a prosperidade se recupera após a resolução.
- `core/puzzles.lua`: seis mecanismos interativos: condutos, mosaico, cronologia, selos, balanças e carroças.
- `core/magic.lua`: conjuração por alvos temporizados, com tolerância dependente da inteligência e efeitos dependentes da precisão.
- `core/save.lua`: persistência local não executável.
- `ui/activities.lua`: interface dos enigmas e das conjurações.

### Autoria

Uma escolha pode conter `to`, `requires`, `set`, `once`, `xpOnce`, `price`, `cost`, `consume`, `item`, `stat`, `period`, `minInt`, `faction`, `relation`, `minutes`, `enemy`, `win`, `flee` e `restart`. Os campos `variants` e `alternatives` fazem a narração reagir ao estado do mundo; `hideLocked` evita antecipar ações de etapas futuras. Prefira manter a identidade estável de cenas e flags quando revisar a campanha.

### Combate e magia

Turnos com ataque, golpe pesado, defesa, análise, recuo e consumíveis. O inimigo indica suas intenções. Conjurar abre o grimório; toque no círculo ativo quando o anel chegar à borda. A precisão modifica dano, cura, proteção ou congelamento. Falhas consomem mana. A animação usa ritmo visual, sem faixas musicais externas.

## Validação

`lua tests/core.lua` verifica 160 cenas, destinos, seis tabuleiros, magia, saves, simulação, três caminhos completos desde o prólogo e a escolha de voltar para casa. O workflow Lua core também renderiza o jogo em três resoluções no LÖVE. Testes de interação em hardware Windows/Android continuam recomendados.
