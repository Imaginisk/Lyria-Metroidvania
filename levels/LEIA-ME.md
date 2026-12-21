# Montar a Umbraterra no Godot

1. Abra o project.godot desta pasta de projeto. No painel Arquivos, abra `res://levels/umbraterra/umbraterra.tscn`. O atalho Ctrl+O permite buscar pelo nome da cena.
2. Na aba 2D, selecione Personagens → Lyria na árvore e pressione F. Reduza o zoom até cerca de 25% para ver a prisão. Para editar de perto, use 75–100%. Arraste com o botão central. Se algo bloquear a seleção, oculte Atmosfera pelo ícone de olho e reative antes de salvar.
3. Selecione Terreno → Chao e abra o painel TileMap na parte inferior. Escolha uma fonte e um tile. Pinte com o botão esquerdo e apague com o direito. Use Ctrl+Z para desfazer. A aba TileSet edita a definição compartilhada das peças.
4. Salve com Ctrl+S. F6 executa a fase aberta. F5 inicia a abertura e segue para a mesma fase. Edite na árvore Local. Alterações na árvore Remoto são temporárias.

## Camadas de terreno

O TileSet está em `levels/tilesets/umbraterra.tres`. Há 15 entradas em cinco fontes, incluindo variações de colisão sobre a mesma arte. A grade de 216 px está escalada para 96 px no mundo. Mantenha a escala igual em todas as camadas.

| Camada | Fonte recomendada | Comportamento |
| --- | --- | --- |
| Chao | Plataformas ou Blocos | A primeira deixa subir por baixo. A segunda bloqueia os dois lados. |
| Plataformas | Plataformas | Patamares de salto. Comece com uma célula de desnível. |
| Paredes | Rocha sólida | Bloqueia o quadrado inteiro. A camada começa vazia. |
| Fundo | Rocha de fundo ou Acabamento | Sem colisão. A camada começa vazia. |

Durante o teste, ative Depuração → Formas de colisão visíveis. Os arcos, suportes e rochas em Cenario são decorativos. Ao deslocar um piso, reposicione os suportes separadamente. Os quatro limites físicos estão em Limites.

## Copiar arte e personagens

- Abra `levels/paleta.tscn` em outra aba. Selecione um dos 36 Sprite2D e copie com Ctrl+C. Volte ao mapa, selecione o grupo de destino em Cenario, cole com Ctrl+V e mova com W. Também é possível duplicar um objeto da fase com Ctrl+D.
- Cada recorte usa um AtlasTexture do PNG original. Torne o recurso único no Inspetor antes de mudar a região de apenas um exemplar.
- Mova a raiz Personagens/Lyria para alterar o início. Abra `area/Hero.tscn` ou `area/Guard.tscn` e selecione AnimatedSprite2D para editar os quadros. Duplique guardas dentro de Personagens. O guarda chamado Carcereiro protege a chave. Os guardas patrulham na horizontal, mantenha uma faixa de piso contínua.
- Mova Chave e Elevador para ajustar suas interações. O baú, as correntes e os trilhos são decoração separada. Ajuste Destination Y no elevador. Reserve o poço e deixe as plataformas atravessáveis. Prisioneiro marca a conversa atrás das grades.
- Duplique um grupo em Escadas. A origem é o topo e cada escada liga 384 px de altura. Mova o grupo inteiro. Mantenha os contêineres principais na origem e preserve os nomes dos nós usados pelos scripts.
- Em Atmosfera, ajuste os Parallax2D, PointLight2D e emissores. O efeito acompanha a câmera em execução. Para ver a composição final use F6.

## Se ampliar a fase

Ajuste os limites da Camera2D em Hero.tscn, Fall Limit na raiz do mapa e as paredes em Limites. Os nomes de áreas e algumas dicas em scripts/prison_cell.gd ainda usam as coordenadas do desenho original. Os testes em tests/ seguem a disposição entregue. Atualize os trajetos se mudar o mapa. A cena scenes/prison_cell.tscn mantém o acesso antigo. area/Rooms.tscn é o protótipo anterior, sem vínculo com o mapa editável.
