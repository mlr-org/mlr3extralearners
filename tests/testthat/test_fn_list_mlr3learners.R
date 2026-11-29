test_that("list_mlr3learners filters by required_packages", {
  res = suppressMessages(list_mlr3learners(filter = list(required_packages = "earth")))
  expect_true(nrow(res) >= 2L)
  expect_true(all(c("classif.earth", "regr.earth") %in% res$id))
  expect_true(all(vapply(res$required_packages, function(pkgs) "earth" %in% pkgs, logical(1L))))

  res_multi = suppressMessages(list_mlr3learners(
    filter = list(class = "regr", required_packages = c("earth", "Cubist"))
  ))
  expect_true(all(c("regr.earth", "regr.cubist") %in% res_multi$id))
  expect_true(all(res_multi$class == "regr"))
})
