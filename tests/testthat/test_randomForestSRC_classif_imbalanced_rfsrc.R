skip_if_not_installed("randomForestSRC")

test_that("autotest", {
  withr::local_seed(42)
  learner = lrn(
    "classif.imbalanced_rfsrc", ntree = 42, importance = "random", na.action = "na.impute", var.used = "all.trees"
  )
  expect_learner(learner)

  result = run_autotest(learner, exclude = "uf8_feature_names")
  expect_true(result, info = result$error)
})

test_that("importance/selected", {
  withr::local_seed(1)
  task = tsk("breast_cancer")
  learner = lrn("classif.imbalanced_rfsrc", ntree = 20)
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

test_that("brf rejects custom sampling and weights", {
  task = tsk("breast_cancer")
  learner = lrn("classif.imbalanced_rfsrc", ntree = 5L, method = "brf", sampsize.ratio = 0.5, samptype = "swr")
  expect_error(learner$train(task), "Unset 'sampsize.ratio', 'samptype'")

  learner$param_set$set_values(sampsize.ratio = NULL, samptype = NULL)
  task$cbind(data.table(w = runif(task$nrow)))
  task$set_col_roles("w", roles = "weights_learner")
  expect_error(learner$train(task), "use_weights = 'ignore'")

  learner$use_weights = "ignore"
  expect_class(learner$train(task)$model, "rfsrc")
})

test_that("convert_ratio", {
  task = tsk("sonar")
  learner = lrn("classif.imbalanced_rfsrc", ntree = 5, mtry.ratio = .5)
  capture.output({
    expect_equal(learner$train(task)$model$mtry, 30)
  })

  learner$param_set$values$mtry.ratio = 0
  capture.output({
    expect_equal(learner$train(task)$model$mtry, 1)
  })

  learner$param_set$values$mtry.ratio = 1
  capture.output({
    expect_equal(learner$train(task)$model$mtry, 60)
  })

  learner$param_set$values$mtry = 10
  expect_error(learner$train(task), "exclusive")

  learner$param_set$values$mtry.ratio = NULL
  capture.output({
    expect_equal(learner$train(task)$model$mtry, 10)
  })
})
