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
#' @section Dictionary:
#' This [mlr3::Learner] can be instantiated via [mlr3::lrn()]:
#' ```
#' lrn("classif.grf")
#' ```
#'
#' @section Meta Information:
#' * Task type: \dQuote{classif}
#' * Predict Types: \dQuote{response}, \dQuote{prob}
#' * Feature Types: \dQuote{integer}, \dQuote{numeric}
#' * Required Packages: \CRANpkg{mlr3}, \CRANpkg{grf}
#'
#' @section Parameters:
#' All parameters are passed to [grf::probability_forest()], see its
#' documentation for details. `num.threads` is also used for prediction.
#'
#' @section Regularization:
#' A forest overfits when its trees fit the training data too closely.
#' These hyper-parameters control how much each tree, and so the forest,
#' is regularized:
#' * `min.node.size` (default 5): target minimum number of observations
#'   in each leaf. Larger values give shallower trees and smoother
#'   probabilities: more regularization.
#' * `sample.fraction` (default 0.5): fraction of the training data used
#'   to grow each tree. Smaller values give more diverse trees and more
#'   regularization. With the default `ci.group.size = 2`, it must be at
#'   most 0.5; set `ci.group.size = 1` to tune it above 0.5.
#' * `mtry`: number of variables tried for each split. Smaller values
#'   give more random, less correlated trees.
#' * `honesty` (default `TRUE`), `honesty.fraction` (default 0.5) and
#'   `honesty.prune.leaves` (default `TRUE`): with honest splitting, one
#'   part of the sample of each tree is used to choose the splits, and
#'   the other part to estimate the class probabilities in the leaves.
#'   This reduces overfitting, but each part has fewer observations, so
#'   on small data sets `honesty = FALSE` can give a smaller error.
#' * `alpha` (default 0.05) and `imbalance.penalty` (default 0): control
#'   the maximum imbalance of a split, and how much imbalanced splits are
#'   penalized. Larger values give more balanced splits.
#'
#' `num.trees` is not a regularization parameter: more trees reduce the
#' variance of the predictions without increasing overfitting, at the
#' cost of computation time.
#'
#' The best values depend on the data, so they can be chosen by
#' cross-validation with [mlr3tuning::auto_tuner()], see the examples.
#'
#' @references
#' Athey S, Tibshirani J, Wager S (2019).
#' \dQuote{Generalized random forests.}
#' *The Annals of Statistics*, **47**(2), 1148--1178.
#' \doi{10.1214/18-AOS1709}
#'
#' @examples
#' library(mlr3)
#' learner = lrn("classif.grf", num.trees = 100)
#' print(learner)
#' task = tsk("iris")
#' ids = partition(task)
#' learner$train(task, row_ids = ids$train)
#' print(learner$model)
#' predictions = learner$predict(task, row_ids = ids$test)
#' predictions$score()
#'
#' # Tuning the regularization hyper-parameters with auto_tuner():
#' # the values are chosen by an internal 3-fold cross-validation on the
#' # train set, then the learner is compared with the default values.
#' library(mlr3tuning)
#' task = tsk("sonar")
#' set.seed(1)
#' ids = partition(task, ratio = 0.7)
#'
#' learner_default = lrn("classif.grf", num.trees = 100)
#' learner_tuned = auto_tuner(
#'   tuner = tnr("random_search"),
#'   learner = lrn("classif.grf", num.trees = 100, ci.group.size = 1,
#'     honesty = to_tune(),
#'     min.node.size = to_tune(1, 30),
#'     sample.fraction = to_tune(0.3, 0.9)),
#'   resampling = rsmp("cv", folds = 3),
#'   measure = msr("classif.ce"),
#'   term_evals = 10)
#'
#' learner_default$train(task, row_ids = ids$train)
#' learner_tuned$train(task, row_ids = ids$train)
#'
#' learner_tuned$tuning_result[, .(honesty, min.node.size, sample.fraction)]
#'
#' c(
#'   default = learner_default$predict(task, ids$test)$score(msr("classif.ce")),
#'   tuned = learner_tuned$predict(task, ids$test)$score(msr("classif.ce")))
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
