skip_if_not_installed("reticulate")
skip_if_not_installed("callr")
skip_if_no_python_env("linearboost")

test_that("autotest", {
  expect_true(run_py_test("linearboost", function() {
    learner = lrn("classif.linearboost")
    expect_learner(learner)
    result = run_autotest(learner)
    expect_true(result, info = result$error)
  }))
})

test_that("marshaling works for classif.linearboost", {
  expect_true(run_py_test("linearboost", function() {
    learner = lrn("classif.linearboost", predict_type = "prob")
    task = tsk("sonar")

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
  expect_true(run_py_test("linearboost", function() {
    task = tsk("sonar")

    # probabilities have one column per class, named by the class labels
    learner = lrn("classif.linearboost", predict_type = "prob")
    prediction = learner$train(task)$predict(task)
    expect_setequal(colnames(prediction$prob), task$class_names)
    expect_gt(prediction$score(msr("classif.acc")), 0.8)

    # class weights are passed as a dict named by the class labels
    learner = lrn("classif.linearboost", class_weight = list(M = 1, R = 3))
    learner$train(task)
    expect_equal(reticulate::py_to_r(learner$model$fitted$class_weight), list(M = 1, R = 3))

    # the adaboost variant and a kernel approximation work
    learner = lrn("classif.linearboost", boosting_type = "adaboost", algorithm = "SAMME", kernel = "rbf",
      kernel_approx = "nystrom", n_components = 32L)
    expect_prediction(learner$train(task)$predict(task))
  }))
})
