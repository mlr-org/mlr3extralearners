skip_if_not_installed("tree")

test_that("autotest", {
  learner = lrn("classif.tree")
  expect_learner(learner)
  # tree::tree() fails with non-ASCII feature names
  result = run_autotest(learner, exclude = "utf8_feature_names")
  expect_true(result, info = result$error)
})

test_that("LearnerClassifTree predicts something on a given dataset (iris)", {
  task = tsk("iris")
  learner = lrn("classif.tree")
  learner$train(task)
  pred = learner$predict(task)
  expect_identical(length(pred$response), task$nrow)
  expect_identical(levels(pred$response), task$class_names)
})

test_that("LearnerClassifTree predicts with other hyperparameters (predict_type = prob, split = gini)", {
  task = tsk("iris")
  learner = lrn("classif.tree")
  learner$predict_type = "prob"
  learner$param_set$values = list(split = "gini")
  learner$train(task)
  pred = learner$predict(task)
  expect_identical(dim(pred$prob), c(task$nrow, length(task$class_names)))
  expect_identical(colnames(pred$prob), task$class_names)
})