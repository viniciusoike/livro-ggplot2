# Plano do livro

## Decisões

- Título de trabalho: *Gráficos profissionais com ggplot2: do gráfico padrão ao gráfico pronto*. O subtítulo final deve ser mais forte.
- Público: quem já programa em R e já fez gráficos básicos no `ggplot2`, mas tem dificuldade para chegar a gráficos prontos para o trabalho.
- Proposta: ensinar a fazer ótimos gráficos no `ggplot2`. O livro de Hadley Wickham ensina os recursos do pacote, e o de Claus Wilke ensina os princípios. Este livro liga os dois em código aplicado, com detalhes como tamanho de fonte, espessura de linha e expansão de escala.
- Um detalhe entra no livro quando a falta dele prejudica um gráfico real. O livro não tenta cobrir todos os recursos do pacote nem as extensões com `ggproto`.
- Manipulação de dados: o código usa tidyverse e aparece completo, mas o livro não a ensina e remete a R for Data Science.
- O livro é para ser lido em sequência, e cada conceito tem um único capítulo dono. Os posts do blog (`restateinsight/posts/tutorial-ggplot2`) servem de fonte de exemplos, e a maior parte dos detalhes é texto novo.
- Os dados ficam no pacote `dadosgg`, com fonte documentada e script em `data-raw/`.
- O livro completo fica na EKIO Academy, e o blog aponta para capítulos específicos. Os posts continuam no ar, com um aviso.
- Código compatível com `ggplot2` >= 4.0.1, verificado pelo `.Rprofile` e por `tests/checar-idiomas.R`.

## Publicação

- O `dadosgg` fica público depois de confirmarmos que a Pesquisa OD pode ser redistribuída. Até lá, os dois repositórios ficam privados.
- O `livro-ggplot2` também ficará público. Antes disso, tire `_drafts/` do git e mova `atualizar-cache.R` para fora dessa pasta, porque os testes e o `CLAUDE.md` dependem dele.

## Uso do ekioplot

- `producao/tema-proprio.qmd`: como criar um tema próprio, com `theme_ekio()` como exemplo.
- `producao/funcoes-graficos.qmd`: como escrever funções de gráficos, com as funções do `ekioplot` como exemplo.
- `apendices/receitas.qmd`: compara o gráfico feito à mão com `ekio_barplot()`, `ekio_lineplot()` e similares.

## Dados

Critério: incluir no `dadosgg` apenas bases com permissão clara de redistribuição.

Bases pesadas ou que já têm função de download, como as malhas do `geobr`, ficam em cache no repositório do livro. O capítulo mostra a chamada real com `eval: false`, e um chunk oculto usa `readr::read_rds()` para carregar o arquivo.

| Base | Situação |
|---|---|
| `zonas_od` (Pesquisa OD 2017) | No pacote |
| `energia`, `selic` e `ipca` (Banco Central) | No pacote |
| `ipca_grupos` (IBGE, Sidra) | No pacote |
| Outras séries do Banco Central e do IBGE | A incluir, cobrem destaques, áreas e calor |
| Projeções populacionais (`wpp_brazil.csv`) | A incluir, após confirmar a licença |
| Penn World Table | A incluir, após confirmar a licença |
| Malhas do `geobr` | Cache no livro, fora do pacote |
| FipeZap (estudo do waffle) | Confirmar se podemos redistribuir |
| `sample_imoveis_sp.csv`, `rents_liberdade.csv` | Fora, salvo base de anúncios da Urbit |
| `cem_imoveis.zip` (CEM) | Fora: redistribuição incerta e base trabalhosa |

## Estudos de caso

Confirmados:

- Inflação: `restateinsight/posts/general-posts/2023-09-inflation/plot.R`.
- Waffle de aluguel e venda: `ekio-viz/R/charts/09_cities_beat_inflation.R`.

- PIB mundial: `ekio-viz/R/charts/04_world_wealth.R`.
- Média do deslocamento: `ekio-viz/R/charts/20_misleading_averages.R`.
- Viagens longas em Porto Alegre: `ekio-viz/R/charts/08_long_commutes_poa.R`.

Em dúvida: dias quentes nas capitais (`ekio-viz/R/charts/38_hot_days_capitals.R`), que também pode servir de exemplo no capítulo de calor.

O repositório `ekio-viz` é privado, e Vinicius aceita abrir o código dos casos escolhidos. O capítulo traz o código completo, reescrito para não depender de `R/setup.R`. A licença dos dados ainda precisa ser confirmada em cada caso.

Reproduções de gráficos da imprensa ficam fora do livro e podem virar outro livro ou um post.

## Lista para a migração dos capítulos

Rode `Rscript tests/checar-idiomas.R ~/GitHub/restateinsight/posts/tutorial-ggplot2 --sem-convencoes` para a lista por arquivo e linha, sem as ocorrências de `theme()` que a migração troca de qualquer forma. Os pontos abaixo pedem decisão editorial e não aparecem todos na verificação. A estrutura de cada capítulo segue `_drafts/estrutura.md`.

- `4-grafico-de-linha.qmd:209`: corrigir `linewith` para `linewidth`.
- `6-scales-labels.qmd:405`: trocar `trans` por `transform`.
- `6-scales-labels.qmd:390`: distinguir log natural de log na base 10.
- `6-scales-labels.qmd:605`, `609`, `629`, `632`: ensinar a personalização com `guide_legend(theme = theme_sub_legend(...))`.
- `7-themes-fonts.qmd:724`, `887`: usar `theme_sub_legend(position = "inside", position.inside = ...)`.
- `12-2-mapas.qmd`: trocar `lwd` por `linewidth`.
- `12-4-mapas.qmd:143`, `176`: trocar `..level..` por `after_stat(level)` quando este capítulo entrar no livro.
- `coord_flip()`: trocar os mapeamentos de `x` e `y`, quando equivalente.
- `7-themes-fonts.qmd:880`: `margin(rep(10, 4))` agora avisa e usa só o primeiro valor. Trocar por `margin_auto(10)`.
- `7-themes-fonts.qmd`, chunk 13: o aviso sobre `size` em `element_line()` vem de um tema do `ggthemes`, não do código do capítulo. Como o render falha com obsolescências, escolher um tema que passe.
- `12-3-mapas.qmd:114` e `12-4-mapas.qmd:49`, `76`: `read_municipality(3550308)` passa o código em `year`. Use `code_muni = 3550308`.
- `12-2-mapas.qmd:190`: `geobr::read_state()` falha com o geobr 2.0.1 porque `year` agora é o primeiro argumento e não tem valor padrão. Mostrar `geobr::read_state(2010)` com `eval: false` e carregar a malha do cache oculto. Os erros seguintes do capítulo vêm em cascata.
- `12-2-mapas.qmd`: consultas ao `censobr` falham com arrow (`code_muni == "4314902"` e tipos diferentes em `V003`). Refazer o exemplo com dados estáticos.
- `10-grafico-de-area.qmd:369`: o capítulo estourou o limite de 300 segundos na auditoria. `as.Date("01-03-2011")` tem formato ambíguo e pode explicar a demora, mas isso não foi testado.
- `4-grafico-de-linha.qmd`: a API do Banco Central falhou ao baixar a série 1402 durante a auditoria, mais um motivo para usar dados estáticos.
- Incluir no capítulo de temas os recursos novos: `ink`, `paper` e `accent`, `from_theme()` e paletas definidas no tema.
