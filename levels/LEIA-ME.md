# Montagem manual da Umbraterra

1. Importe project.godot e abra levels/umbraterra/umbraterra.tscn. Selecione Personagens/Lyria, pressione F e reduza o zoom para ver a área.
2. Crie o terreno no editor 2D. Não há recurso de terreno configurado nem geração de piso por código. Use os PNGs originais em assets/atlas e assets/terrain_blue.png. A paleta levels/paleta.tscn contém objetos de decoração independentes para copiar e colar.
3. Para testar o percurso antigo, mantenha PisosDeTeste. Esse único corpo estático contém 13 retângulos unidirecionais sem textura. As paredes laterais ficam em Limites. Ative Depuração → Formas de colisão visíveis para inspecionar tudo. Ao criar colisões próprias, apague a instância PisosDeTeste da árvore. Ocultar pelo olho só afeta o desenho. Para recuperar o exemplo, arraste levels/objects/pisos_de_teste.tscn para a raiz na origem.
4. Configure pisos e paredes na camada física 1. Lyria usa a camada 2 e os guardas a 3. O espaçamento vertical de referência é 96 px. Teste os saltos com F6. F5 inicia a abertura.

## Objetos editáveis

- Mova Personagens/Lyria para escolher o início. Duplique Guard.tscn dentro de Personagens. O Inspetor permite mudar Patrol Range e Protects Key. Todos os guardas marcados precisam ser derrotados, qualquer que seja o nome. Sem guardas marcados, a coleta é livre.
- Mova a raiz Chave. Seu desenho flutua dentro da área de interação. Ajuste Alcance na cena levels/objects/chave.tscn se necessário.
- Duplique uma escada em Escadas. A origem marca o topo. Length e Reach controlam extensão e alcance. Mantenha escala 1 e rotação zero. O comando de escalar atravessa as plataformas, então deixe o caminho livre.
- Mova Elevador para escolher o embarque e Saida para a altura final. O jogo alinha a porta ao eixo horizontal da cabine. Mova também a arte dos trilhos, correntes e arcos em Cenario. Reserve o poço inteiro. O destino deve ficar acima do embarque. Discovery Size define descoberta e checkpoint. Interaction Size define embarque. O elevador e a porta são cenas reutilizáveis, com um par ativo nesta fase.
- Em Zonas, mova e redimensione os marcadores para ajustar títulos e dicas. A primeira zona que contém Lyria tem prioridade. Prisioneiro marca a conversa.
- Ao ampliar o mapa, confira Limites, a Camera2D em area/Hero.tscn e Fall Limit na raiz. Preserve os nomes dos contêineres e dos nós principais referenciados em scripts/prison_cell.gd. Edite a árvore Local antes de executar.
