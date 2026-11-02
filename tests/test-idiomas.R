# Run with: Rscript -e 'testthat::test_file("tests/test-idiomas.R")'

library(testthat)

source(here::here("tests", "idiomas.R"))

rules_in <- function(code, ...) {
  return(check_code(code, ...)$rule)
}

# Current arguments ------------------------------------------------------------

test_that("old arguments are found inside the right function", {
  expect_match(rules_in("geom_line(size = 1)"), "linewidth")
  expect_match(rules_in("geom_col(size = 1)"), "linewidth")
  expect_match(rules_in("element_line(size = 1)"), "linewidth")
  expect_match(rules_in("element_rect(size = 1)"), "linewidth")
  expect_match(rules_in("scale_x_continuous(trans = 'log10')"), "transform")
  expect_match(rules_in("sec_axis(trans = ~ .x)"), "transform")
  expect_match(rules_in("geom_sf(lwd = 1)"), "linewidth")
  expect_match(rules_in("guide_legend(title.position = 'top')"), "guide")
  expect_match(rules_in("guide_legend(label.position = 'left')"), "guide")
  expect_match(rules_in("guide_colourbar(barwidth = 10)"), "guide")
  expect_match(rules_in("theme(legend.title.align = 0.5)"), "hjust")
  expect_match(rules_in("geom_label(label.size = 1)"), "linewidth")
  expect_match(rules_in("geom_violin(draw_quantiles = 0.5)"), "quantile")
  expect_match(rules_in("stat_summary(fun.y = mean)"), "fun")
  expect_match(rules_in("facet_wrap(~x, switch = 'x')"), "strip.position")
})

test_that("current arguments pass", {
  expect_length(rules_in("geom_line(linewidth = 1)"), 0)
  expect_length(rules_in("geom_point(size = 1)"), 0)
  expect_length(rules_in("geom_text(size = 3)"), 0)
  expect_length(rules_in("element_text(size = 12)"), 0)
  expect_length(rules_in("scale_x_continuous(transform = 'log10')"), 0)
  expect_length(
    rules_in("guide_legend(theme = theme(legend.title.position = 'top'))"),
    0
  )
  expect_length(rules_in("guide_legend(override.aes = list(size = 3))"), 0)
  expect_length(
    rules_in(
      "theme(legend.position = 'inside', legend.position.inside = c(0.1, 0.9))"
    ),
    0
  )
  expect_length(rules_in("theme(legend.position = 'bottom')"), 0)
  expect_length(rules_in("margin(10, 10, 10, 10)"), 0)
  expect_length(rules_in("margin_auto(10)"), 0)
  expect_length(rules_in("guides(colour = 'none')"), 0)
})

test_that("the check reads calls across lines, pipes and namespaces", {
  multiline <- "geom_line(\n  aes(x, y),\n  colour = 'red',\n  size = 1\n)"
  expect_match(rules_in(multiline), "linewidth")
  expect_equal(check_code(multiline)$line, 4)
  expect_match(rules_in("ggplot2::geom_line(size = 1)"), "linewidth")
  expect_match(rules_in("dados |> scale_x_log10(trans = 'log2')"), "transform")
  expect_match(
    rules_in("p + theme(\n  axis.line = element_line(\n    size = 1\n  )\n)"),
    "linewidth"
  )
})

test_that("size mapped in aes() is flagged only inside a line geom", {
  expect_match(rules_in("geom_line(aes(size = x))"), "linewidth")
  expect_length(rules_in("geom_point(aes(size = x))"), 0)
  expect_length(rules_in("ggplot(d, aes(size = x))"), 0)
})

test_that("old values are found", {
  expect_match(
    rules_in("theme(legend.position = c(0.1, 0.9))"),
    "legend.position.inside"
  )
  expect_match(rules_in("guides(colour = FALSE)"), "none")
  expect_match(rules_in("margin(rep(10, 4))"), "margin_auto")
  expect_match(rules_in("margin(c(1, 2, 3, 4))"), "margin_auto")
})

test_that("old and superseded functions are found", {
  for (old in c(
    "aes_string('x')",
    "aes_(quote(x))",
    "qplot(x)",
    "coord_flip()",
    "coord_trans()",
    "geom_errorbarh()",
    "borders()",
    "is.ggplot(p)",
    "theme_set(theme_bw())",
    "theme_update(a = 1)",
    "last_plot()",
    "aes(y = stat(count))"
  )) {
    expect_length(rules_in(old), 1)
  }
  expect_match(rules_in("aes(y = ..count..)"), "after_stat")
  expect_length(rules_in("aes(y = after_stat(count))"), 0)
  expect_length(rules_in("set_theme(theme_bw())"), 0)
  expect_length(rules_in("coord_transform()"), 0)
  expect_length(rules_in("theme_bw() %+replace% theme()"), 0)
})

# Tidyverse --------------------------------------------------------------------

test_that("base R and old tidyverse are found", {
  for (old in c(
    "x %>% f()",
    "gather(d, a, b)",
    "spread(d, a, b)",
    "melt(d)",
    "reshape2::cast(d)",
    "library(reshape2)",
    "subset(d, a)",
    "with(d, a)",
    "ifelse(a, b, c)",
    "merge(a, b)",
    "aggregate(a, b)",
    "tapply(a, b, c)",
    "sapply(a, f)",
    "lapply(a, f)",
    "data.frame(a = 1)",
    "expand.grid(a, b)",
    "d$a <- 1",
    "d[1, 2] <- 3",
    "d[['a']] = 1"
  )) {
    expect_length(rules_in(old), 1)
  }
  expect_length(rules_in("d <- mutate(d, a = if_else(b, 1, 2))"), 0)
  expect_length(rules_in("x <- d$a"), 0)
})

# Data -------------------------------------------------------------------------

test_that("downloads are flagged only in executed chunks", {
  for (call in c(
    "geobr::read_state(2010)",
    "read_municipality(3550308)",
    "censobr::read_tracts(2010)",
    "get_series(1402)",
    "read_csv('https://x.org/a.csv')",
    "download.file(u, f)"
  )) {
    expect_match(rules_in(call), "download")
    expect_length(rules_in(call, evaluated = FALSE), 0)
  }
  expect_length(rules_in("library(geobr)"), 0)
  expect_length(rules_in("readr::read_rds(here::here('a.rds'))"), 0)
})

test_that("code rules still apply to chunks that do not run", {
  expect_match(rules_in("geom_line(size = 1)", evaluated = FALSE), "linewidth")
})

# Chunks -----------------------------------------------------------------------

test_that("only R chunks are read, with file line numbers", {
  lines <- c(
    "# Título",
    "A prosa cita geom_line(size = 1).",
    "```{r}",
    "#| label: a",
    "geom_line(size = 1)",
    "```",
    "```bash",
    "qplot(x)",
    "```",
    "```{r, eval = FALSE}",
    "geobr::read_state(2010)",
    "```",
    "```{r}",
    "#| eval: false",
    "geobr::read_state(2010)",
    "```",
    "```{r}",
    "geobr::read_state(2010)",
    "```"
  )
  found <- check_lines(lines)
  expect_equal(found$line, c(5, 18))
  expect_match(found$rule, "linewidth", all = FALSE)
  expect_match(found$rule, "download", all = FALSE)
})

test_that("a chunk that does not parse is reported at its start", {
  found <- check_lines(c("texto", "```{r}", "geom_line(", "```"))
  expect_equal(found$line, 3)
  expect_match(found$rule, "parse")
})

test_that("an empty chunk and a file without code pass", {
  expect_equal(nrow(check_lines(c("```{r}", "```"))), 0)
  expect_equal(nrow(check_lines(c("# Título", "Texto."))), 0)
  expect_equal(nrow(check_lines(c("```{r}", "#| include: false", "```"))), 0)
})
