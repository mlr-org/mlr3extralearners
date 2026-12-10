skip_if_not_installed("randomForestSRC")
test_that("autotest", {
  withr::local_seed(1)
  learner = lrn("classif.rfsrc", ntree = 100, importance = "random", na.action = "na.impute", var.used = "all.trees")
  expect_learner(learner)

  result = run_autotest(learner, exclude = "uf8_feature_names")
  expect_true(result, info = result$error)
})

test_that("importance/selected", {
  withr::local_seed(1L)
  task = tsk("iris")
  learner = lrn("classif.rfsrc", ntree = 20)
  learner$train(task)

  expect_error(learner$importance(), "Set 'importance'")
  expect_error(learner$selected_features(), "Set parameter 'var.used'")

  learner$param_set$set_values(var.used = "all.trees", ntree = 1L, nodedepth = 1L)
  test_rows = head(task$row_ids, 5L)
  learner$train(task, row_ids = setdiff(task$row_ids, test_rows))
  split_counts = learner$model$var.used
  expect_true(any(split_counts == 0L))
  expect_equal(sum(split_counts > 0L), 1L)
  expect_identical(learner$selected_features(), names(split_counts)[split_counts > 0L])
  expect_identical(learner$predict(task, row_ids = test_rows)$row_ids, test_rows)
})

test_that("proximity and distance matrices are computed during training only", {
  withr::local_seed(42L)
  data = iris
  data[1L, 1L] = NA_real_
  task = as_task_classif(data, target = "Species")
  test_rows = task$row_ids[1:5]
  learner = lrn(
    "classif.rfsrc", ntree = 8L, na.action = "na.impute", proximity = "inbag", distance = "all"
  )
  learner$train(task, row_ids = setdiff(task$row_ids, test_rows))

  expect_false(is.null(learner$model$proximity))
  expect_false(is.null(learner$model$distance))
  prediction = learner$predict(task, row_ids = test_rows)
  expect_identical(prediction$row_ids, test_rows)
  expect_false(anyNA(prediction$response))
})

test_that("convert_ratio", {
  task = tsk("sonar")
  learner = lrn("classif.rfsrc", ntree = 5, mtry.ratio = .5)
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
