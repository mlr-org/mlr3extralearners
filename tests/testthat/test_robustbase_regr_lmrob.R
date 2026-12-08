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

test_that("tuning parameters are passed to lmrob", {
  regression_task = tsk("mtcars")
  learner = lrn("regr.lmrob")

  expect_equal(learner$param_set$values$max_it, 50L)
  expect_equal(learner$param_set$values$tuning_psi, 4.685061)

  learner$param_set$set_values(
    max_it = 100L,
    tuning_psi = 5.0
  )

  learner$train(regression_task)

  expect_equal(learner$model$control$max.it, 100L)
  expect_equal(learner$model$control$tuning.psi, 5.0)
  expect_true(learner$model$converged)

  predictions = learner$predict(regression_task)

  expect_true(all(is.finite(predictions$response)))
})
