# Render fails on ggplot2 older than 4.0.0 and on any deprecated call.
if (requireNamespace("ggplot2", quietly = TRUE)) {
  if (utils::packageVersion("ggplot2") < "4.0.0") {
    stop("Este livro exige ggplot2 >= 4.0.0.", call. = FALSE)
  }
}
options(lifecycle_verbosity = "error")
