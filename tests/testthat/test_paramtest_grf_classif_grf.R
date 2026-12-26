skip_if_not_installed("grf")

test_that("paramtest classif.grf train", {
  learner = lrn("classif.grf")
  fun_list = list(grf::probability_forest)
  exclude = c(
    "X", # handled by mlr3
    "Y", # handled by mlr3
    "sample.weights" # handled by mlr3
  )

  paramtest = run_paramtest(learner, fun_list, exclude, tag = "train")
  expect_paramtest(paramtest)
})

test_that("paramtest classif.grf predict", {
  learner = lrn("classif.grf")
  fun_list = list(grf:::predict.probability_forest) # nolint
  exclude = c(
    "object", # handled by mlr3
    "newdata", # handled by mlr3
    "estimate.variance" # variance estimates are not returned
  )

  paramtest = run_paramtest(learner, fun_list, exclude, tag = "predict")
  expect_paramtest(paramtest)
})
