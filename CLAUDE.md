# Livro de ggplot2

Livro Quarto em português, publicado em academy.ekio.io/livros/ggplot2/ por um proxy no `netlify.toml` do `ekio-academy`. O plano editorial está em `_drafts/plano.md`.

## Regras do livro

- Público: iniciantes e intermediários em R que não sabem fazer bons gráficos.
- Toda manipulação de dados usa tidyverse, sem base R. O código ensinado usa `|>`.
- Os dados vêm do pacote `dadosgg` (repositório irmão) ou, quando são pesados, de um cache no livro. Nesse caso, o capítulo mostra a chamada real com `eval: false`, um chunk oculto usa `readr::read_rds()` em `dados-cache/`, e a mesma chamada entra em `_drafts/atualizar-cache.R`. Nada de download durante o render.
- `ekioplot` aparece só em tipografia e temas, funções de gráficos e receitas.
- O livro exige ggplot2 >= 4.0.0. O `.Rprofile` faz o render falhar em versão antiga e em qualquer chamada obsoleta. `tests/checar-idiomas.R` lê a árvore de sintaxe de todos os chunks, inclusive os com `eval: false`. Quando uma versão nova renomear algo, acrescente a regra em `tests/idiomas.R`.
- Prosa segue a skill `escrever-bem`. Gráficos passam pela skill `revisar-grafico`.

## Comandos

```bash
quarto preview
quarto render
quarto render fundamentos/dispersao.qmd
Rscript tests/checar-idiomas.R
Rscript -e 'testthat::test_dir("tests")'
Rscript _drafts/atualizar-cache.R
```

O Netlify não roda R, então `_freeze/` vai para o git.
