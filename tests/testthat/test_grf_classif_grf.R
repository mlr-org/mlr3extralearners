skip_if_not_installed("grf")

test_that("autotest", {
  learner = lrn("classif.grf", num.trees = 50L, seed = 42L)
  expect_learner(learner)
  result = run_autotest(learner)
  expect_true(result, info = result$error)
})

test_that("predicted probabilities are valid", {
  task = tsk("iris")
  learner = lrn("classif.grf", num.trees = 50L, predict_type = "prob")
  learner$train(task)
  prob = learner$predict(task)$prob
  expect_identical(colnames(prob), task$class_names)
  expect_true(all(prob >= 0 & prob <= 1))
  expect_equal(unname(rowSums(prob)), rep(1, task$nrow), tolerance = 1e-6)
})

test_that("seed makes predictions reproducible", {
  task = tsk("sonar")
  learner = lrn("classif.grf", num.trees = 50L, seed = 42L, predict_type = "prob")
  p1 = learner$train(task)$predict(task)$prob
  p2 = learner$train(task)$predict(task)$prob
  expect_equal(p1, p2)
})