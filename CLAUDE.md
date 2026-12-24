# Livro de ggplot2

Livro Quarto em português. O rascunho está publicado em livro-ggplot2.netlify.app, fora dos buscadores. No lançamento, ele passa a ser servido em academy.ekio.io/livros/ggplot2/ por um proxy no `netlify.toml` do `ekioacademy`, que ainda não existe. Até lá, o `site-url` do `_quarto.yml` aponta para o Netlify, e no lançamento ele volta para o endereço da Academy. O plano editorial está em `_drafts/plano.md`. A situação dos capítulos e o ciclo de escrita e revisão estão em `_drafts/roteiro.md`. A pasta `_drafts/` fica só na máquina local, fora do git, porque o repositório é público.

## Regras do livro

- Público: quem já programa em R e já fez gráficos básicos no `ggplot2`, mas tem dificuldade para chegar a gráficos prontos para o trabalho.
- O livro ensina as decisões e os detalhes que transformam um gráfico padrão em um gráfico pronto. A estrutura e as regras de cada capítulo estão em `_drafts/estrutura.md`.
- O livro não cobre extensões do `ggplot2` (`ggproto`, novos `geom` e `stat`).
- Toda manipulação de dados usa tidyverse, sem base R. O código aparece completo, mas o livro não ensina manipulação e remete a R for Data Science. O código usa `|>`.
- Os dados vêm do pacote `dadosgg` (repositório irmão) ou, quando são pesados, de um cache no livro. Nesse caso, o capítulo mostra a chamada real com `eval: false`, um chunk oculto usa `readr::read_rds()` em `dados-cache/`, e a mesma chamada entra em `scripts/atualizar-cache.R`. Nada de download durante o render.
- `ekioplot` aparece só em tema próprio, funções de gráficos e receitas.
- O livro exige ggplot2 >= 4.0.1 e é testado na 4.0.3. O código usa `theme_sub_*()` para os ajustes de cada parte do gráfico, e `theme()` fica para o que não tem subtema, como `text`, `geom` e paletas. Títulos ficam em `labs()`. O `.Rprofile` faz o render falhar em versão antiga e em qualquer chamada obsoleta. `tests/checar-idiomas.R` lê a árvore de sintaxe de todos os chunks, inclusive os com `eval: false`. O livro também exige dplyr >= 1.2, e o checador cobre os idiomas de dplyr, tidyr e purrr. Quando uma versão nova renomear algo, acrescente a regra em `tests/idiomas.R`. Antes de escrever código R, leia a skill `idiomas-r`, que resume esses idiomas.
- O `renv.lock` fixa as versões dos pacotes. `dadosgg` vem do GitHub (`viniciusoike/dadosgg`). Depois de atualizar o `dadosgg`, rode `renv::update("dadosgg")` e `renv::snapshot()`. Pacotes que o renv não acha no código, como o `ragg` do `_quarto.yml`, ficam em `_dependencies.R`. No macOS, o binário do `stringi` no CRAN traz o ICU 71 e derruba o R ao formatar datas, como em `label_date(locale = "pt")`. Instale-o da fonte com `renv::install("stringi", type = "source", rebuild = TRUE)`, porque sem `rebuild` o renv pode reaproveitar o binário do cache.
- As fontes dos gráficos ficam em `fontes/`, com as suas licenças, e um chunk oculto as carrega com `systemfonts::add_fonts()`. Assim o render não depende das fontes instaladas na máquina. O capítulo mostra ao leitor `systemfonts::require_font()` com `eval: false`.
- Dentro de um `panel-tabset`, um filtro (`assets/filters/figura-antes-do-codigo.lua`) põe a figura antes do código, para que ela fique no mesmo lugar quando o leitor troca de aba.
- Prosa segue a skill `escrever-bem`. Gráficos passam pela skill `revisar-grafico`.

## Comandos

```bash
quarto preview
quarto render
quarto render fundamentos/colunas.qmd
Rscript tests/checar-idiomas.R
Rscript -e 'testthat::test_dir("tests")'
Rscript scripts/atualizar-cache.R
Rscript -e 'renv::restore()'
```

O Netlify não roda R, então `_freeze/` vai para o git.
