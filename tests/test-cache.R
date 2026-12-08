# Run with: Rscript -e 'testthat::test_file("tests/test-cache.R")'

library(testthat)

source(here::here("scripts", "atualizar-cache.R"))

test_that("each call writes one rds with its name", {
  dir <- withr::local_tempdir()
  failed <- atualizar_cache(list(valores = quote(1 + 1)), dir)
  expect_length(failed, 0)
  expect_equal(readr::read_rds(file.path(dir, "valores.rds")), 2)
})

test_that("a failed call keeps the old file and is reported", {
  dir <- withr::local_tempdir()
  readr::write_rds(1, file.path(dir, "quebrada.rds"))
  failed <- atualizar_cache(
    list(quebrada = quote(stop("falhou")), certa = quote(2)),
    dir
  )
  expect_equal(failed, "quebrada")
  expect_equal(readr::read_rds(file.path(dir, "quebrada.rds")), 1)
  expect_equal(readr::read_rds(file.path(dir, "certa.rds")), 2)
})
