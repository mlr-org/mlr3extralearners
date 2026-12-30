skip_if_not_installed("reticulate")
skip_if_not_installed("callr")
skip_if_no_python_env("prismboost")

test_that("autotest", {
  expect_true(run_py_test("prismboost", function() {
    learner = lrn("classif.prismboost", n_estimators = 50L)
    expect_learner(learner)
    result = run_autotest(learner)
    expect_true(result, info = result$error)
  }))
})

test_that("marshaling works for classif.prismboost", {
  expect_true(run_py_test("prismboost", function() {
    learner = lrn("classif.prismboost", n_estimators = 20L, predict_type = "prob")
    task = tsk("iris")

    learner$train(task)
    pred = learner$predict(task)
    class_prev = class(learner$model)

    expect_false(learner$marshaled)
    expect_invisible(learner$marshal())
    expect_true(is_marshaled_model(learner$model))
    # python pointers change after unpickling, so the predictions are compared instead of the models
    expect_invisible(learner$unmarshal())
    expect_equal(learner$predict(task), pred)
    expect_false(learner$marshaled)
    expect_equal(class(learner$model), class_prev)
  }))
})

test_that("other tests", {
  expect_true(run_py_test("prismboost", function() {
    task = tsk("iris")

    # probabilities have one column per class, named by the class labels
    learner = lrn("classif.prismboost", n_estimators = 20L, predict_type = "prob")
    prediction = learner$train(task)$predict(task)
    expect_setequal(colnames(prediction$prob), task$class_names)
    expect_equal(unname(rowSums(prediction$prob)), rep(1, task$nrow), tolerance = 1e-6)

    # without random_state, the seed comes from R, so set.seed() makes the subsampling reproducible
    learner = lrn("classif.prismboost", n_estimators = 20L, subsample = 0.5, predict_type = "prob")
    set.seed(1L)
    p1 = learner$train(task)$predict(task)$prob
    set.seed(1L)
    p2 = learner$train(task)$predict(task)$prob
    expect_equal(p1, p2)

    # the special values are converted, and the class weights are passed as a dict
    learner = lrn("classif.prismboost", n_estimators = 10L, feature_screening = "None", learning_rate = "auto",
      class_weight = list(setosa = 1, versicolor = 2, virginica = 2))
    learner$train(task)
    fitted = learner$model$fitted
    expect_null(reticulate::py_to_r(fitted$feature_screening))
    expect_equal(reticulate::py_to_r(fitted$class_weight), list(setosa = 1, versicolor = 2, virginica = 2))
    expect_identical(reticulate::py_to_r(fitted$n_jobs), 1L)
  }))
})
