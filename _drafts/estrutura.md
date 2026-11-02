# Proposta de estrutura

Esta estrutura é provisória. Vinicius aplicou a proposta para avançar e pretende revê-la mais adiante.

Os capítulos antigos foram escritos como posts independentes, e cada um reensina a base para quem chegou direto nele. Em livro, o leitor já viu essa base. A proposta dá a cada conceito um único capítulo dono: os demais capítulos usam o conceito sem explicá-lo de novo.

## O que se repete hoje

- Os capítulos 1 a 4 compartilham parágrafos idênticos: a lista da gramática (dados, `aes()`, `geom`), a definição de elemento estético e a explicação de `labs()`.
- As seções de instalação, gramática, estética, `labs()` e resumo ocupam, de forma aproximada, de 28% a 68% das linhas de cada um desses capítulos, conforme medição por títulos de seção.
- Cor, transparência e rótulos reaparecem como seções próprias nos quatro capítulos, com a mesma explicação.
- Os capítulos 8, 10 e 11 têm roteiros de refinamento com eixos, cores, tema e títulos, assuntos que já pertencem aos capítulos 6 e 7.
- Os capítulos 5 a 11 usam `pivot_longer()` e `fct_*()` onde precisam, e o livro ainda não tem um lugar único que os explique.

## Dono de cada conceito

| Capítulo | Pergunta do capítulo | Conceitos novos | Sai do texto antigo |
|---|---|---|---|
| Dispersão (piloto) | Renda explica carros por família? | Gramática, `aes()`, fixar ou mapear, cor, `alpha`, tamanho, formato, `labs()`, `geom_smooth()` | Nada, é a referência |
| Colunas | A definir com os dados | `stat`, `geom_bar()` e `geom_col()`, `position`, ordenar categorias, coluna horizontal | Instalação, gramática, cor, `alpha`, `labs()` |
| Histograma | A definir com os dados | Distribuição, `bins` e `binwidth`, `after_stat()`, densidade | Instalação, gramática, cor, transparência, `labs()` |
| Linhas | A definir com os dados | `group`, formato longo com `pivot_longer()`, `linewidth`, `linetype`, degraus, eixo a partir do zero | Instalação, gramática, cor, `alpha`, `labs()` |
| Facets | A definir com os dados | Pequenos múltiplos, `facet_wrap()`, `facet_grid()`, escalas livres | Exemplos que repetem o mesmo ponto |
| Escalas | A definir com os dados | Eixos, limites, transformações, rótulos, datas | Cores, que ganham capítulo próprio |
| Cores | A definir com os dados | Paletas discretas, contínuas e divergentes, legendas | Escalas de eixo |
| Destaques | A definir com os dados | Linhas de referência, retângulos, texto e anotação | Exemplos finais em excesso |
| Tipografia e temas | A definir com os dados | Fontes, `theme()`, `ink`, `paper`, `accent`, tema próprio | Reproduções da Folha e do FT, que vão para Gráficos detalhados |
| Funções de gráficos | Como evitar repetir código? | Funções com `ggplot2`, `ekioplot` como exemplo | Novo |
| Lollipop | A definir com os dados | Segmentos, dumbbell, ordenação em dados longos | Roteiro de eixos, cores e tema |
| Áreas | A definir com os dados | Empilhamento, ordem dos grupos, participação | Exemplo simulado e roteiro de eixos, cores e tema |
| Calor | A definir com os dados | `geom_tile()`, discretizar variável contínua, escala divergente | Roteiro passo a passo de eixos, cores e tema |
| Mapas 1 e 2 | A definir com os dados | Pontos, `sf`, coropléticos, classes | Introdução interativa |
| Receitas | Como fazer este gráfico? | Código curto, à mão e com `ekio_*` | Nada, cresce a partir do post |
| Gráficos detalhados | Como chegar a um gráfico de publicação? | Inflação, waffle, Folha e FT | Novo |

## Ordem proposta

Fundamentos passa a ter Dispersão, Colunas, Histograma, Linhas e Facets. Os facets sobem porque são uma ideia básica e os capítulos seguintes podem usá-los.

Comunicação passa a ter Escalas, Cores, Destaques, Tipografia e temas e Funções de gráficos. Escalas vêm antes de Destaques porque os exemplos de destaque já ajustam eixos. Indo além fica com Lollipop, Áreas e Calor.

## Regras para cada capítulo

- Abre com o gráfico final e uma pergunta sobre os dados.
- Ensina só os conceitos da sua linha na tabela e aponta para o capítulo dono dos outros.
- Refina um gráfico por vez e mostra só o trecho de código que mudou. O código completo aparece no fechamento.
- Termina em exercícios, sem resumo nem lista de posts relacionados.
- A instalação de pacotes fica só em `primeiros-passos.qmd`.
