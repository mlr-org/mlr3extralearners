skip_if_not_installed("randomForestSRC")

test_that("paramtest classif.imbalanced_rfsrc train", {
  learner = lrn("classif.imbalanced_rfsrc")
  fun_list = list(randomForestSRC::imbalanced.rfsrc, randomForestSRC::rfsrc)
  exclude = c(
    "formula", # handled internally
    "data", # handled internally
    "ytry", # for unsupervised forests only
    "yvar.wt", # not yet implemented
    "case.wt", # handled by task weights
    "mtry.ratio", # alternative to mtry
    "sampsize.ratio", # alternative to sampsize
    "cores", # is set as option(rf.cores)
    "ntime", # for survival forests only
    "cause", # for competing risk forests only
    "use.uno" # for survival and competing risk learners
  )

  paramtest = run_paramtest(learner, fun_list, exclude, tag = "train")
  expect_paramtest(paramtest)
})

test_that("paramtest classif.imbalanced_rfsrc predict", {
  learner = lrn("classif.imbalanced_rfsrc")
  fun_list = list(randomForestSRC:::predict.rfsrc) # nolint
  exclude = c(
    "object", # handled internally
    "newdata", # handled internally
    "m.target", # all classes returned
    "cores", # is set as option(rf.cores)
    "perf.type", # scoring is done with measures
    "importance", # prediction supplies no test outcomes
    "block.size", # controls error and importance calculations
    "var.used", # split counts are recorded during training
    "split.depth", # unavailable when predicting on new data
    "proximity", # prediction matrices are not returned
    "distance", # prediction matrices are not returned
    "forest.wt" # prediction matrices are not returned
  )

  paramtest = run_paramtest(learner, fun_list, exclude, tag = "predict")
  expect_paramtest(paramtest)
})
