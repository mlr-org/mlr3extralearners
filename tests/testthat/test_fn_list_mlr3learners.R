test_that("list_mlr3learners filters by required_packages", {
  res = suppressMessages(list_mlr3learners(filter = list(required_packages = "earth")))
  expect_subset(c("classif.earth", "regr.earth"), res$id)
  expect_true(all(map_lgl(res$required_packages, function(pkgs) "earth" %in% pkgs)))

  res = suppressMessages(list_mlr3learners(filter = list(class = "regr", required_packages = c("earth", "Cubist"))))
  expect_subset(c("regr.earth", "regr.cubist"), res$id)
  expect_true(all(res$class == "regr"))
})
