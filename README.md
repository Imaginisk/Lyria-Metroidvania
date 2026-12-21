# Lyria — Metroidvania

Projeto autoral de plataforma 2D de fantasia sombria em Godot 4.x. O projeto contém a abertura ilustrada e um protótipo jogável da cela, não o jogo completo.

## Como executar

1. Instale o Godot 4.x (testes feitos na versão 4.8).
2. No gerenciador de projetos, escolha **Importar** e selecione `project.godot`.
3. Pressione F5 para iniciar pela cutscene, ou F6 na cena `scenes/test_room.tscn` para acessar a sala de testes original.

## Controles

- A/D ou setas: movimento.
- Shift: corrida.
- Botões na tela: esquerda, direita e alternância de corrida.
- Demonstração: alterna automaticamente entre os ciclos de caminhada e corrida.

## Estrutura

- `assets/`: as duas folhas de animação da protagonista e o atlas rochoso azul 2.0.
- `scripts/lyria.gd`: movimento, animação por regiões das folhas e colisão do personagem.
- `scripts/terrain.gd`: construção modular da sala com recortes do atlas e colisões.
- `scripts/test_room.gd`: câmera e controles.
- `scenes/opening_cutscene.tscn`: abertura principal; `scenes/test_room.tscn`: sala de testes original.

O atlas é irregular e os recortes ainda não são um TileSet de grade normalizado. Futuras etapas: preparar o atlas de produção, adicionar TileMapLayer, celas, elevador, NPCs e combate. A narrativa, as artes e os níveis serão desenvolvidos de forma original.

## Assets da prisão drow

- `assets/tilesets/`: arquitetura drow, celas e estruturas de madeira. O terreno rochoso azul já está em `assets/terrain_blue.png`.
- `assets/backgrounds/underdark_parallax.png`: fundo conceitual de cavernas e arquitetura subterrânea.
- `assets/props/`: decoração e magia, cozinha, posto de guarda e elevador.
- `assets/enemies/drow_guard/`: arte conceitual, cinco folhas de sprites e recurso `drow_guard_frames.tres` com sete animações.
- `scenes/drow_guard_preview.tscn`: demonstração independente. Abra a cena e pressione F6. Teclas 1–7 selecionam os ciclos; Espaço retoma a demonstração automática.

As imagens originais foram preservadas. Os atlas de cenário ainda exigem recorte, configuração de colisão e composição no mapa. As animações do guarda usam recortes preliminares; a corrida atual usa os oito quadros da folha corrigida, com a espada presente em todos. A cena do guarda é apenas visual, sem IA, dano, hitboxes ou integração com a sala principal. O fundo é uma imagem única; separar planos será necessário para um parallax completo.

## Spritesheet geral da protagonista

A folha completa fornecida pelo autor está em `assets/player/lyria_general/`, dividida em sete atlas PNG sem redimensionamento (103 quadros de 14 linhas). O recurso `lyria_general_frames.tres` e a cena independente `scenes/lyria_general_preview.tscn` permitem testar todas as sequências com F6 e as setas. Consulte o README da pasta para recompor a folha inteira. Nomes e taxas de animação são preliminares; a sala jogável mantém seus sprites prévios.

## Abertura da prisão

Cinco quadros originais em `assets/cutscenes/opening/`, com diálogo separado. Espaço, Enter ou o botão Continuar avançam os quadros. Escape ou Pular seguem direto para a cela. Depois da última fala, um fade leva à cena `scenes/prison_cell.tscn` com o controle manual habilitado. A cela é uma composição provisória sobre o terreno existente, não o mapa completo. Sem áudio ou dublagem por enquanto. O guarda mantém a cena independente de teste, agora com a corrida corrigida em oito quadros.
