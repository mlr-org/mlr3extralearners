skip_if_not_installed("reticulate")
skip_if_not_installed("callr")
skip_if_no_python_env("prismboost")

test_that("autotest", {
  expect_true(run_py_test("prismboost", function() {
    learner = lrn("regr.prismboost", n_estimators = 50L)
    expect_learner(learner)
    result = run_autotest(learner)
    expect_true(result, info = result$error)
  }))
})

test_that("marshaling works for regr.prismboost", {
  expect_true(run_py_test("prismboost", function() {
    learner = lrn("regr.prismboost", n_estimators = 20L)
    task = tsk("mtcars")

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
