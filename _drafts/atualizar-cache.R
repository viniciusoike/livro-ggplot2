# Regenerate the heavy data the book loads with a hidden read_rds(). Each call
# below must match the one its chapter shows with eval: false. Run it after
# updating geobr, because a broken call here means a broken call in the book.
# Usage: Rscript _drafts/atualizar-cache.R

library(cli)

import::from(here, here)
import::from(readr, write_rds)

.chamadas <- list(
  estados_2010 = quote(geobr::read_state(2010, showProgress = FALSE))
)

atualizar_cache <- function(chamadas, dir) {
  failed <- character()
  for (name in names(chamadas)) {
    result <- tryCatch(
      eval(chamadas[[name]]),
      error = function(error) {
        cli_alert_danger("{name}: {conditionMessage(error)}")
        return(NULL)
      }
    )
    if (is.null(result)) {
      failed <- c(failed, name)
      next
    }
    write_rds(result, file.path(dir, paste0(name, ".rds")), compress = "xz")
    cli_alert_success("{name}")
  }
  return(failed)
}

if (sys.nframe() == 0) {
  failed <- atualizar_cache(.chamadas, here("dados-cache"))
  quit(status = as.integer(length(failed) > 0))
}
