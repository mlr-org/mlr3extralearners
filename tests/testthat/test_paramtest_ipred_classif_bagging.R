skip_if_not_installed("ipred")

test_that("paramtest classif.bagging train", {
  learner = lrn("classif.bagging")
  fun_list = list(ipred::bagging) 
  
  exclude = c(
    "formula",
    "data",
    "control",
    "...",
    "nbagg",
    "coob",
    "minsplit",
    "cp",
    "maxdepth"
)

  paramtest = run_paramtest(learner, fun_list, exclude, tag = "train")
  expect_paramtest(paramtest)
})

test_that("paramtest classif.bagging predict", {
  learner = lrn("classif.bagging")
  fun_list = list(ipred:::predict.classbagg) 
  exclude = c(
    "object",
    "newdata",
    "type",
    "aggregation",
    "..."
)   

  paramtest = run_paramtest(learner, fun_list, exclude, tag = "predict")
  expect_paramtest(paramtest)
})