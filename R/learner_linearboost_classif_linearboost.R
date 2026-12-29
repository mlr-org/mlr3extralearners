#' @title LinearBoost Classification Learner
#' @author hamidkm9
#' @name mlr_learners_classif.linearboost
#'
#' @description
#' Boosting of SEFR linear classifiers for binary classification.
#' The features are scaled first, then each stage fits a SEFR model, either to the pseudo-residuals of the log loss
#' (gradient boosting) or to the training data under the sample weights of AdaBoost.
#' Kernel approximations give non-linear decision boundaries.
#' Uses \CRANpkg{reticulate} to interface with the
#' [`linearboost`](https://github.com/LinearBoost/linearboost-classifier) Python package.
#'
#' @templateVar class LearnerClassifLinearBoost
#' @template sections_linearboost
#'
#' @section Custom mlr3 parameters:
#' - `class_weight` accepts `"balanced"` or a list of weights named by class label.
#' - `loss_function` is not exposed, because an R function passed to Python cannot be pickled when the model is
#'   marshaled.
#'
#' @templateVar id classif.linearboost
#' @template learner
#'
#' @references
#' `r format_bib("keshavarz_2020")`
#'
#' @template seealso_learner
#' @export
LearnerClassifLinearBoost = R6Class("LearnerClassifLinearBoost",
  inherit = LearnerClassif,
  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      param_set = ps(
        n_estimators = p_int(lower = 1L, default = 200L, tags = "train"),
        learning_rate = p_dbl(lower = 0, default = 0.1, tags = "train"),
        algorithm = p_fct(levels = c("SAMME", "SAMME.R"), default = "SAMME.R", tags = "train"),
        scaler = p_fct(
          levels = c(
            "minmax", "quantile-uniform", "quantile-normal", "normalizer-l1", "normalizer-l2", "normalizer-max",
            "standard", "power", "maxabs", "robust"
          ),
          default = "quantile-uniform",
          tags = "train"
        ),
        class_weight = p_uty(default = NULL, tags = "train", custom_check = function(x) {
          if (is.null(x) || identical(x, "balanced") || test_list(x, types = "numeric", names = "unique")) {
            TRUE
          } else {
            "class_weight must be NULL, \"balanced\", or a list of weights named by class label."
          }
        }),
        kernel = p_fct(levels = c("linear", "poly", "rbf", "sigmoid"), default = "linear", tags = "train"),
        gamma = p_dbl(lower = 0, tags = "train"),
        degree = p_int(lower = 1L, default = 3L, tags = "train"),
        coef0 = p_dbl(default = 1, tags = "train"),
        kernel_approx = p_fct(levels = c("rff", "nystrom"), tags = "train"),
        n_components = p_int(lower = 1L, default = 256L, tags = "train"),
        early_stopping = p_lgl(default = FALSE, tags = "train"),
        validation_fraction = p_dbl(lower = 0, upper = 1, default = 0.1, tags = "train"),
        n_iter_no_change = p_int(lower = 1L, default = 5L, tags = "train"),
        tol = p_dbl(lower = 0, default = 1e-4, tags = "train"),
        subsample = p_dbl(lower = 0, upper = 1, default = 1, tags = "train"),
        shrinkage = p_dbl(lower = 0, upper = 1, default = 1, tags = "train"),
        boosting_type = p_fct(levels = c("adaboost", "gradient"), default = "gradient", tags = "train")
      )
      param_set$add_dep("algorithm", "boosting_type", CondEqual$new("adaboost"))
      param_set$add_dep("validation_fraction", "early_stopping", CondEqual$new(TRUE))
      param_set$add_dep("n_iter_no_change", "early_stopping", CondEqual$new(TRUE))
      param_set$add_dep("tol", "early_stopping", CondEqual$new(TRUE))
      param_set$add_dep("degree", "kernel", CondEqual$new("poly"))
      param_set$add_dep("coef0", "kernel", CondAnyOf$new(c("poly", "sigmoid")))
      param_set$add_dep("gamma", "kernel", CondAnyOf$new(c("poly", "rbf", "sigmoid")))
      param_set$add_dep("kernel_approx", "kernel", CondAnyOf$new(c("poly", "rbf", "sigmoid")))
      param_set$add_dep("n_components", "kernel_approx", CondAnyOf$new(c("rff", "nystrom")))

      super$initialize(
        id = "classif.linearboost",
        packages = c("mlr3extralearners", "reticulate"),
        feature_types = c("logical", "integer", "numeric"),
        predict_types = c("response", "prob"),
        param_set = param_set,
        properties = c("twoclass", "weights", "marshal"),
        man = "mlr3extralearners::mlr_learners_classif.linearboost",
        label = "LinearBoost Classifier"
      )
    },

    #' @description
    #' Marshal the learner's model.
    #' @param ... (any)\cr
    #'   Additional arguments passed to [`mlr3::marshal_model()`][mlr3::marshaling()].
    marshal = function(...) {
      learner_marshal(.learner = self, ...)
    },

    #' @description
    #' Unmarshal the learner's model.
    #' @param ... (any)\cr
    #'   Additional arguments passed to [`mlr3::unmarshal_model()`][mlr3::marshaling()].
    unmarshal = function(...) {
      learner_unmarshal(.learner = self, ...)
    }
  ),

  active = list(
    #' @field marshaled (`logical(1)`)\cr
    #' Whether the learner has been marshaled.
    marshaled = function() {
      learner_marshaled(self)
    }
  ),

  private = list(
    .train = function(task) {
      assert_python_packages("linearboost")
      linearboost = reticulate::import("linearboost")

      pars = self$param_set$get_values(tags = "train")
      if (is.list(pars$class_weight)) {
        pars$class_weight = reticulate::dict(pars$class_weight)
      }

      estimator = invoke(linearboost$LinearBoostClassifier, .args = pars)
      estimator$fit(
        X = as_numeric_matrix(task$data(cols = task$feature_names)),
        y = as.character(task$truth()),
        sample_weight = private$.get_weights(task)
      )
      structure(list(fitted = estimator), class = "linearboost_model")
    },

    .predict = function(task) {
      assert_python_packages("linearboost")
      reticulate::import("linearboost")

      model = self$model$fitted
      newdata = as_numeric_matrix(ordered_features(task, self))

      if (self$predict_type == "response") {
        list(response = as.character(reticulate::py_to_r(model$predict(newdata))))
      } else {
        prob = reticulate::py_to_r(model$predict_proba(newdata))
        colnames(prob) = as.character(reticulate::py_to_r(model$classes_))
        list(prob = prob)
      }
    }
  )
)

.extralrns_dict$add("classif.linearboost", LearnerClassifLinearBoost)

#' @export
marshal_model.linearboost_model = function(model, inplace = FALSE, ...) {
  reticulate::py_require("linearboost")
  # pickle needs the classes importable to load the model
  reticulate::import("linearboost")
  pickle = reticulate::import("pickle")
  pickled = as.raw(pickle$dumps(model$fitted))
  structure(list(
    marshaled = pickled,
    packages = "mlr3extralearners"
  ), class = c("linearboost_model_marshaled", "marshaled"))
}

#' @export
unmarshal_model.linearboost_model_marshaled = function(model, inplace = FALSE, ...) {
  reticulate::py_require("linearboost")
  reticulate::import("linearboost")
  pickle = reticulate::import("pickle")
  fitted = pickle$loads(reticulate::r_to_py(model$marshaled))
  structure(list(fitted = fitted), class = "linearboost_model")
}
