skip_if_not_installed("sefr")

test_that("paramtest classif.sefr train", {
  learner = lrn("classif.sefr")
  # nolint next
  fun_list = list(sefr:::sefr.default)
  exclude = c(
    "x", # handled by mlr3
    "y", # handled by mlr3
    "weights" # handled by mlr3 (belongs to the task)
  )

  paramtest = run_paramtest(learner, fun_list, exclude, tag = "train")
  expect_paramtest(paramtest)
})

test_that("paramtest classif.sefr predict", {
  learner = lrn("classif.sefr")
  # nolint next
  fun_list = list(sefr:::predict.sefr)
  exclude = c(
    "object", # handled by mlr3
    "newdata", # handled by mlr3
    "type" # set via the predict_type field of the learner
  )

  paramtest = run_paramtest(learner, fun_list, exclude, tag = "predict")
  expect_paramtest(paramtest)
})
