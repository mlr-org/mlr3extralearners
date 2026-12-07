library(testthat)
library(mlr3)

test_that("learner is registered in mlr3 dictionary", {
  learner = lrn("classif.grf")
  expect_s3_class(learner, "LearnerClassifGrf")
  expect_identical(learner$id, "classif.grf")
  expect_true("num.trees" %in% learner$param_set$ids())
})

test_that("train and predict response on iris (multiclass)", {
  set.seed(1)
  task = tsk("iris")
  ids = partition(task, ratio = 0.7)
  learner = LearnerClassifGrf$new()
  learner$param_set$set_values(num.trees = 200)
  learner$train(task, row_ids = ids$train)
  expect_s3_class(learner$model, "probability_forest")

  pred = learner$predict(task, row_ids = ids$test)
  expect_s3_class(pred, "PredictionClassif")
  expect_length(pred$response, length(ids$test))
  expect_true(all(pred$response %in% task$class_names))
  # iris is an easy problem, the forest should be much better than chance
  expect_gt(pred$score(msr("classif.acc")), 0.85)
})

test_that("predicted probabilities are valid", {
  set.seed(2)
  task = tsk("iris")
  learner = lrn("classif.grf", num.trees = 100, predict_type = "prob")
  learner$train(task)
  pred = learner$predict(task)
  prob = pred$prob
  expect_equal(dim(prob), c(task$nrow, 3L))
  expect_identical(colnames(prob), task$class_names)
  expect_true(all(prob >= 0 & prob <= 1))
  expect_equal(unname(rowSums(prob)), rep(1, task$nrow), tolerance = 1e-6)
  # response is the class with the highest probability
  expect_identical(
    as.character(pred$response),
    colnames(prob)[max.col(prob, ties.method = "first")]
  )
})

test_that("works on a two-class task", {
  set.seed(3)
  task = tsk("german_credit")$select(c("age", "amount", "duration"))
  learner = lrn("classif.grf", num.trees = 100, predict_type = "prob")
  learner$train(task)
  pred = learner$predict(task)
  expect_equal(ncol(pred$prob), 2L)
  expect_identical(colnames(pred$prob), task$class_names)
})

test_that("seed hyper-parameter makes predictions reproducible", {
  task = tsk("iris")
  pred_with_seed = function() {
    learner = lrn("classif.grf", num.trees = 50, seed = 42L, predict_type = "prob")
    learner$train(task)$predict(task)$prob
  }
  expect_equal(pred_with_seed(), pred_with_seed())
})
