# Lyria — A prisão da Umbraterra

Primeira área jogável em Godot 4.x, testada com 4.7.2. Importe project.godot e pressione F5. Para testar só a prisão, abra scenes/prison_cell.tscn e use F6.

## Controles

| Ação | Teclado | Controle |
|---|---|---|
| Avançar a abertura | Espaço ou Enter | A |
| Pular abertura | Esc | Botão na tela |
| Andar | A/D ou ← → | Direcional ou analógico esquerdo |
| Correr | Segure Shift | Segure RB |
| Pular | Espaço | A |
| Agachar | S ou ↓ | Baixo |
| Usar escada | W/S ou ↑ ↓ | Cima e baixo |
| Atacar com corrente | J, segure para repetir | X |
| Rolar | K | B |
| Interagir | E | Y |

Em telas de toque, use os botões simultaneamente. Correr deve ser mantido pressionado. Para simular a exibição da interface, execute `godot -- --touch`. A demonstração original continua em scenes/test_room.tscn com corrida alternável. As cenas de prévia dos dois personagens continuam disponíveis.

## Percurso

Saia da cela pela direita e caia pelo vão central. Pare sobre a cabine para descobrir o objetivo e registrar o retorno. À direita, salte pelos três patamares até os quartos ou siga por baixo até a cozinha. Desça a escada ao lado do forno para chegar ao posto. A galeria inferior une as duas escadas. Os quartos são uma exploração opcional.

À esquerda do elevador, suba os degraus com saltos curtos. Derrote o carcereiro e interaja com a chave sobre o baú. Volte ao centro, interaja para inserir a chave e novamente para subir. No alto, interagir reinicia a abertura. A chave permanece após a morte durante a partida. Não há save em disco. A esquiva gasta um ponto de mana, recuperado com o tempo.

## Implementação e validação

scripts/prison_cell.gd coordena as cenas de area/. Rooms cria os TileMapLayer com superfícies unidirecionais. O salto alcança cerca de 126 px para desníveis de 96 px. Lift usa AnimatableBody2D. Os recortes usam os PNG originais. O poço da primeira folha liga a prisão ao centro da segunda. As distâncias e a ligação por queda foram interpretadas a partir dos desenhos.

Execute `godot --headless --fixed-fps 60 -s tests/escape.gd` após importar. Repita com `-- --death` para verificar a chave após morrer. O teste usa ações de entrada, percorre os dois lados e verifica a posição final da cabine. A variante de morte injeta dano após a coleta.

## Arte pendente e limites

Faltam ciclos exclusivos de Lyria golpeando com corrente, sofrendo dano e subindo escada. O jogo combina a ação especial e os elos do elevador, a transição de agachamento com reação ao golpe e o ciclo de caminhada na escada. Um prisioneiro fala atrás das grades, sem retrato ou sprite próprio. A luz azul usa partículas e sombra de contato. O parallax combina o fundo único e névoa. Não há oclusão dinâmica. Conferir recortes, contato dos pés, enquadramento, leitura dos golpes e controles em tela e hardware reais antes de publicar uma versão final.
