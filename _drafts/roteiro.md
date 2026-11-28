# Roteiro de escrita

Este arquivo diz em que ponto o livro está e como cada capítulo é escrito e revisado. A divisão de conceitos e as regras editoriais de cada capítulo estão em `estrutura.md`, e as decisões gerais e a lista de migração estão em `plano.md`.

## Situação

Atualize esta tabela ao terminar cada capítulo. A coluna "Origem" vem do comentário no início de cada arquivo, e os nomes `.qmd` ficam em `restateinsight/posts/tutorial-ggplot2`.

| Parte | Capítulo | Situação | Origem |
|---|---|---|---|
| Início | Prefácio | Pronto | Novo |
| Início | Do padrão ao gráfico pronto | A escrever | Novo |
| Fundamentos | Colunas, Linhas, Dispersão, Distribuições | Prontos, com revisão completa da parte | Reescritos |
| Comunicação | Escalas | Pronto | `6-scales-labels.qmd` (eixos e datas) |
| Comunicação | Cores | Próximo | `6-scales-labels.qmd` (cores) |
| Comunicação | Texto e anotação | A escrever | `5-grafico-text.qmd` |
| Comunicação | Tipografia e temas | A escrever | `7-themes-fonts.qmd` |
| Comunicação | Tamanhos e medidas | A escrever | Novo |
| Comunicação | Pequenos múltiplos e composição | A escrever | `9-facets.qmd`, e `patchwork` é novo |
| Outros gráficos | Lollipop e dumbbell | A escrever | `8-lollipop.qmd` |
| Outros gráficos | Áreas e participação | A escrever | `10-grafico-de-area.qmd` |
| Outros gráficos | Calor | A escrever | `11-grafico-calor.qmd` |
| Mapas | Pontos, Coropléticos | A escrever | `12-1-mapas.qmd`, `12-2-mapas.qmd` |
| Gráficos detalhados | Cinco estudos de caso | A escrever | Scripts listados em `plano.md` |
| Produção | Tema próprio, Funções de gráficos | A escrever | Novo |
| Apêndice | Receitas | A escrever | `15-recipes.qmd` |

## Ordem de trabalho

Seguimos a ordem do sumário, parte por parte, e cada parte termina em uma revisão completa. O capítulo "Do padrão ao gráfico pronto" fica para depois de Comunicação, porque resume decisões que essa parte ensina.

Em Comunicação, a ordem é esta:

1. Escalas e Cores, em sequência e cada um no seu branch. Os dois vêm do mesmo post e usam as mesmas funções `scale_*()`, então escrevê-los juntos mantém a fronteira entre eles.
2. Texto e anotação.
3. Tipografia e temas. Ele aprofunda o que os capítulos anteriores pedem ao tema, por isso vem depois deles. Escrevê-lo antes não libera nada, porque Cores e Texto mantêm as cores explícitas de qualquer forma.
4. Tamanhos e medidas, e depois Pequenos múltiplos e composição.
5. Revisão completa da parte, e depois "Do padrão ao gráfico pronto".

## O que Fundamentos já prometeu

Os capítulos prontos apontam para capítulos futuros. Cada um destes precisa cumprir o que foi prometido, e a revisão do capítulo confere esta lista.

| Capítulo | Promessa | Onde |
|---|---|---|
| Escalas | Expansão em geral | `colunas.qmd:138` |
| Escalas | Vírgula brasileira e formato dos números | `colunas.qmd:158`, `dispersao.qmd:290` |
| Escalas | Eixos de datas | `linhas.qmd:250` |
| Cores | O cinza como contexto | `colunas.qmd:179` |
| Texto e anotação | Rótulos em outros casos e rótulos que se afastam sozinhos | `dispersao.qmd:268`, `linhas.qmd:273` |
| Tipografia e temas | Elementos do tema, com a herança de `theme_sub_*()` | `colunas.qmd:202` |
| Tamanhos e medidas | Unidades de `size` e de `linewidth` | `colunas.qmd:156`, `linhas.qmd:192` |
| Pequenos múltiplos e composição | Muitos grupos em pequenos múltiplos | `distribuicoes.qmd:222` |
| Lollipop e dumbbell | Alternativa às colunas longe do zero | `colunas.qmd:136` |

Os números de linha mudam com as edições, então confira com `grep -n '@sec-' fundamentos/*.qmd`.

## Ciclo de cada capítulo

Cada capítulo passa por seis etapas. Trabalhe em um branch próprio, criado a partir de `main`.

### 1. Preparar

- Leia `estrutura.md`, para saber de quais conceitos o capítulo é dono, e a linha do capítulo em "O que Fundamentos já prometeu".
- Leia `fundamentos/colunas.qmd`, que serve de modelo.
- Use o post de origem como fonte de exemplos. A maior parte do texto é nova, e os pontos do capítulo em `plano.md` entram na escrita.
- Rode o checador no post, com `Rscript tests/checar-idiomas.R <pasta> --sem-convencoes`, para ver o que está obsoleto.

### 2. Conseguir os dados

- Escolha dados reais, de preferência brasileiros, que deem uma pergunta clara e um resultado que o gráfico possa afirmar.
- Uma base nova entra no `dadosgg` com teste primeiro, script em `data-raw/`, fonte documentada e permissão clara de redistribuição. Depois, confirme a instalação a partir de um clone limpo.
- Dados pesados ou com função de download ficam em cache no livro, como descreve o `CLAUDE.md`.
- Bases novas exigem também atualizar a tabela de dados em `plano.md`, e pacotes novos exigem atualizar a lista de instalação em `index.qmd`.

### 3. Escrever

- Abra com o gráfico final, em chunk com `echo: false`, e com a pergunta sobre os dados. Termine em exercícios.
- Parta do gráfico padrão e resolva um problema por vez, mostrando só o código que mudou. A seção "Juntando tudo" repete o código do gráfico final com `ref.label` e `eval: false`.
- Dê `fig-alt` a toda figura e `fig-cap` às figuras citadas no texto. Quando uma comparação serve só para ilustrar, esconda o código com `echo: false`.
- Siga as convenções de código do `CLAUDE.md`, com `theme_sub_*()` para os ajustes de cada parte, títulos em `labs()` e `size.unit = "pt"` em `geom_text()`. A exceção é o `ggrepel`, que ignora `size.unit` e usa `size = 10 / .pt`.
- Mantenha as cores explícitas até Tipografia e temas ensinar `ink`, `accent` e `from_theme()`.
- Aplique a skill `escrever-bem` à prosa e a skill `revisar-grafico` a cada gráfico final, olhando a imagem renderizada.

### 4. Verificar

Rode tudo com o locale em UTF-8. O `.Rprofile` interrompe R fora dele.

```bash
export LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
air format --check fundamentos/*.qmd tests/*.R   # troque pela pasta do capítulo
Rscript tests/checar-idiomas.R
Rscript -e 'testthat::test_dir("tests")'
quarto render <capitulo>.qmd
```

Três conferências não são automáticas.

- **Avisos.** O `_quarto.yml` esconde avisos da página. Copie o repositório para uma pasta temporária, troque `warning: false` por `warning: true` nessa cópia, apague `_freeze/` e renderize. Procure `cell-output-stderr` no HTML e explique cada ocorrência.
- **Números.** Compare cada número da prosa, de `fig-cap` e de `fig-alt` com os dados.
- **Figuras antigas.** Apague de `_freeze/<capitulo>/figure-html/` as imagens de chunks renomeados ou removidos, porque o render não faz isso.

### 5. Revisar e corrigir

Dois revisores leem cada capítulo em paralelo, o GPT 6.2 Sol e o Claude Sonnet 5.5, ambos por `delegate_task` com papel de revisão e com o mesmo pedido. Fazemos uma rodada de revisão e uma rodada de correções.

- **Instruções.** A revisão só lê. Quando precisar executar algo, o revisor trabalha em uma cópia temporária, sem renderizar no repositório. O pedido informa as decisões já tomadas, para que não sejam reabertas.
- **Pontos a conferir.** Pedimos exatidão dos fatos de código e dos números, código que não muda o que afirma, cumprimento das promessas, regras de `estrutura.md`, prosa e os gráficos finais. O revisor diz o que rodou e o que deixou de rodar.
- **Limite de uso.** Sem um dos revisores, Vinicius decide entre esperar ou usar outro, e nós não trocamos de revisor por conta própria.
- **Correções.** Pequenas correções ficam com quem escreveu. Confirme a alegação do revisor antes de corrigir, porque ela também pode estar errada. Nova regra do checador nasce de um teste que falha.
- **Relato.** Diga a Vinicius o que ficou sem correção e o que não passou por nova revisão.

Uma decisão que afeta vários capítulos, ou que depende de gosto, vai para Vinicius antes de qualquer edição.

Ao fim de cada parte, um revisor lê a parte inteira, e fazemos outra rodada de correções. Essa leitura procura repetição entre capítulos, conceito fora do capítulo dono, termos e estilo de gráfico inconsistentes.

### 6. Publicar

- Faça commit e merge só quando Vinicius pedir. O commit leva `_freeze/`, porque o Netlify não roda R.
- O push em `main` publica o rascunho em livro-ggplot2.netlify.app, fora dos buscadores. O endereço academy.ekio.io/livros/ggplot2/ só vai funcionar depois que o proxy entrar no `ekioacademy`, no lançamento. Depois do push, confirme que o deploy terminou e que as páginas alteradas respondem com o conteúdo novo.
- Atualize a tabela de situação deste arquivo.

## Questões em aberto

- **Subtítulo final.** O atual é provisório e deve ficar mais forte.
- **Pesquisa OD.** Falta confirmar se podemos redistribuir. Essa resposta libera a abertura do `dadosgg` e o proxy em `ekioacademy`.
- **Regras para rever no checador.** Argumentos com erro de digitação em `theme_sub_*()` só geram aviso, e `update_theme()` e `replace_theme()` escapam da regra de `theme()`. Tipografia e temas é o momento de decidir o conselho para essas duas funções.
