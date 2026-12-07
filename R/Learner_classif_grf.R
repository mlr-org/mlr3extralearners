#' @title Classification Generalized Random Forest Learner
#' @author Jordan Pawa
#' @name mlr_learners_classif.grf
#'
#' @description
#' Probability forest for classification.
#' Calls [grf::probability_forest()] from package \CRANpkg{grf} for training
#' and its `predict()` method for prediction.
#' This learner follows the conventions of the
#' [mlr3extralearners](https://github.com/mlr-org/mlr3extralearners) package.
#'
#' @importFrom R6 R6Class
#' @importFrom grf probability_forest
#' @importFrom mlr3 LearnerClassif
#' @importFrom paradox ps p_int p_dbl p_lgl
#' @importFrom mlr3misc invoke
#' @importFrom stats predict
#' @export
LearnerClassifGrf = R6Class(
  "LearnerClassifGrf",
  inherit = LearnerClassif,
  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      # fmt: skip
      # nolint start
      ps = ps(
        alpha                = p_dbl(0, 0.25, default = 0.05, tags = "train"),
        ci.group.size        = p_int(1L, default = 2L, tags = "train"),
        honesty              = p_lgl(default = TRUE, tags = "train"),
        honesty.fraction     = p_dbl(0, 1, default = 0.5, tags = "train"),
        honesty.prune.leaves = p_lgl(default = TRUE, tags = "train"),
        imbalance.penalty    = p_dbl(0, default = 0, tags = "train"),
        min.node.size        = p_int(1L, default = 5L, tags = "train"),
        mtry                 = p_int(1L, tags = "train"),
        num.threads          = p_int(1L, tags = c("train", "predict", "threads")),
        num.trees            = p_int(1L, default = 2000L, tags = "train"),
        sample.fraction      = p_dbl(0, 1, default = 0.5, tags = "train"),
        seed                 = p_int(tags = "train")
      )
      # nolint end

      super$initialize(
        id = "classif.grf",
        param_set = ps,
        predict_types = c("response", "prob"),
        feature_types = c("integer", "numeric"),
        properties = c("twoclass", "multiclass"),
        packages = "grf",
        label = "Generalized Random Forest",
        man = "grflearner::mlr_learners_classif.grf"
      )
    }
  ),

  private = list(
    .train = function(task) {
      data = as.matrix(task$data(cols = task$feature_names))
      target = task$truth()
      pv = self$param_set$get_values(tags = "train")

      invoke(grf::probability_forest, X = data, Y = target, .args = pv)
    },

    .predict = function(task) {
      newdata = as.matrix(task$data(cols = self$state$feature_names))
      pv = self$param_set$get_values(tags = "predict")

      prob = invoke(predict, self$model, newdata = newdata, .args = pv)$predictions
      colnames(prob) = self$model$class.names

      if (self$predict_type == "response") {
        response = colnames(prob)[max.col(prob, ties.method = "random")]
        result = list(response = response)
      } else {
        result = list(prob = prob)
      }
      result
    }
  )
)

.onLoad = function(libname, pkgname) {
  # register the learner so that lrn("classif.grf") works
  mlr3::mlr_learners$add("classif.grf", LearnerClassifGrf)
}
