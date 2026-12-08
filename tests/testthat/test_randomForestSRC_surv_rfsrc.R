skip_if_not_installed("randomForestSRC")

test_that("autotest", {
  withr::local_seed(1)
  learner = lrn("surv.rfsrc", ntree = 20, importance = "random", na.action = "na.impute", var.used = "all.trees")
  expect_learner(learner)

  result = run_autotest(learner, check_replicable = FALSE, N = 100)
  expect_true(result, info = result$error)
})

test_that("importance/selected", {
  withr::local_seed(1)
  task = tsk("rats")
  learner = lrn("surv.rfsrc", ntree = 20)
  learner$train(task)
  expect_error(learner$importance(), "Set 'importance'")
  expect_error(learner$selected_features(), "Set parameter 'var.used'")

  learner$param_set$values = list(
    var.used = "all.trees", importance = "random", ntree = 1L, nodedepth = 1L
  )
  test_rows = head(task$row_ids, 5L)
  learner$train(task, row_ids = setdiff(task$row_ids, test_rows))
  split_counts = learner$model$var.used
  expect_true(any(split_counts == 0L))
  expect_equal(sum(split_counts > 0L), 1L)
  expect_identical(learner$selected_features(), names(split_counts)[split_counts > 0L])
  expect_numeric(learner$importance(), names = "named")
  expect_identical(learner$predict(task, row_ids = test_rows)$row_ids, test_rows)
})
