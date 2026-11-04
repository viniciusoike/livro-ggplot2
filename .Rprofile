# Outside UTF-8, a render writes broken text into the charts and _freeze/ silently.
if (!isTRUE(l10n_info()[["UTF-8"]])) {
  stop(
    "Este livro exige um locale UTF-8. Rode: export LC_ALL=en_US.UTF-8",
    call. = FALSE
  )
}
# Render fails on ggplot2 older than 4.0.0 and on any deprecated call.
if (requireNamespace("ggplot2", quietly = TRUE)) {
  if (utils::packageVersion("ggplot2") < "4.0.0") {
    stop("Este livro exige ggplot2 >= 4.0.0.", call. = FALSE)
  }
}
options(lifecycle_verbosity = "error")
