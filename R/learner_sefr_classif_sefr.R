#' @title Classification SEFR Learner
#' @author hamidkm9
#' @name mlr_learners_classif.sefr
#'
#' @description
#' Simple, effective, and fast linear classifier (SEFR).
#' SEFR fits a linear model in one pass over the data, without iterations, a learning rate, or tuning parameters.
#' Each feature weight compares the min-max scaled feature means of a class and of the other classes,
#' and multiclass tasks are handled one-vs-rest.
#' Calls `sefr::sefr()` from package 'sefr'.
#'
#' Class probabilities come from a closed-form calibration of the per-class scores,
#' or from the softmax of the linear discriminant scores when `refine` is `TRUE`.
#'
#' @section Installation:
#' Package 'sefr' is not on CRAN and has to be installed from GitHub via
#' `remotes::install_github("hamidkm9/sefr-r")`.
#'
#' @templateVar id classif.sefr
#' @template learner
#'
#' @references
#' `r format_bib("keshavarz_2020")`
#'
#' @template seealso_learner
#' @template example
#' @export
LearnerClassifSEFR = R6Class("LearnerClassifSEFR",
  inherit = LearnerClassif,
  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      param_set = ps(
        refine = p_lgl(default = FALSE, tags = "train")
      )

      super$initialize(
        id = "classif.sefr",
        packages = c("mlr3extralearners", "sefr"),
        feature_types = c("logical", "integer", "numeric"),
        predict_types = c("response", "prob"),
        param_set = param_set,
        properties = c("twoclass", "multiclass", "weights"),
        man = "mlr3extralearners::mlr_learners_classif.sefr",
        label = "Simple, Effective and Fast Linear Classifier"
      )
    }
  ),

  private = list(
    .train = function(task) {
      pars = self$param_set$get_values(tags = "train")

      invoke(
        sefr::sefr,
        x = as_numeric_matrix(task$data(cols = task$feature_names)),
        y = task$truth(),
        weights = private$.get_weights(task),
        .args = pars
      )
    },

    .predict = function(task) {
      newdata = as_numeric_matrix(ordered_features(task, self))

      if (self$predict_type == "response") {
        list(response = predict(self$model, newdata = newdata, type = "class"))
      } else {
        list(prob = predict(self$model, newdata = newdata, type = "prob"))
      }
    }
  )
)

.extralrns_dict$add("classif.sefr", LearnerClassifSEFR)
