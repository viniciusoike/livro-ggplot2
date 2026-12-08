# Estrutura do livro

O livro ensina as decisões e os detalhes que transformam um gráfico padrão em um gráfico pronto. Os capítulos antigos eram posts independentes, acessíveis a iniciantes, e cada um reensinava a base. Aqui, o leitor já programa em R e já fez gráficos básicos, e cada conceito tem um único capítulo dono.

## Sumário

| Parte | Capítulo | Conceitos que o capítulo é dono |
|---|---|---|
| Início | Prefácio | Público, o que o livro assume, instalação, relação com R4DS, Wickham e Wilke |
| Início | Do padrão ao gráfico pronto | Um gráfico melhorado do início ao fim e revisão curta da gramática |
| Fundamentos | Colunas | Ordem, largura, base no zero, expansão do eixo, rótulos diretos, destaque, grupos com `position` |
| Fundamentos | Linhas | `group`, `linewidth`, `linetype`, degraus, rótulos no fim da linha, eixo fora do zero |
| Fundamentos | Dispersão | Sobreposição, tamanho e formato dos pontos, tendência, rótulo de pontos selecionados |
| Fundamentos | Distribuições | `bins` e `binwidth`, `after_stat()`, densidade, boxplot, comparar grupos |
| Comunicação | Escalas | Quebras, limites, `expansion()`, transformações, datas, números em formato brasileiro |
| Comunicação | Cores | Paletas qualitativas, sequenciais e divergentes, centro e limites da escala divergente, `oob`, cinza para contexto, legenda ou rótulo direto, daltonismo |
| Comunicação | Texto e anotação | Títulos que afirmam o resultado, `geom_text()`, rótulos sem sobreposição, linhas e faixas de referência |
| Comunicação | Tipografia e temas | Fontes, hierarquia do texto, elementos do tema em detalhe, `theme()` e `theme_sub_*()`, herança, `ink`, `paper`, `accent`, personalização de um gráfico |
| Comunicação | Tamanhos e medidas | `base_size`, pontos e milímetros, `linewidth`, margens, dimensões em `ggsave()` |
| Comunicação | Pequenos múltiplos e composição | `facet_wrap()`, `facet_grid()`, escalas livres, `patchwork`, legendas e títulos compartilhados |
| Outros gráficos | Lollipop e dumbbell | Segmentos e ordenação em dados longos |
| Outros gráficos | Áreas e participação | Empilhamento, ordem dos grupos, quando não empilhar |
| Outros gráficos | Calor | `geom_tile()` em detalhe (bordas, ordem, faixas), discretizar variável contínua. Cores já usa um mapa de calor divergente com o IPCA por grupo, então Calor usa outros dados |
| Mapas | Pontos e coropléticos | `sf`, classes, zoom e rótulos em mapas |
| Gráficos detalhados | Inflação, waffle, PIB mundial, média do deslocamento e Porto Alegre | Todas as decisões de um gráfico complexo, inclusive as que falharam |
| Produção | Tema próprio e funções de gráficos | O tema como ativo reutilizável, como construí-lo e mantê-lo, funções de gráficos, com `ekioplot` como exemplo |
| Apêndice | Receitas | Código curto para copiar, à mão e com `ekio_*` |

Fundamentos cobre os quatro gráficos que resolvem a maior parte do trabalho. A ordem segue, de forma aproximada, a frequência de uso.

## Regras para cada capítulo

- Abre com o gráfico final, já polido, e uma pergunta sobre os dados.
- Parte do gráfico padrão e resolve um problema por vez, explicando por que a mudança melhora o gráfico. Mostra só o trecho de código que mudou, e o código completo aparece no fechamento.
- Inclui um detalhe quando a falta dele prejudica o gráfico do capítulo, sem listar recursos do pacote.
- Traz os princípios de visualização onde eles justificam uma mudança.
- Detalhes próprios de uma forma ficam no capítulo dela. A regra geral fica em Comunicação, e o outro capítulo só aponta para ela.
- O tema aparece em três níveis. Os capítulos dão pistas, com o ajuste que o gráfico pede e o motivo. Tipografia e temas aprofunda os detalhes e a personalização. Produção transforma o resultado em um ativo reutilizável. Tipografia e temas só antecipa essa ideia.
- Mostra a manipulação de dados sem ensiná-la e remete a R for Data Science.
- Termina em exercícios, sem resumo nem lista de posts relacionados.
