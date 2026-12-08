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
#' @section Hyperparameters:
#' All hyperparameters are passed to [grf::probability_forest()].
#' "More regularization" means simpler trees: less overfitting, but
#' underfitting if too strong.
#'
#' **Size and randomness of the trees**
#' * `min.node.size` (default 5): minimum number of observations in a
#'   leaf. Main regularization hyperparameter: small values give deep
#'   trees (overfitting), large values shallow trees (underfitting).
#'   *Good choices:* 1 to 10; up to 50 for noisy labels. Tune on a log
#'   scale.
#' * `sample.fraction` (default 0.5): fraction of the data used to grow
#'   each tree. Smaller values give more diverse trees (more
#'   regularization). Must be at most 0.5 if `ci.group.size = 2`.
#'   *Good choices:* 0.3 to 0.9 with `ci.group.size = 1`; larger values
#'   often help on small data sets.
#' * `mtry` (default `min(ceiling(sqrt(p) + 20), p)`, so all `p`
#'   features if `p` is at most about 25): number of variables tried for
#'   each split. Smaller values give more random trees (more
#'   regularization) and faster training.
#'   *Good choices:* between `sqrt(p)` and `p`.
#' * `num.trees` (default 2000): number of trees. Not a regularization
#'   hyperparameter: more trees give more stable predictions, without
#'   more overfitting, but take more time.
#'   *Good choices:* do not tune; 500 is often enough.
#'
#' **Honesty**
#' * `honesty` (default `TRUE`): one part of the sample of each tree
#'   chooses the splits, the other estimates the leaf probabilities.
#'   Strong regularization, but each part has fewer observations.
#'   *Good choices:* `TRUE` for large data sets, often `FALSE` for small
#'   ones (a few hundred observations). Worth tuning.
#' * `honesty.fraction` (default 0.5): fraction of the sample used to
#'   choose the splits.
#'   *Good choices:* 0.5 to 0.8; larger values for small data sets.
#' * `honesty.prune.leaves` (default `TRUE`): prune the leaves which are
#'   empty in the estimation part.
#'   *Good choices:* `TRUE`; `FALSE` may help on small data sets, with
#'   more trees.
#'
#' **Balance of the splits**
#' * `alpha` (default 0.05, between 0 and 0.25): each child node must
#'   contain at least a fraction `alpha` of its parent. Larger values
#'   give more balanced splits (more regularization).
#'   *Good choices:* default; tune between 0 and 0.25 if needed.
#' * `imbalance.penalty` (default 0): penalty for splits with a very
#'   small child. Larger values give more balanced splits.
#'   *Good choices:* default 0.
#'
#' **Other hyperparameters**
#' * `ci.group.size` (default 2): trees per subsample, only used by grf
#'   for variance estimates, which this learner does not return.
#'   *Good choices:* 1, which also allows `sample.fraction > 0.5`.
#' * `num.threads`: number of threads (default: all cores), for training
#'   and prediction. Only changes the computation time.
#' * `seed`: seed of grf. If not set, it is drawn from the R random
#'   number generator, so [set.seed()] also gives reproducible results.
#'
#' @section Regularization and tuning:
#' The most influential hyperparameters are `min.node.size`, `honesty`,
#' `sample.fraction` and `mtry`. Their best values depend on the data:
#' choose them by cross-validation with [mlr3tuning::auto_tuner()] (see
#' the examples), for example with this search space:
#' ```
#' lrn("classif.grf", ci.group.size = 1,
#'   honesty = to_tune(),
#'   min.node.size = to_tune(1, 50, logscale = TRUE),
#'   sample.fraction = to_tune(0.3, 0.9))
#' ```
#' plus `mtry` if there are many features. Keep `num.trees` fixed (100
#' to 500 trees to save time).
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
#' lgr::get_logger("bbotk")$set_threshold("warn")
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
#' # Selected hyper-parameters
#' learner_tuned$tuning_result[, .(honesty, min.node.size, sample.fraction)]
#'
#' # Test error rate: default vs tuned hyper-parameters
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