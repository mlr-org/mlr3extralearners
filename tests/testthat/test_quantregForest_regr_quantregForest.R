skip_if_not_installed("quantregForest")

test_that("autotest", {
  learner = lrn("regr.quantregForest")
  expect_learner(learner)
  result = run_autotest(learner)
  expect_true(result, info = result$error)
})

testthat::test_that("the learner trains and returns the expected mean predictions", {
  # Arrange: use separate observations for training and prediction
  task <- mlr3::tsk("mtcars")
  train_ids <- task$row_ids[1:24]
  test_ids <- task$row_ids[25:32]

  learner <- LearnerRegrQuantregForest$new()
  learner$param_set$values <- list(ntree = 50L)

  # Act: train the forest, then predict on held-out observations
  set.seed(42)
  learner$train(task, row_ids = train_ids)
  prediction <- learner$predict(task, row_ids = test_ids)

  # Assert: the model was trained and the hyperparameter was forwarded.
  testthat::expect_s3_class(learner$model, "quantregForest")
  testthat::expect_equal(learner$model$ntree, 50L)

  # Assert: one finite numeric response is returned per test observation.
  testthat::expect_s3_class(prediction, "PredictionRegr")
  testthat::expect_equal(prediction$row_ids, test_ids)
  testthat::expect_type(prediction$response, "double")
  testthat::expect_length(prediction$response, length(test_ids))
  testthat::expect_true(all(is.finite(prediction$response)))

  # Assert: the wrapper agrees with a direct prediction from the same model.
  # Reusing the fitted model avoids differences from fitting random forests twice.
  newdata <- task$data(
    rows = prediction$row_ids,
    cols = task$feature_names
  )
  expected <- stats::predict(
    learner$model,
    newdata = as.data.frame(newdata),
    what = mean
  )
  testthat::expect_equal(
    unname(prediction$response),
    unname(as.numeric(expected))
  )
})

testthat::test_that("nodesize and mtry are forwarded to quantregForest", {
  task <- mlr3::tsk("mtcars")
  train_ids <- task$row_ids[1:24]
  test_ids <- task$row_ids[25:32]
  x <- as.data.frame(task$data(rows = train_ids, cols = task$feature_names))
  y <- task$truth(rows = train_ids)
  newdata <- as.data.frame(task$data(rows = test_ids, cols = task$feature_names))

  for (pars in list(
    list(ntree = 50L, nodesize = 2L, mtry = 1L),
    list(ntree = 50L, nodesize = 10L, mtry = 3L)
  )) {
    learner <- LearnerRegrQuantregForest$new()
    learner$param_set$values <- pars
    set.seed(42)
    learner$train(task, row_ids = train_ids)
    set.seed(42)
    reference <- do.call(quantregForest::quantregForest, c(list(x = x, y = y), pars))

    testthat::expect_equal(learner$model$mtry, pars$mtry)
    testthat::expect_equal(learner$model$forest, reference$forest)
    expected <- stats::predict(reference, newdata = newdata, what = mean)
    testthat::expect_equal(
      unname(learner$predict(task, row_ids = test_ids)$response),
      unname(as.numeric(expected))
    )
  }
})

testthat::test_that("omitted parameters use the underlying forest defaults", {
  task <- mlr3::tsk("mtcars")
  learner <- LearnerRegrQuantregForest$new()
  set.seed(42)
  learner$train(task)
  set.seed(42)
  reference <- quantregForest::quantregForest(
    x = as.data.frame(task$data(cols = task$feature_names)),
    y = task$truth()
  )
  testthat::expect_equal(learner$model$ntree, 500L)
  testthat::expect_equal(learner$model$mtry, max(floor(length(task$feature_names) / 3), 1))
  testthat::expect_equal(learner$model$forest, reference$forest)
})

testthat::test_that("nodesize and mtry reject invalid integer values", {
  for (parameter in c("nodesize", "mtry")) {
    for (value in list(0L, -1L, 1.5, NA_integer_, NULL)) {
      learner <- LearnerRegrQuantregForest$new()
      testthat::expect_error(
        learner$param_set$values <- setNames(list(value), parameter)
      )
    }
  }
})
