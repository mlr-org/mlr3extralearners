#' @title PrismBoost Classification Learner
#' @author hamidkm9
#' @name mlr_learners_classif.prismboost
#'
#' @description
#' Gradient boosting with oblique trees.
#' At every node, a tree either splits on a single feature or on a linear SEFR direction fitted to the pseudo-residuals,
#' whichever reduces the loss more.
#' Leaves hold Newton steps of the (multinomial) logistic loss.
#' Uses \CRANpkg{reticulate} to interface with the
#' [`prismboost`](https://github.com/PrismBoost/PrismBoost) Python package.
#'
#' @templateVar class LearnerClassifPrismBoost
#' @template sections_prismboost
#'
#' @templateVar id classif.prismboost
#' @template learner
#'
#' @references
#' `r format_bib("keshavarz_2020")`
#'
#' @template seealso_learner
#' @export
LearnerClassifPrismBoost = R6Class("LearnerClassifPrismBoost",
  inherit = LearnerClassif,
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
        class_weight = p_uty(default = NULL, tags = "train", custom_check = function(x) {
          if (is.null(x) || identical(x, "balanced") || test_list(x, types = "numeric", names = "unique")) {
            TRUE
          } else {
            "class_weight must be NULL, \"balanced\", or a list of weights named by class label."
          }
        }),
        split_mode = p_fct(
          levels = c("auto", "sefr_only", "axis_fallback", "hybrid_sampled", "hybrid"),
          default = "auto",
          tags = "train"
        ),
        reg_lambda = p_dbl(lower = 0, default = 0, tags = "train"),
        feature_screening = p_dbl(lower = 0, default = 3, special_vals = list("None"), tags = "train"),
        second_order = p_lgl(default = TRUE, tags = "train"),
        random_state = p_int(tags = "train"),
        use_cpp = p_lgl(tags = "train"),
        n_jobs = p_int(lower = 1L, special_vals = list(-1L), init = 1L, tags = c("train", "threads")),
        time_limit = p_dbl(lower = 0, tags = "train")
      )

      super$initialize(
        id = "classif.prismboost",
        packages = c("mlr3extralearners", "reticulate"),
        feature_types = c("logical", "integer", "numeric"),
        predict_types = c("response", "prob"),
        param_set = param_set,
        properties = c("twoclass", "multiclass", "weights", "marshal"),
        man = "mlr3extralearners::mlr_learners_classif.prismboost",
        label = "PrismBoost Classifier"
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
      if (is.list(pars$class_weight)) {
        pars$class_weight = reticulate::dict(pars$class_weight)
      }

      prismboost_fit(prismboost$PrismBoostClassifier, task, pars, private$.get_weights(task))
    },

    .predict = function(task) {
      assert_python_packages("prismboost")
      reticulate::import("prismboost")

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

.extralrns_dict$add("classif.prismboost", LearnerClassifPrismBoost)
