# Lyria — Metroidvania

Projeto autoral de plataforma 2D de fantasia sombria em Godot 4.x. A primeira etapa é um protótipo da sala rochosa de teste, não o jogo completo.

## Como executar

1. Instale o Godot 4.x (testes feitos na versão 4.8).
2. No gerenciador de projetos, escolha **Importar** e selecione `project.godot`.
3. Pressione F6 na cena `scenes/test_room.tscn` ou F5 para iniciar o projeto.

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
- `scenes/test_room.tscn`: cena principal.

O atlas é irregular e os recortes ainda não são um TileSet de grade normalizado. Futuras etapas: preparar o atlas de produção, adicionar TileMapLayer, celas, elevador, NPCs e combate. A narrativa, as artes e os níveis serão desenvolvidos de forma original.
