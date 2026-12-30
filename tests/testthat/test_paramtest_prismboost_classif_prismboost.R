skip_if_not_installed("reticulate")
skip_if_not_installed("callr")
skip_if_no_python_env("prismboost")

test_that("paramtest classif.prismboost and regr.prismboost", {
  expect_true(run_py_test("prismboost", function() {
    inspect = reticulate::import("inspect")
    prismboost = reticulate::import("prismboost")
    builtins = reticulate::import_builtins()
    py_params = function(fun) {
      unlist(reticulate::py_to_r(builtins$list(inspect$signature(fun)$parameters)))
    }
    # mimic an R function with the python arguments as formals, so that run_paramtest() can be used
    stub = function(py_args) {
      fun = function() NULL
      formals(fun) = stats::setNames(rep(list(quote(expr = )), length(py_args)), py_args)
      fun
    }
    report = function(paramtest) {
      if (!isTRUE(paramtest)) {
        collapse = mlr3misc::str_collapse
        sprintf("missing: %s; extra: %s", collapse(paramtest$missing), collapse(paramtest$extra))
      }
    }

    exclude = c(
      "X", # handled by mlr3
      "y", # handled by mlr3
      "sample_weight", # handled by mlr3 (belongs to the task)
      "eval_set", # validation is not supported yet
      "early_stopping_rounds", # needs eval_set
      "scale_pos_weight" # refers to the second sorted label instead of the positive class, use class_weight
    )

    for (id in c("classif.prismboost", "regr.prismboost")) {
      learner = lrn(id)
      estimator = if (id == "classif.prismboost") prismboost$PrismBoostClassifier else prismboost$PrismBoostRegressor
      # the constructor arguments and the arguments of fit() are both train parameters,
      # fit() is taken from the class, so its signature starts with self
      fun = stub(c(py_params(estimator), setdiff(py_params(estimator$fit), "self")))
      paramtest = run_paramtest(learner, fun, exclude, tag = "train")
      expect_true(isTRUE(paramtest), info = report(paramtest))

      # predict() takes only X
      expect_length(learner$param_set$ids(tags = "predict"), 0L)
    }
  }))
})
