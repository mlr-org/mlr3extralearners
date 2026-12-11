skip_if_not_installed("arulesCBA")

test_that("autotest", {
  learner = lrn("classif.cba")
  expect_learner(learner)
  result = run_autotest(learner)
  expect_true(result, info = result$error)
})

test_that("predictions on iris are better than featureless", {
  task = tsk("iris")
  is_train = seq_len(task$nrow) %% 2 == 1
  learner = lrn("classif.cba")
  learner$train(task, row_ids = which(is_train))
  prediction = learner$predict(task, row_ids = which(!is_train))
  expect_true(all(prediction$response %in% task$class_names))
  expect_lt(prediction$score(msr("classif.ce")), 0.15)
})
