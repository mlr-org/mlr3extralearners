skip_if_not_installed("MASS")

test_that("autotest", {
  learner = lrn("regr.rlm")
  expect_learner(learner)
  result = run_autotest(learner)
  expect_true(result, info = result$error)
})