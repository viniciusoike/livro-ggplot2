# The .Rprofile must stop R outside UTF-8, because a render there writes broken
# text such as <U+00E3> into the charts and into _freeze/ without any error.

rscript_status <- function(locale) {
  withr::with_dir(here::here(), {
    system2(
      "Rscript",
      c("-e", shQuote("invisible(1)")),
      env = paste0("LC_ALL=", locale),
      stdout = FALSE,
      stderr = FALSE
    )
  })
}

test_that("R stops without a UTF-8 locale", {
  expect_false(rscript_status("C") == 0)
})

test_that("R starts with a UTF-8 locale", {
  expect_equal(rscript_status("en_US.UTF-8"), 0)
})

test_that("the stated minimum matches the guard", {
  guard <- readLines(here::here(".Rprofile"))
  minimum <- stringr::str_match(
    guard,
    'packageVersion\\("ggplot2"\\) < "([0-9.]+)"'
  )[, 2]
  minimum <- minimum[!is.na(minimum)]
  expect_length(minimum, 1)

  stated <- paste0("`ggplot2` ", minimum, " ou mais recente")
  for (file in c("index.qmd", "README.md")) {
    text <- readLines(here::here(file))
    expect_true(any(grepl(stated, text, fixed = TRUE)), info = file)
  }
  message <- paste0("ggplot2 >= ", minimum, ".")
  expect_true(any(grepl(message, guard, fixed = TRUE)))
})
