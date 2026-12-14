skip_if_not_installed("arulesCBA")

test_that("paramtest classif.cba train", {
  learner = lrn("classif.cba")
  fun_list = list(arulesCBA::CBA)
  exclude = c(
    "formula", # handled via mlr3
    "data", # handled via mlr3
    "parameter", # apriori parameters are set via supp, conf and maxlen
    "control", # apriori control is not exposed
    "supp", # passed via ... to arulesCBA::mineCARs() and arules::apriori()
    "conf", # passed via ... to arulesCBA::mineCARs() and arules::apriori()
    "maxlen" # passed via ... to arulesCBA::mineCARs() and arules::apriori()
  )
  paramtest = run_paramtest(learner, fun_list, exclude, tag = "train")
  expect_paramtest(paramtest)
})

test_that("paramtest classif.cba predict", {
  learner = lrn("classif.cba")
  fun_list = list(arulesCBA:::predict.CBA) # nolint
  exclude = c(
    "object", # handled via mlr3
    "newdata", # handled via mlr3
    "type" # only response predictions are supported
  )
  paramtest = run_paramtest(learner, fun_list, exclude, tag = "predict")
  expect_paramtest(paramtest)
})
