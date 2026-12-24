skip_if_not_installed("L0Learn")

test_that("paramtest regr.l0learn train", {
  learner = lrn("regr.l0learn")
  fun = L0Learn::L0Learn.cvfit
  exclude = c("x", "y", "loss", "autoLambda", "selection")

  paramtest = run_paramtest(learner, fun, exclude, tag = "train")
  expect_paramtest(paramtest)
})
