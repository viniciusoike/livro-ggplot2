# Gráficos profissionais com ggplot2

Este repositório guarda o livro de ggplot2 da EKIO Academy, em português, para quem já programa em R e quer chegar a gráficos prontos para o trabalho.

**Em desenvolvimento.** Os capítulos são publicados à medida que ficam prontos, e os que ainda não foram escritos aparecem no sumário como esboços. Leia o rascunho em [livro-ggplot2.netlify.app](https://livro-ggplot2.netlify.app).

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

O texto usa a licença CC BY-NC-SA 4.0 (`LICENSE`), e o código usa a licença MIT (`LICENSE-CODE`). As fontes em `fontes/` usam a SIL Open Font License 1.1, com o texto de cada licença na mesma pasta.
