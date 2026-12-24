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
  expect_match(rules_in("theme_sub_legend(title.align = 0.5)"), "hjust")
  expect_match(rules_in("theme_sub_legend(text.align = 0.5)"), "hjust")
  expect_match(rules_in("geom_label(label.size = 1)"), "linewidth")
  expect_match(rules_in("geom_violin(draw_quantiles = 0.5)"), "quantile")
  expect_match(rules_in("stat_summary(fun.y = mean)"), "fun")
  expect_match(rules_in("facet_wrap(~x, switch = 'x')"), "strip.position")
  expect_match(rules_in("facet_wrap(~x, as.table = FALSE)"), "dir")
  expect_match(rules_in("coord_radial(direction = -1)"), "reverse")
  expect_match(rules_in("scale_colour_continuous(type = 'viridis')"), "palette")
  expect_match(rules_in("scale_fill_discrete(type = c('red'))"), "palette")
  expect_match(
    rules_in("options(ggplot2.discrete.colour = c('red'))"),
    "palette"
  )
})

test_that("type and palette options are flagged only where palette replaces them", {
  expect_match(rules_in("scale_color_continuous(type = 'viridis')"), "palette")
  expect_match(rules_in("scale_fill_binned(type = 'viridis')"), "palette")
  expect_match(
    rules_in("options(ggplot2.continuous.fill = 'viridis')"),
    "palette"
  )
  expect_length(rules_in("scale_colour_brewer(type = 'qual')"), 0)
  expect_length(rules_in("options(ggplot2.ordinal.colour = 'viridis')"), 0)
  expect_length(rules_in("facet_grid(a ~ b, as.table = FALSE)"), 0)
  expect_match(rules_in("guide_legend(keywidth = 1)"), "guide")
})

test_that("as.table advice names the replacement of each value", {
  advice <- rules_in("facet_wrap(~x, as.table = TRUE)")
  expect_match(advice, "\"lt\"", fixed = TRUE)
  expect_match(advice, "\"lb\"", fixed = TRUE)
  expect_match(advice, "\"tl\"", fixed = TRUE)
})

test_that("fatten points to the replacement of each geom", {
  expect_match(rules_in("geom_boxplot(fatten = 2)"), "median.linewidth")
  expect_match(rules_in("geom_crossbar(fatten = 2)"), "middle.linewidth")
  expect_match(rules_in("geom_pointrange(fatten = 2)"), "size")
})

test_that("current arguments pass", {
  expect_length(rules_in("geom_line(linewidth = 1)"), 0)
  expect_length(rules_in("geom_point(size = 1)"), 0)
  expect_length(rules_in("geom_text(size = 3)"), 0)
  expect_length(rules_in("element_text(size = 12)"), 0)
  expect_length(rules_in("scale_x_continuous(transform = 'log10')"), 0)
  expect_length(
    rules_in(
      "guide_legend(theme = theme_sub_legend(title.position = 'top'))"
    ),
    0
  )
  expect_length(rules_in("guide_legend(override.aes = list(size = 3))"), 0)
  expect_length(
    rules_in(
      "theme_sub_legend(position = 'inside', position.inside = c(0.1, 0.9))"
    ),
    0
  )
  expect_length(rules_in("theme_sub_legend(position = 'bottom')"), 0)
  expect_length(rules_in("scale_colour_continuous(palette = 'viridis')"), 0)
  expect_length(rules_in("facet_wrap(~x, dir = 'lt')"), 0)
  expect_length(rules_in("coord_radial(reverse = 'theta')"), 0)
  expect_length(rules_in("geom_boxplot(median.linewidth = 1)"), 0)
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
    rules_in(
      "p + theme_sub_axis(\n  line = element_line(\n    size = 1\n  )\n)"
    ),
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
    rules_in("theme_sub_legend(position = c(0.1, 0.9))"),
    "position.inside"
  )
  expect_match(rules_in("guides(colour = FALSE)"), "none")
  expect_match(rules_in("margin(rep(10, 4))"), "margin_auto")
  expect_match(rules_in("margin(c(1, 2, 3, 4))"), "margin_auto")
})

test_that("size in points divided by .pt is found in native text geoms", {
  expect_match(rules_in("geom_text(size = 10 / .pt)"), "size.unit")
  expect_match(rules_in("geom_label(size = 10 / .pt)"), "size.unit")
  expect_match(rules_in("annotate('text', size = 10 / .pt)"), "size.unit")
  expect_match(
    rules_in("annotate(geom = 'label', size = 10 / .pt)"),
    "size.unit"
  )
  expect_length(rules_in("geom_text(size = x.pt)"), 0)
  expect_length(rules_in("annotate('point', size = 10 / .pt)"), 0)
  expect_length(rules_in("annotate('segment', size = 10 / .pt)"), 0)
  expect_length(rules_in("geom_text(size = 10, size.unit = 'pt')"), 0)
  expect_length(rules_in("ggrepel::geom_text_repel(size = 10 / .pt)"), 0)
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
    "layer_grob(p)",
    "layer_scales(p)",
    "expand_limits(y = 0)",
    "coord_polar()",
    "coord_map()",
    "annotation_logticks()",
    "xlab('a')",
    "ylab('a')",
    "ggtitle('a')",
    "aes(y = stat(count))"
  )) {
    expect_length(rules_in(old), 1)
  }
  expect_match(rules_in("aes(y = ..count..)"), "after_stat")
  expect_length(rules_in("aes(y = after_stat(count))"), 0)
  expect_length(rules_in("set_theme(theme_bw())"), 0)
  expect_length(rules_in("coord_transform()"), 0)
  expect_length(rules_in("get_layer_grob(p)"), 0)
  expect_length(rules_in("get_panel_scales(p)"), 0)
  expect_length(rules_in("scale_y_continuous(limits = ~ range(.x, 0))"), 0)
  expect_length(rules_in("labs(x = 'a', title = 'b')"), 0)
  expect_length(rules_in("theme_bw() %+replace% theme()"), 0)
})

# Book conventions -------------------------------------------------------------

test_that("flat theme elements are flagged as a book convention", {
  for (flat in c(
    "theme(axis.text.x = element_blank())",
    "theme(legend.position = 'top')",
    "theme(panel.grid = element_blank())",
    "theme(plot.title.position = 'plot')",
    "theme(strip.text = element_text())",
    "guide_legend(theme = theme(legend.title.position = 'top'))"
  )) {
    expect_match(rules_in(flat), "convenção do livro")
  }
  expect_match(
    rules_in("theme(axis.text.x = element_blank())"),
    "theme_sub_axis"
  )
  expect_match(
    rules_in("theme(plot.title.position = 'plot')"),
    "theme_sub_plot"
  )
  expect_equal(
    check_code("p +\n  theme(\n    panel.grid = element_blank()\n  )")$line,
    3
  )
})

test_that("old flat elements report the old name and the convention", {
  found <- rules_in("theme(legend.title.align = 0.5)")
  expect_match(found, "hjust", all = FALSE)
  expect_match(found, "convenção do livro", all = FALSE)
  expect_match(
    rules_in("theme(strip.placement = 'outside')"),
    "convenção do livro"
  )
  expect_length(
    rules_in(
      "theme_sub_legend(position = 'inside', position.inside = c(0, 1))"
    ),
    0
  )
  found <- rules_in("theme(legend.position.inside = c(0.1, 0.9))")
  expect_false(any(grepl("posição numérica", found)))
  found <- rules_in("theme(legend.position = c(0.1, 0.9))")
  expect_match(found, "position.inside", all = FALSE)
  expect_match(found, "convenção do livro", all = FALSE)
})

test_that("settings without a subtheme stay in theme()", {
  for (root in c(
    "theme()",
    "theme(text = element_text(size = 12))",
    "theme(geom = element_geom(ink = 'red'))",
    "theme(palette.colour.discrete = c('red'))",
    "theme(aspect.ratio = 1)",
    "theme(spacing = unit(1, 'cm'))",
    "theme(margins = margin_auto(1))",
    "theme(axis.text.r = element_blank())",
    "theme(axis.line.theta = element_blank())",
    "theme(strip.placement.x = 'outside')"
  )) {
    expect_length(rules_in(root), 0)
  }
})

test_that("flat elements in update_theme() and replace_theme() are flagged", {
  found <- rules_in("update_theme(axis.text.x = element_blank())")
  expect_match(found, "convenção do livro")
  expect_match(found, "set_theme(get_theme() + ", fixed = TRUE)
  expect_match(
    rules_in("replace_theme(legend.position = 'top')"),
    "theme_sub_legend"
  )
  expect_length(rules_in("update_theme(text = element_text(size = 12))"), 0)
})

test_that("old names of the default theme functions point to set_theme()", {
  expect_match(rules_in("theme_update(a = 1)"), "set_theme")
  expect_match(rules_in("theme_replace(a = 1)"), "%+replace%", fixed = TRUE)
})

test_that("unknown theme_sub_*() arguments are flagged", {
  found <- rules_in("theme_sub_panel(grd = element_blank())")
  expect_match(found, "grd")
  expect_match(found, "theme_sub_panel")
  expect_match(
    rules_in("theme_sub_axis_x(text.x = element_blank())"),
    "text.x"
  )
  expect_length(
    rules_in("theme_sub_panel(grid.major.x = element_blank())"),
    0
  )
  expect_length(rules_in("theme_sub_strip(text.x = element_blank())"), 0)
  expect_match(rules_in("ggplot2::theme_sub_panel(grd = 1)"), "grd")
  expect_length(rules_in("theme_sub_legend(title.align = 0.5)"), 1)
})

test_that("subtheme calls pass", {
  expect_length(rules_in("theme_sub_axis_x(text = element_blank())"), 0)
  expect_length(rules_in("theme_sub_panel(grid = element_blank())"), 0)
  expect_length(rules_in("theme_sub_plot(title.position = 'plot')"), 0)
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

test_that("superseded dplyr, tidyr, purrr and forcats functions are found", {
  for (old in c(
    "mutate_at(d, vars(a), f)",
    "mutate_if(d, is.numeric, f)",
    "summarise_all(d, mean)",
    "summarize_at(d, vars(a), mean)",
    "rename_all(d, toupper)",
    "select_if(d, is.numeric)",
    "filter_at(d, vars(a), all_vars(. > 0))",
    "group_by_at(d, vars(a))",
    "transmute(d, a = 1)",
    "case_match(x, 1 ~ 'a')",
    "recode(x, a = 'b')",
    "recode_factor(x, a = 'b')",
    "top_n(d, 3, a)",
    "sample_n(d, 3)",
    "sample_frac(d, 0.1)",
    "do(d, f(.))",
    "separate(d, a, c('b', 'c'))",
    "separate_rows(d, a)",
    "purrr::map_dfr(x, f)",
    "map_df(x, f)",
    "map2_dfr(x, y, f)",
    "map_dfc(x, f)",
    "fct_explicit_na(x)"
  )) {
    expect_length(rules_in(old), 1)
  }
  expect_match(rules_in("mutate_at(d, vars(a), f)"), "across")
  expect_match(rules_in("rename_all(d, toupper)"), "rename_with")
  expect_match(rules_in("case_match(x, 1 ~ 'a')"), "recode_values")
  expect_match(rules_in("top_n(d, 3, a)"), "slice_max")
  expect_match(rules_in("map_dfr(x, f)"), "list_rbind")
})

test_that("current dplyr, tidyr and purrr functions pass", {
  for (current in c(
    "mutate(d, across(where(is.numeric), f))",
    "rename_with(d, toupper)",
    "recode_values(x, 1 ~ 'a')",
    "replace_values(x, 1 ~ 'a')",
    "replace_when(x, x < 0 ~ 0)",
    "slice_max(d, a, n = 3)",
    "slice_sample(d, n = 3)",
    "separate_wider_delim(d, a, '-', names = c('b', 'c'))",
    "separate_longer_delim(d, a, ',')",
    "list_rbind(map(x, f))",
    "filter_out(d, a == 0)",
    "filter(d, when_any(a > 1, b > 1))",
    "mutate(d, a = 1, .keep = 'none')"
  )) {
    expect_length(rules_in(current), 0)
  }
})

test_that("group_by() feeding a verb is flagged, .by passes", {
  for (grouped in c(
    "d |> group_by(a) |> summarise(n = n())",
    "d |> dplyr::group_by(a, b) |> summarize(n = n())",
    "summarise(group_by(d, a), n = n())",
    "d |> group_by(a) |> mutate(b = b / sum(b)) |> ungroup()",
    "d |> group_by(a) |> filter(b == max(b))",
    "d |> group_by(a) |> slice_max(b)",
    "d |> group_by(a) |> reframe(q = quantile(b))"
  )) {
    expect_match(rules_in(grouped), "\\.by")
  }
  expect_equal(
    check_code("d |>\n  group_by(a) |>\n  summarise(n = n())")$line,
    3
  )
  expect_length(rules_in("d |> summarise(n = n(), .by = a)"), 0)
  expect_length(rules_in("d |> mutate(b = 1) |> summarise(n = n())"), 0)
  expect_length(rules_in("d |> group_by(a) |> group_split()"), 0)
})

test_that("joins without join_by() are flagged", {
  expect_match(rules_in("left_join(a, b, by = 'id')"), "join_by")
  expect_match(rules_in("a |> inner_join(b, by = c('x' = 'y'))"), "join_by")
  expect_match(rules_in("dplyr::anti_join(a, b, by = c('id'))"), "join_by")
  expect_length(rules_in("left_join(a, b, by = join_by(id))"), 0)
  expect_length(rules_in("left_join(a, b, join_by(x == y))"), 0)
  expect_length(rules_in("cross_join(a, b)"), 0)
})

test_that("TRUE as the last case_when() case is flagged", {
  expect_match(rules_in("case_when(x > 1 ~ 'a', TRUE ~ 'b')"), "\\.default")
  expect_match(
    rules_in("case_when(\n  x > 1 ~ 'a',\n  T ~ 'b'\n)"),
    "\\.default"
  )
  expect_length(rules_in("case_when(x > 1 ~ 'a', .default = 'b')"), 0)
  expect_length(rules_in("replace_when(x, TRUE ~ 0)"), 0)
})

test_that("across() without functions is flagged", {
  expect_match(rules_in("arrange(d, across(c(a, b)))"), "pick")
  expect_match(rules_in("distinct(d, across(starts_with('a')))"), "pick")
  expect_length(rules_in("mutate(d, across(c(a, b), f))"), 0)
  expect_length(rules_in("mutate(d, across(c(a, b), .fns = f))"), 0)
  expect_length(rules_in("arrange(d, pick(a, b))"), 0)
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

# Script ------------------------------------------------------------------------

checker_status <- function(...) {
  withr::with_dir(here::here(), {
    system2(
      "Rscript",
      c("tests/checar-idiomas.R", ...),
      env = "LC_ALL=en_US.UTF-8",
      stdout = FALSE,
      stderr = FALSE
    )
  })
}

test_that("the checker skips the renv library", {
  folder <- withr::local_tempdir()
  dir.create(file.path(folder, "renv", "library"), recursive = TRUE)
  writeLines(
    c("```{r}", "qplot(x)", "```"),
    file.path(folder, "renv", "library", "a.qmd")
  )
  expect_equal(checker_status(folder), 0)
})

test_that("--sem-convencoes drops only the book convention findings", {
  folder <- withr::local_tempdir()
  flat <- file.path(folder, "a.qmd")
  writeLines(c("```{r}", "theme(axis.text = element_blank())", "```"), flat)
  expect_equal(checker_status(folder), 1)
  expect_equal(checker_status(folder, "--sem-convencoes"), 0)
  expect_equal(checker_status("--sem-convencoes", folder), 0)

  writeLines(
    c("```{r}", "theme(axis.text = element_blank())", "qplot(x)", "```"),
    flat
  )
  expect_equal(checker_status(folder, "--sem-convencoes"), 1)
})
