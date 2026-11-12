source("renv/activate.R")
# Outside UTF-8, a render writes broken text into the charts and _freeze/ silently.
if (!isTRUE(l10n_info()[["UTF-8"]])) {
  stop(
    "Este livro exige um locale UTF-8. Rode: export LC_ALL=en_US.UTF-8",
    call. = FALSE
  )
}
# Render fails on ggplot2 older than 4.0.1 and on any deprecated call.
# 4.0.1 fixed stat_bin() ignoring boundary with bins, which a reader may combine
# with what Distribuições teaches.
if (requireNamespace("ggplot2", quietly = TRUE)) {
  if (utils::packageVersion("ggplot2") < "4.0.1") {
    stop("Este livro exige ggplot2 >= 4.0.1.", call. = FALSE)
  }
}
# dplyr 1.2.0 added recode_values(), replace_values() and filter_out().
if (requireNamespace("dplyr", quietly = TRUE)) {
  if (utils::packageVersion("dplyr") < "1.2.0") {
    stop("Este livro exige dplyr >= 1.2.0.", call. = FALSE)
  }
}
options(lifecycle_verbosity = "error")
