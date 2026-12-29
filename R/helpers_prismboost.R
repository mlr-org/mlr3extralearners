# Builds the constructor arguments of a PrismBoost estimator and the arguments of its fit() method
# from the parameter values of the learner.
prismboost_args = function(pars) {
  if (identical(pars$feature_screening, "None")) {
    pars$feature_screening = reticulate::py_none()
  }
  # draw the seed from R's generator, so that set.seed() makes the subsampling reproducible
  pars$random_state = pars$random_state %??% sample.int(.Machine$integer.max, 1L)
  fit_names = "time_limit"
  list(
    estimator = pars[names(pars) %nin% fit_names],
    fit = pars[names(pars) %in% fit_names]
  )
}

prismboost_fit = function(estimator_class, task, pars, weights) {
  args = prismboost_args(pars)
  estimator = invoke(estimator_class, .args = args$estimator)
  y = task$truth()
  if (is.factor(y)) {
    y = as.character(y)
  }
  invoke(
    estimator$fit,
    X = as_numeric_matrix(task$data(cols = task$feature_names)),
    y = y,
    sample_weight = weights,
    .args = args$fit
  )
  structure(list(fitted = estimator), class = "prismboost_model")
}

#' @export
marshal_model.prismboost_model = function(model, inplace = FALSE, ...) {
  reticulate::py_require("prismboost")
  # pickle needs the classes importable to load the model
  reticulate::import("prismboost")
  pickle = reticulate::import("pickle")
  pickled = as.raw(pickle$dumps(model$fitted))
  structure(list(
    marshaled = pickled,
    packages = "mlr3extralearners"
  ), class = c("prismboost_model_marshaled", "marshaled"))
}

#' @export
unmarshal_model.prismboost_model_marshaled = function(model, inplace = FALSE, ...) {
  reticulate::py_require("prismboost")
  reticulate::import("prismboost")
  pickle = reticulate::import("pickle")
  fitted = pickle$loads(reticulate::r_to_py(model$marshaled))
  structure(list(fitted = fitted), class = "prismboost_model")
}
