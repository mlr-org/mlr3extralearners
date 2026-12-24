skip_if_not_installed("L0Learn")

true_features = paste0("x", 1:5)

simulate_sparse_task = function(n_rows = 200L, n_features = 50L) {
  set.seed(1)
  feature_mat = matrix(rnorm(n_rows * n_features), n_rows, n_features,
    dimnames = list(NULL, paste0("x", seq_len(n_features))))
  target_vec = as.numeric(feature_mat[, true_features] %*% rep(2, length(true_features)) + rnorm(n_rows))
  as_task_regr(data.frame(y = target_vec, feature_mat), target = "y", id = "sparse")
}

simulate_small_task = function() simulate_sparse_task(n_rows = 100L, n_features = 20L)

test_that("autotest", {
  learner = lrn("regr.l0learn", nFolds = 3L)
  expect_learner(learner)
  result = run_autotest(learner)
  expect_true(result, info = result$error)
})

test_that("predictions are the intercept plus the linear combination of the selected model", {
  task = simulate_sparse_task()
  learner = lrn("regr.l0learn", nFolds = 5L)
  learner$train(task)
  model = learner$model
  path = model$fit$fit
  feature_mat = as.matrix(task$data(cols = task$feature_names))
  expected = path$a0[[model$gamma_index]][model$lambda_index] +
    as.numeric(feature_mat %*% path$beta[[model$gamma_index]][, model$lambda_index])
  expect_equal(learner$predict(task)$response, expected)
})

test_that("the true support is recovered and the learner beats featureless", {
  task = simulate_sparse_task()
  split = partition(task)
  test_mse = function(learner) {
    learner$train(task, row_ids = split$train)
    learner$predict(task, row_ids = split$test)$score(msr("regr.mse"))
  }
  learner = lrn("regr.l0learn", nFolds = 5L)
  expect_lt(test_mse(learner), test_mse(lrn("regr.featureless")) / 5)
  selected = learner$selected_features()
  expect_subset(true_features, selected)
  expect_lt(length(selected), 15L)
})

test_that("the 1se rule gives a smaller model within one standard error", {
  task = simulate_sparse_task()
  n_folds = 5L
  fit_with = function(selection) {
    learner = lrn("regr.l0learn", nFolds = n_folds, selection = selection)
    learner$train(task)
    learner$model
  }
  min_model = fit_with("min")
  se_model = fit_with("1se")
  expect_lte(se_model$support_size, min_model$support_size)
  expect_lte(se_model$cv_mean, min_model$cv_mean + min_model$cv_sd / sqrt(n_folds))
})

test_that("L0L2 penalty selects gamma from the grid", {
  task = simulate_small_task()
  n_gamma = 3L
  learner = lrn("regr.l0learn", penalty = "L0L2", nGamma = n_gamma, nLambda = 20L, nFolds = 3L)
  learner$train(task)
  expect_length(learner$model$fit$fit$gamma, n_gamma)
  expect_identical(learner$model$gamma, learner$model$fit$fit$gamma[learner$model$gamma_index])
})

test_that("training does not change the global random number stream", {
  task = simulate_small_task()
  set.seed(42)
  expected = runif(3L)
  set.seed(42)
  lrn("regr.l0learn", nFolds = 3L)$train(task)
  expect_identical(runif(3L), expected)
})

test_that("unsupported fold counts and arguments give informative errors", {
  expect_error(lrn("regr.l0learn", nFolds = 10L)$train(tsk("mtcars")), "nFolds = 10")
  task = simulate_small_task()
  expect_error(lrn("regr.l0learn", nFolds = 3L, excludeFirstK = 21L)$train(task), "excludeFirstK = 21")
  expect_error(lrn("regr.l0learn", algorithm = "CDPSI", lows = -1)$train(task), "CDPSI")
  expect_error(lrn("regr.l0learn", lambdaGrid = list(c(1, 2))))
})
