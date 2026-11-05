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
| Comunicação | Cores | Paletas discretas, contínuas e divergentes, cinza para contexto, legenda ou rótulo direto |
| Comunicação | Texto e anotação | Títulos que afirmam o resultado, `geom_text()`, rótulos sem sobreposição, linhas e faixas de referência |
| Comunicação | Tipografia e temas | Fontes, hierarquia do texto, `theme()` e `theme_sub_*()`, `ink`, `paper`, `accent` |
| Comunicação | Tamanhos e medidas | `base_size`, pontos e milímetros, `linewidth`, margens, dimensões em `ggsave()` |
| Comunicação | Pequenos múltiplos e composição | `facet_wrap()`, `facet_grid()`, escalas livres, `patchwork`, legendas e títulos compartilhados |
| Outros gráficos | Lollipop e dumbbell | Segmentos e ordenação em dados longos |
| Outros gráficos | Áreas e participação | Empilhamento, ordem dos grupos, quando não empilhar |
| Outros gráficos | Calor | `geom_tile()`, discretizar variável contínua |
| Mapas | Pontos e coropléticos | `sf`, classes, zoom e rótulos em mapas |
| Gráficos detalhados | Inflação, waffle, PIB mundial, média do deslocamento e Porto Alegre | Todas as decisões de um gráfico complexo, inclusive as que falharam |
| Produção | Tema próprio e funções de gráficos | Reaproveitar um estilo, com `ekioplot` como exemplo |
| Apêndice | Receitas | Código curto para copiar, à mão e com `ekio_*` |

Fundamentos cobre os quatro gráficos que resolvem a maior parte do trabalho. A ordem segue, de forma aproximada, a frequência de uso.

## Regras para cada capítulo

- Abre com o gráfico final, já polido, e uma pergunta sobre os dados.
- Parte do gráfico padrão e resolve um problema por vez, explicando por que a mudança melhora o gráfico. Mostra só o trecho de código que mudou, e o código completo aparece no fechamento.
- Inclui um detalhe quando a falta dele prejudica o gráfico do capítulo, sem listar recursos do pacote.
- Traz os princípios de visualização onde eles justificam uma mudança.
- Detalhes próprios de uma forma ficam no capítulo dela. A regra geral fica em Comunicação, e o outro capítulo só aponta para ela.
- Mostra a manipulação de dados sem ensiná-la e remete a R for Data Science.
- Termina em exercícios, sem resumo nem lista de posts relacionados.
