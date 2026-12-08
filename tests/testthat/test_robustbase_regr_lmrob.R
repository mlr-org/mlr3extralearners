
skip_if_not_installed("robustbase")

test_that("autotest", {
  learner = lrn("regr.lmrob")

  expect_learner(learner)

  result = run_autotest(learner)

  expect_true(result, info = result$error)
})

test_that("robust regression trains and predicts", {
  regression_task = tsk("mtcars")
  learner = lrn("regr.lmrob")

  learner$train(regression_task)
  predictions = learner$predict(regression_task)

  expect_length(
    predictions$response,
    regression_task$nrow
  )

  expect_true(all(is.finite(predictions$response)))

  expect_true(
    is.finite(predictions$score(msr("regr.mse")))
  )
})
