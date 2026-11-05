# Gráficos profissionais com ggplot2

Este repositório guarda o livro de ggplot2 da EKIO Academy, em português, para quem já programa em R e quer chegar a gráficos prontos para o trabalho.

**Em desenvolvimento.** Só o capítulo de colunas segue a estrutura nova, descrita em `_drafts/estrutura.md`. O capítulo de dispersão ainda será reescrito, e os demais são esboços.

## Como renderizar

O livro usa o `ggplot2` 4.0.1 ou mais recente e os dados do pacote [`dadosgg`](https://github.com/viniciusoike/dadosgg).

```bash
quarto preview
```

## Verificações

```bash
Rscript tests/checar-idiomas.R
Rscript -e 'testthat::test_dir("tests")'
```

## Licença

O texto usa a licença CC BY-NC-SA 4.0 (`LICENSE`), e o código usa a licença MIT (`LICENSE-CODE`).
