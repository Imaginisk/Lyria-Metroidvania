# Lyria — A prisão da Umbraterra

Primeira área jogável em Godot 4.x, testada com 4.7.2. Importe project.godot e pressione F5. Para testar só a prisão, abra levels/umbraterra/umbraterra.tscn e use F6.
**[Guia de edição manual do mapa e da paleta](levels/LEIA-ME.md)**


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

Em telas de toque, use os botões simultaneamente. Correr deve ser mantido pressionado. Para simular a exibição da interface, execute `godot -- --touch`. A demonstração original continua em prototypes/test_room.tscn com corrida alternável. As cenas de prévia dos dois personagens continuam disponíveis.

## Percurso

Saia da cela pela direita e caia pelo vão central. Aproxime-se da cabine para registrar o retorno. À direita, salte pelos três patamares até os quartos ou siga por baixo até a cozinha. Desça a escada ao lado do forno para chegar ao posto. A galeria inferior une as duas escadas. Os quartos são uma exploração opcional.
Suba à esquerda e derrote o carcereiro para liberar a chave do armazém. Volte à cabine e interaja duas vezes para inserir a chave e subir. Interagir na saída conclui a fase e limpa o progresso.

## Edição e salvamento

O terreno ficou livre para montagem manual. A cena PisosDeTeste contém apenas colisões invisíveis para ensaiar o percurso. Ative Depuração → Formas de colisão visíveis para vê-las em execução. Remova a instância quando o piso definitivo tiver colisões próprias. Os atlas PNG originais ficam em assets/atlas e assets/terrain_blue.png.

O jogo grava um checkpoint, a obtenção da chave e a ativação em user://umbraterra.cfg. Use Retomar do elevador na abertura para voltar à cabine. A retomada restaura os estágios de progresso, não a posição de cada inimigo. Jogar novamente desde o início ou pelo editor substitui o checkpoint ao alcançar o elevador.

## Testes

Após a importação, execute `godot --headless --fixed-fps 60 -s tests/manual_level.gd` e `godot --headless --fixed-fps 60 -s tests/escape.gd -- --death --touch`. Os testes usam o percurso inicial e não gravam no progresso do usuário. Ajuste os trajetos quando mudar o cenário. A opção --touch exibe os controles sem simular dedos reais.

As animações de ataque de corrente, dano e escalada ainda usam adaptações das folhas originais.
