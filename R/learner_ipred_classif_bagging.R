#' @title Classification Bagging Learner
#' @author Ahmed Qais
#' @name mlr_learners_classif.bagging
#'
#' @description
#' Bootstrap aggregating (bagging) of classification trees.
#' Calls `ipred::bagging()` from \CRANpkg{ipred} using decision trees
#' (\pkg{rpart}) as base learners
#' Regularization is controlled via the rpart control parameters:
#' `cp` (complexity parameter), `minsplit` (minimum observations to split),
#' and `maxdepth` (maximum tree depth). Increasing `cp` or `minsplit`,
#' or decreasing `maxdepth`, produces simpler trees and stronger regularization.
#'
#' @template learner
#' @templateVar id classif.bagging
#'
#'
#' @template seealso_learner
#' @template example
#'
#' @section Regularization:
#' Regularization is controlled through the \pkg{rpart} tree control parameters
#' passed to [rpart::rpart.control()]:
#' \describe{
#'   \item{maxdepth}{Maximum tree depth : Lower values produce simpler trees
#'     (stronger regularization). Must be between 1 and 30 (hard limit in
#'     \pkg{rpart} due to 32-bit node indexing). Typical search space: 1 to 30
#'     on a linear scale. Small values underfit, large values (default 30) let
#'     trees grow fully}
#'   \item{minsplit}{Minimum number of observations in a node to attempt a
#'     split. Higher values produce simpler trees. Typical search space: 1 to 40
#'     on a linear scale. Large values underfit}
#'   \item{cp}{Complexity parameter. A split is attempted only if it improves
#'     the overall fit by at least \code{cp}. Higher values produce simpler
#'     trees. Typical search space: 0.001 to 0.1 on a log scale. Large values
#'     underfit}
#' }
#'
#' @export

LearnerClassifBagging <- R6Class("LearnerClassifBagging",
  inherit = LearnerClassif,

  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class
    initialize = function() {
      ps = ps(
        nbagg = p_int(default = 25L, lower = 1L, tags = "train"),
        coob = p_lgl(default = FALSE, tags = "train"),
        minsplit = p_int(lower = 1L, tags = "train"),
        cp = p_dbl(lower = 0, upper = 1, tags = "train"),
        maxdepth = p_int(lower = 1L, upper = 30L, tags = "train")
      )

      super$initialize(
        id = "classif.bagging",
        packages = c("mlr3extralearners", "ipred", "rpart"),
        feature_types = c("logical", "integer", "numeric", "factor", "ordered"),
        predict_types = c("response", "prob"),
        param_set = ps,
        properties = c("twoclass", "multiclass"),
        man = "mlr3extralearners::mlr_learners_classif.bagging",
        label = "Bagging"
      )
    }
  ),

  private = list(
    .train = function(task) {
      pars = self$param_set$get_values(tags = "train")
      control_names = intersect(names(pars), c("minsplit", "cp", "maxdepth"))
      bagging_args = pars[setdiff(names(pars), control_names)]
      
      if (length(control_names) > 0) {
        control_vals = pars[control_names]
        control_vals$xval =0L 
        bagging_args$control = do.call(rpart::rpart.control, control_vals)
      }
      
      # Call ipred::bagging with dynamic arguments
      mlr3misc::invoke(
        ipred::bagging,
        formula = task$formula(),
        data = task$data(),
        .args = bagging_args
      )
    },

    .predict = function(task) {
      newdata = ordered_features(task, self)
      type = if (self$predict_type == "response") "class" else "prob"
      
      pred = stats::predict(self$model, newdata = newdata, type = type)
      
      if (self$predict_type == "response") {
        list(response = unname(pred))
      } else {
        list(prob = pred)
      }
    }
  )
)

.extralrns_dict$add("classif.bagging", LearnerClassifBagging)