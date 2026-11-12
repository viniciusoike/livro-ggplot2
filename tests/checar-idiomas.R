# Flag code replaced in ggplot2 >= 4.0.0 and dplyr >= 1.2.0, flat theme()
# elements (a book convention), base R and downloads in executed chunks.
# Reads chunks with eval: false too, which the render never runs.
# Takes one directory and an option to hide the book convention findings:
# Rscript tests/checar-idiomas.R [dir] [--sem-convencoes]. Exits 1 on findings.

library(cli)

import::from(here, here)

source(here("tests", "idiomas.R"))

args <- commandArgs(trailingOnly = TRUE)
skip_conventions <- "--sem-convencoes" %in% args
folders <- setdiff(args, "--sem-convencoes")
target <- if (length(folders) > 0) folders[[1]] else here()
files <- list.files(target, "\\.qmd$", recursive = TRUE, full.names = TRUE)
files <- files[!str_detect(files, "_book|_drafts|\\.quarto|renv/")]
findings <- list_rbind(map(files, check_file))
if (skip_conventions) {
  findings <- filter(findings, !str_starts(rule, "convenção do livro"))
}

if (nrow(findings) == 0) {
  cli_alert_success("Nenhum problema em {length(files)} arquivo{?s}.")
  quit(status = 0)
}

cli_alert_danger("{nrow(findings)} ocorrência{?s}:")
cli_li(str_glue("{basename(findings$file)}:{findings$line} {findings$rule}"))
quit(status = 1)
