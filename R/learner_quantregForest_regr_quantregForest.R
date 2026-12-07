#' @title Quantile Regression Forest Learner
#' @name mlr_learners_regr.quantregForest
#'
#' @description
#' Calls \code{quantregForest::quantregForest()}.
#' Returns conditional mean predictions; quantile predictions are not exposed.
#'
#' @templateVar id regr.quantregForest
#' @template learner
#' @template seealso_learner
#'
#' @section Regularization:
#' Larger \code{nodesize} values produce smaller trees and can cause underfitting.
#' The default is 5.
#' \code{mtry} controls the number of candidate features at each split.
#' Its default is \code{max(floor(p / 3), 1)} for \code{p} features.
#' \code{ntree} controls the number of trees (default: 500),
#' mainly affecting prediction stability rather than individual tree complexity.
#'
#' @examples
#' \dontrun{
#' set.seed(42)
#' task = mlr3::tsk("mtcars")
#' split = mlr3::partition(task)
#' tuned = mlr3tuning::auto_tuner(
#'   tuner = mlr3tuning::tnr("grid_search", resolution = 10),
#'   learner = mlr3::lrn("regr.quantregForest",
#'     nodesize = paradox::to_tune(1, 10)),
#'   resampling = mlr3::rsmp("cv", folds = 5),
#'   measure = mlr3::msr("regr.mse"),
#'   term_evals = 10
#' )
#' default = mlr3::lrn("regr.quantregForest")
#' tuned$train(task, row_ids = split$train)
#' default$train(task, row_ids = split$train)
#' # Compare held-out MSE; tuning does not guarantee improvement.
#' tuned$predict(task, row_ids = split$test)$score()
#' default$predict(task, row_ids = split$test)$score()
#' }
#'
#' @export
LearnerRegrQuantregForest = R6::R6Class(
  classname = "LearnerRegrQuantregForest",

  inherit = mlr3::LearnerRegr,

  public = list(
    #' @description
    #' Creates a new instance of this learner
    initialize = function() {
      param_set = paradox::ps(
        ntree = paradox::p_int(1, default = 500, tags = "train"),
        nodesize = paradox::p_int(1, default = 5, tags = "train"),
        mtry = paradox::p_int(1, tags = "train")
      )

      super$initialize(
        id = "regr.quantregForest",
        param_set = param_set,
        predict_types = "response",
        feature_types = c("integer", "numeric"),
        properties = character(),
        packages = c("mlr3extralearners", "quantregForest"),
        label = "Quantile Regression Forest",
        man = "mlr3extralearners::mlr_learners_regr.quantregForest"
      )
    }
  ),

  private = list(
    .train = function(task) {
      x = task$data(cols = task$feature_names)
      y = task$truth()
      train_params = self$param_set$get_values(tags = "train")
      do.call(quantregForest::quantregForest, c(list(x = as.data.frame(x), y = y), train_params))
    },

    .predict = function(task) {
      newdata = task$data(cols = task$feature_names)

      response = stats::predict(
        self$model,
        newdata = as.data.frame(newdata),
        what = function(x) {
          if (all(is.na(x))) {
            stop("NA values in prediction. Cannot compute mean.")
          }
          mean(x, na.rm = TRUE)
        }
      )

      list(response = response)
    }
  )
)


.extralrns_dict$add("regr.quantregForest", LearnerRegrQuantregForest)