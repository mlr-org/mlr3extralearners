skip_if_not_installed("mlr3proba")
skip_if_not_installed("randomForestSRC")

test_that("paramtest surv.rfsrc train", {
  learner = lrn("surv.rfsrc")
  fun_list = list(randomForestSRC::rfsrc)
  exclude = c(
    "formula", # handled internally
    "data", # handled internally
    "ytry", # for unsupervised forests only
    "yvar.wt", # for multivariable forests (not yet implemented)
    "case.wt", # handled by task weights
    "cores", # set as option(rf.cores)
    "sampsize.ratio", # alternative to sampsize
    "mtry.ratio", # alternative to mtry
    "cause" # only for competing risks forests
  )

  paramtest = run_paramtest(learner, fun_list, exclude, tag = "train")
  expect_paramtest(paramtest)
})

test_that("paramtest surv.rfsrc predict", {
  learner = lrn("surv.rfsrc")
  fun_list = list(randomForestSRC:::predict.rfsrc)
  exclude = c(
    "object", # handled internally
    "newdata", # handled internally
    "m.target", # for multivariate families only
    "cores", # set as option(rf.cores)
    "estimator", # additionally implemented by author
    "perf.type", # scoring is done with measures
    "importance", # prediction supplies no test outcomes
    "block.size", # controls error and importance calculations
    "var.used", # split counts are recorded during training
    "split.depth", # unavailable when predicting on new data
    "proximity", # prediction matrices are not returned
    "distance", # prediction matrices are not returned
    "forest.wt" # prediction matrices are not returned
  )

  paramtest = run_paramtest(learner, fun_list, exclude, "predict")
  expect_paramtest(paramtest)
})
