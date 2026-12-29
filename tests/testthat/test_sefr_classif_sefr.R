skip_if_not_installed("sefr")

test_that("autotest", {
  learner = lrn("classif.sefr")
  expect_learner(learner)
  result = run_autotest(learner)
  expect_true(result, info = result$error)
})

test_that("autotest with the linear discriminant second pass", {
  learner = lrn("classif.sefr", refine = TRUE)
  result = run_autotest(learner)
  expect_true(result, info = result$error)
})

test_that("weights are passed to sefr", {
  task = tsk("iris")
  weights = rep(c(1, 2, 3), 50L)
  data = cbind(task$data(), w = weights)
  task_w = as_task_classif(data, target = "Species", id = "iris_w")
  task_w$set_col_roles("w", "weights_learner")
  learner = lrn("classif.sefr")
  learner$train(task_w)
  model = sefr::sefr(as.matrix(task$data(cols = task$feature_names)), task$truth(), weights = weights)
  expect_equal(learner$model$weights, model$weights)
})

test_that("probabilities have one column per class", {
  task = tsk("iris")
  learner = lrn("classif.sefr", predict_type = "prob")
  prediction = learner$train(task)$predict(task)
  expect_setequal(colnames(prediction$prob), task$class_names)
  expect_equal(unname(rowSums(prediction$prob)), rep(1, task$nrow))
})
