skip_if_not_installed("elmNNRcpp")

test_that("autotest", {
  learner = lrn("classif.elm")
  expect_learner(learner)
  result = run_autotest(learner)
  expect_true(result, info = result$error)
})
