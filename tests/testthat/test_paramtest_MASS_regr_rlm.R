skip_if_not_installed("MASS")

test_that("paramtest regr.rlm train", {
  learner = lrn("regr.rlm")
  fun = list(MASS:::rlm.default, MASS::psi.huber) # nolint
  exclude = c(
    "x", # handled by mlr3
    "y", # handled by mlr3
    "weights", # handled by mlr3
    "w", # handled by mlr3
    "init", # not supported
    "psi", # not supported, k is the parameter of the default psi.huber
    "lqs.control", # not supported
    "u", # residuals, passed by MASS::rlm to psi.huber
    "deriv" # passed by MASS::rlm to psi.huber
  )
  paramtest = run_paramtest(learner, fun, exclude, tag = "train")
  expect_paramtest(paramtest)
})