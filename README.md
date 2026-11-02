# ggplot2: do básico aos gráficos detalhados

Este repositório guarda o livro de ggplot2 da EKIO Academy, em português, para quem usa R e quer fazer bons gráficos.

**Em desenvolvimento.** Só os capítulos de dispersão e colunas estão escritos, e os demais ainda são esboços. A estrutura em `_drafts/estrutura.md` é provisória e será revista.

## Como renderizar

O livro usa o `ggplot2` 4.0.0 ou mais recente e os dados do pacote [`dadosgg`](https://github.com/viniciusoike/dadosgg).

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
