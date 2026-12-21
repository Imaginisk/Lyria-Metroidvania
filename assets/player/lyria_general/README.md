# Spritesheet geral da Lyria

Fonte: `Lyria_spritesheet_geral.png`, fornecida pelo autor (5632 × 8064; 8 colunas × 14 linhas, células de 704 × 576).
A folha foi dividida sem redimensionamento em sete PNGs de 5632 × 1152, dois ciclos por atlas, para upload e uso no Godot.
Toda a grade foi mantida; para reconstruir a imagem inteira em ImageMagick:
```sh
magick atlas_00.png atlas_01.png atlas_02.png atlas_03.png atlas_04.png atlas_05.png atlas_06.png -append Lyria_spritesheet_geral.png
```

`lyria_general_frames.tres`: recurso SpriteFrames com 103 quadros não vazios, 14 sequências, nomes e FPS preliminares baseados na inspeção visual. Os três ciclos de cinco quadros não incluem as células vazias.
Abra `scenes/lyria_general_preview.tscn` e execute F6 para testar cada linha. A integração com movimentação, transições, armas e combate é uma etapa separada; o protótipo original permanece intacto.
