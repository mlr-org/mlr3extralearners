skip_if_not_installed("reticulate")
skip_if_not_installed("callr")
skip_if_no_python_env("linearboost")

test_that("paramtest classif.linearboost", {
  expect_true(run_py_test("linearboost", function() {
    learner = lrn("classif.linearboost")
    inspect = reticulate::import("inspect")
    linearboost = reticulate::import("linearboost")
    builtins = reticulate::import_builtins()
    signature = inspect$signature(linearboost$LinearBoostClassifier)
    py_args = unlist(reticulate::py_to_r(builtins$list(signature$parameters)))

    # mimic an R function with the python arguments as formals, so that run_paramtest() can be used
    fun = function() NULL
    formals(fun) = stats::setNames(rep(list(quote(expr = )), length(py_args)), py_args)

    exclude = c(
      "loss_function" # an R function passed to python cannot be pickled for marshaling
    )
    paramtest = run_paramtest(learner, fun, exclude, tag = "train")
    collapse = mlr3misc::str_collapse
    expect_true(isTRUE(paramtest), info = if (!isTRUE(paramtest)) {
      sprintf("missing: %s; extra: %s", collapse(paramtest$missing), collapse(paramtest$extra))
    })

    # fit() takes only X, y, and sample_weight, and predict() only X
    expect_length(learner$param_set$ids(tags = "predict"), 0L)
  }))
})
