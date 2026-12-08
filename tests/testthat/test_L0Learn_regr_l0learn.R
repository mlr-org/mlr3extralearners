skip_if_not_installed("L0Learn")

simulate_sparse_task = function(n = 200L, p = 50L) {
  set.seed(1)
  x = matrix(rnorm(n * p), n, p, dimnames = list(NULL, paste0("x", seq_len(p))))
  y = as.numeric(x[, 1:5] %*% rep(2, 5) + rnorm(n))
  as_task_regr(data.frame(y = y, x), target = "y", id = "sparse")
}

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
  path = learner$model$fit$fit
  g = learner$model$gamma_index
  l = learner$model$lambda_index
  x = as.matrix(task$data(cols = task$feature_names))
  expect_equal(learner$predict(task)$response, path$a0[[g]][l] + as.numeric(x %*% path$beta[[g]][, l]))
})

test_that("the true support is recovered and the learner beats featureless", {
  task = simulate_sparse_task()
  split = partition(task)
  mse = function(learner) {
    learner$train(task, row_ids = split$train)
    learner$predict(task, row_ids = split$test)$score(msr("regr.mse"))
  }
  learner = lrn("regr.l0learn", nFolds = 5L)
  expect_lt(mse(learner), mse(lrn("regr.featureless")) / 5)
  selected = learner$selected_features()
  expect_subset(paste0("x", 1:5), selected)
  expect_lt(length(selected), 15L)
})

test_that("the 1se rule gives a smaller model within one standard error", {
  task = simulate_sparse_task()
  fit_with = function(selection) {
    learner = lrn("regr.l0learn", nFolds = 5L, selection = selection)
    learner$train(task)
    learner$model
  }
  min_model = fit_with("min")
  se_model = fit_with("1se")
  expect_lte(se_model$support_size, min_model$support_size)
  expect_lte(se_model$cv_mean, min_model$cv_mean + min_model$cv_sd / sqrt(5))
})

test_that("L0L2 penalty selects gamma from the grid", {
  task = simulate_sparse_task(n = 100L, p = 20L)
  learner = lrn("regr.l0learn", penalty = "L0L2", nGamma = 3L, nLambda = 20L, nFolds = 3L)
  learner$train(task)
  expect_length(learner$model$fit$fit$gamma, 3L)
  expect_identical(learner$model$gamma, learner$model$fit$fit$gamma[learner$model$gamma_index])
})

test_that("training does not change the global random number stream", {
  task = simulate_sparse_task(n = 100L, p = 20L)
  set.seed(42)
  expected = runif(3L)
  set.seed(42)
  lrn("regr.l0learn", nFolds = 3L)$train(task)
  expect_identical(runif(3L), expected)
})

test_that("unsupported fold counts and arguments give informative errors", {
  expect_error(lrn("regr.l0learn", nFolds = 10L)$train(tsk("mtcars")), "nFolds = 10")
  task = simulate_sparse_task(n = 100L, p = 20L)
  expect_error(lrn("regr.l0learn", nFolds = 3L, excludeFirstK = 21L)$train(task), "excludeFirstK = 21")
  expect_error(lrn("regr.l0learn", algorithm = "CDPSI", lows = -1)$train(task), "CDPSI")
  expect_error(lrn("regr.l0learn", lambdaGrid = list(c(1, 2))))
})
