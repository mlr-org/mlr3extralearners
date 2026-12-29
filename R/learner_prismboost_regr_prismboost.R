#' @title PrismBoost Regression Learner
#' @author hamidkm9
#' @name mlr_learners_regr.prismboost
#'
#' @description
#' Gradient boosting with oblique trees for regression with the squared error loss.
#' At every node, a tree either splits on a single feature or on a linear SEFR direction fitted to the residuals,
#' whichever reduces the loss more.
#' Uses \CRANpkg{reticulate} to interface with the
#' [`prismboost`](https://github.com/PrismBoost/PrismBoost) Python package.
#'
#' @templateVar class LearnerRegrPrismBoost
#' @template sections_prismboost
#'
#' @templateVar id regr.prismboost
#' @template learner
#'
#' @references
#' `r format_bib("keshavarz_2020")`
#'
#' @template seealso_learner
#' @export
LearnerRegrPrismBoost = R6Class("LearnerRegrPrismBoost",
  inherit = LearnerRegr,
  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      param_set = ps(
        n_estimators = p_int(lower = 1L, default = "auto", special_vals = list("auto"), tags = "train"),
        learning_rate = p_dbl(lower = 0, default = "auto", special_vals = list("auto"), tags = "train"),
        max_depth = p_int(lower = 1L, default = "auto", special_vals = list("auto"), tags = "train"),
        min_samples_leaf = p_int(lower = 1L, default = "auto", special_vals = list("auto"), tags = "train"),
        min_samples_split = p_int(lower = 2L, default = "auto", special_vals = list("auto"), tags = "train"),
        subsample = p_dbl(lower = 0, upper = 1, default = "auto", special_vals = list("auto"), tags = "train"),
        split_mode = p_fct(
          levels = c("auto", "sefr_only", "axis_fallback", "hybrid_sampled", "hybrid"),
          default = "auto",
          tags = "train"
        ),
        reg_lambda = p_dbl(lower = 0, default = 0, tags = "train"),
        feature_screening = p_dbl(lower = 0, default = 3, special_vals = list("None"), tags = "train"),
        random_state = p_int(tags = "train"),
        use_cpp = p_lgl(tags = "train"),
        n_jobs = p_int(lower = 1L, special_vals = list(-1L), init = 1L, tags = c("train", "threads")),
        time_limit = p_dbl(lower = 0, tags = "train")
      )

      super$initialize(
        id = "regr.prismboost",
        packages = c("mlr3extralearners", "reticulate"),
        feature_types = c("logical", "integer", "numeric"),
        predict_types = "response",
        param_set = param_set,
        properties = c("weights", "marshal"),
        man = "mlr3extralearners::mlr_learners_regr.prismboost",
        label = "PrismBoost Regressor"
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
      assert_python_packages("prismboost")
      prismboost = reticulate::import("prismboost")
      pars = self$param_set$get_values(tags = "train")
      prismboost_fit(prismboost$PrismBoostRegressor, task, pars, private$.get_weights(task))
    },

    .predict = function(task) {
      assert_python_packages("prismboost")
      reticulate::import("prismboost")
      newdata = as_numeric_matrix(ordered_features(task, self))
      list(response = as.numeric(reticulate::py_to_r(self$model$fitted$predict(newdata))))
    }
  )
)

.extralrns_dict$add("regr.prismboost", LearnerRegrPrismBoost)
