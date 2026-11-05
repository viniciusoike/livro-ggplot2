# Flag code replaced in ggplot2 >= 4.0.0, flat theme() elements (a book convention),
# base R and downloads in executed chunks.
# Reads chunks with eval: false too, which the render never runs.
# Takes one directory: Rscript tests/checar-idiomas.R [dir]. Exits 1 on findings.

library(cli)

import::from(here, here)

source(here("tests", "idiomas.R"))

args <- commandArgs(trailingOnly = TRUE)
target <- if (length(args) > 0) args[[1]] else here()
files <- list.files(target, "\\.qmd$", recursive = TRUE, full.names = TRUE)
files <- files[!str_detect(files, "_book|_drafts|\\.quarto")]
findings <- list_rbind(map(files, check_file))

if (nrow(findings) == 0) {
  cli_alert_success("Nenhum problema em {length(files)} arquivo{?s}.")
  quit(status = 0)
}

cli_alert_danger("{nrow(findings)} ocorrência{?s}:")
cli_li(str_glue("{basename(findings$file)}:{findings$line} {findings$rule}"))
quit(status = 1)
