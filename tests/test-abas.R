# In a tabset, the figure comes before its code, so it stays in the same place
# when the reader changes tabs. Outside a tabset, the code still comes first.
# The render uses the filters listed in _quarto.yml, because the point at which
# Quarto runs a filter decides whether it can still see the tabset.

render_page <- function(lines) {
  folder <- withr::local_tempdir()
  filters <- yaml::read_yaml(here::here("_quarto.yml"))$filters
  filters <- purrr::map(filters, \(x) {
    purrr::modify_at(x, "path", here::here)
  })
  header <- yaml::as.yaml(list(format = "html", filters = filters))
  writeLines(c("---", header, "---", "", lines), file.path(folder, "a.md"))
  withr::with_dir(folder, {
    system2("quarto", c("render", "a.md", "--quiet"), stdout = NULL)
    paste(readLines("a.html"), collapse = "\n")
  })
}

cell <- function(id, output) {
  c(
    "::: {.cell}",
    "```{.r .cell-code}",
    paste0("codigo_", id),
    "```",
    "",
    "::: {.cell-output-display}",
    output,
    ":::",
    ":::",
    ""
  )
}

skip_if(Sys.which("quarto") == "", "quarto não está instalado")

page <- render_page(c(
  cell("solto", "![](solto.png)"),
  "::: {.panel-tabset}",
  "### Aba 1",
  "",
  cell("aba", "![](aba.png)"),
  "### Aba 2",
  "",
  cell("texto", "saida_texto"),
  "### Aba 3",
  "",
  cell("legenda", "![Uma legenda](legenda.png){#fig-legenda}"),
  "### Aba 4",
  "",
  head(cell("par_a", "![](par_a.png)"), -2),
  tail(cell("par_b", "![](par_b.png)"), -1),
  ":::"
))

position <- function(pattern) {
  place <- regexpr(pattern, page, fixed = TRUE)[1]
  expect_gt(place, 0)
  place
}

test_that("the figure comes before the code inside a tabset", {
  expect_lt(position("aba.png"), position("codigo_aba"))
})

test_that("the code comes before the figure outside a tabset", {
  expect_lt(position("codigo_solto"), position("solto.png"))
})

test_that("printed output stays after its code inside a tabset", {
  expect_lt(position("codigo_texto"), position("saida_texto"))
})

test_that("a figure with a caption also comes before its code", {
  expect_lt(position("legenda.png"), position("codigo_legenda"))
  expect_lt(position("Uma legenda"), position("codigo_legenda"))
})

test_that("a cell with two figures keeps each one after its own code", {
  expect_lt(position("codigo_par_a"), position("par_a.png"))
  expect_lt(position("par_a.png"), position("codigo_par_b"))
  expect_lt(position("codigo_par_b"), position("par_b.png"))
})
