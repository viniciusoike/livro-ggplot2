# Knit each old tutorial chapter under the current ggplot2 and log errors and
# warnings per chunk. Writes only to _drafts/auditoria/saida/ and tempdir().
# Run from the book root: Rscript _drafts/auditoria/auditar-capitulos.R

library(cli)

import::from(here, here)
import::from(purrr, map, list_rbind)
import::from(readr, write_csv)
import::from(tibble, tibble)

blog_root <- "~/GitHub/restateinsight"
dir_out <- here("_drafts", "auditoria", "saida")
dir.create(dir_out, showWarnings = FALSE)

chapters <- c(
  "0-introduction",
  "1-grafico-dispersao",
  "2-grafico-coluna",
  "3-grafico-histograma",
  "4-grafico-de-linha",
  "5-grafico-text",
  "6-scales-labels",
  "7-themes-fonts",
  "8-lollipop",
  "9-facets",
  "10-grafico-de-area",
  "11-grafico-calor",
  "12-1-mapas",
  "12-2-mapas",
  "15-recipes",
  "apendix-manipular-enxergar"
)

# Runs in a fresh process, so packages and lifecycle state do not leak
knit_chapter <- function(chapter, blog_root) {
  input <- path.expand(file.path(
    blog_root,
    "posts",
    "tutorial-ggplot2",
    paste0(chapter, ".qmd")
  ))
  log <- list()
  record <- function(type, x, options) {
    log[[length(log) + 1]] <<- data.frame(
      chunk = options$label %||% "",
      type = type,
      text = trimws(x)
    )
    return(x)
  }

  options(lifecycle_verbosity = "warning", warn = 1)
  knitr::opts_knit$set(root.dir = path.expand(blog_root))
  knitr::opts_chunk$set(
    error = TRUE,
    warning = TRUE,
    message = FALSE,
    cache = FALSE,
    fig.path = file.path(tempdir(), "fig/")
  )
  knitr::knit_hooks$set(
    warning = function(x, options) record("warning", x, options),
    error = function(x, options) record("error", x, options)
  )

  knitr::knit(
    input,
    output = tempfile(fileext = ".md"),
    quiet = TRUE,
    envir = new.env(parent = globalenv())
  )
  return(do.call(rbind, log))
}

audit_chapter <- function(chapter) {
  cli_inform("Auditando {.file {chapter}}")
  started <- Sys.time()
  result <- tryCatch(
    callr::r(
      knit_chapter,
      args = list(chapter, blog_root),
      timeout = 300,
      wd = tempdir()
    ),
    error = function(e) {
      return(data.frame(
        chunk = "",
        type = "fatal",
        text = conditionMessage(e)
      ))
    }
  )
  if (is.null(result)) {
    result <- data.frame(chunk = "", type = "ok", text = "")
  }
  secs <- round(as.numeric(difftime(Sys.time(), started, units = "secs")))
  return(tibble(chapter = chapter, secs = secs, result))
}

audit <- list_rbind(map(chapters, audit_chapter))
write_csv(audit, file.path(dir_out, "auditoria.csv"))
cli_alert_success("{.file auditoria.csv} tem {nrow(audit)} linhas")
