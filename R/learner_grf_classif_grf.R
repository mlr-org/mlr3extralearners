#' @title Generalized Random Forest Classification Learner
#' @author JKPawa
#' @name mlr_learners_classif.grf
#'
#' @description
#' Generalized random forest for classification (probability forest).
#' Calls `grf::probability_forest()` from \CRANpkg{grf}.
#'
#' @section Custom mlr3 parameters:
#' - `sample.weights` is not exposed as a hyperparameter.
#'   Observation weights are taken from the task instead, see the `weights` property.
#'
#' @section Hyperparameters:
#' All hyperparameters are passed to `grf::probability_forest()`.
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
#' * `clusters`, `equalize.cluster.weights`: cluster-robust training,
#'   see [grf::probability_forest()].
#' * `compute.oob.predictions` (default `TRUE`): whether grf computes
#'   out-of-bag predictions during training. They are not used by this
#'   learner, `FALSE` saves time.
#' * `num.threads`: number of threads (default: all cores), for training
#'   and prediction. Only changes the computation time.
#' * `seed`: seed of grf. If not set, it is drawn from the R random
#'   number generator, so [set.seed()] also gives reproducible results.
#'
#' The most influential hyperparameters are `min.node.size`, `honesty`,
#' `sample.fraction` and `mtry`. Their best values depend on the data:
#' choose them by cross-validation, for example with `mlr3tuning::auto_tuner()` and
#' this search space:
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
#' `r format_bib("athey2019generalized")`
#'
#' @templateVar id classif.grf
#' @template learner
#'
#' @template seealso_learner
#' @template example
#' @export
LearnerClassifGRF = R6Class("LearnerClassifGRF",
  inherit = LearnerClassif,

  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      param_set = ps(
        num.trees = p_int(lower = 1L, default = 2000L, tags = "train"),
        clusters = p_uty(default = NULL, tags = "train"),
        equalize.cluster.weights = p_lgl(default = FALSE, tags = "train"),
        sample.fraction = p_dbl(lower = 0, upper = 1, default = 0.5, tags = "train"),
        mtry = p_int(lower = 1L, tags = "train"),
        min.node.size = p_int(lower = 1L, default = 5L, tags = "train"),
        honesty = p_lgl(default = TRUE, tags = "train"),
        honesty.fraction = p_dbl(lower = 0, upper = 1, default = 0.5, tags = "train"),
        honesty.prune.leaves = p_lgl(default = TRUE, tags = "train"),
        alpha = p_dbl(lower = 0, upper = 0.25, default = 0.05, tags = "train"),
        imbalance.penalty = p_dbl(lower = 0, default = 0, tags = "train"),
        ci.group.size = p_int(lower = 1L, default = 2L, tags = "train"),
        compute.oob.predictions = p_lgl(default = TRUE, tags = "train"),
        seed = p_int(tags = "train"),
        num.threads = p_int(lower = 1L, tags = c("train", "predict"))
      )

      super$initialize(
        id = "classif.grf",
        packages = c("mlr3extralearners", "grf"),
        feature_types = c("integer", "numeric"),
        predict_types = c("response", "prob"),
        param_set = param_set,
        properties = c("twoclass", "multiclass", "weights", "missings"),
        man = "mlr3extralearners::mlr_learners_classif.grf",
        label = "Generalized Random Forest"
      )
    }
  ),

  private = list(
    .train = function(task) {
      pars = self$param_set$get_values(tags = "train")

      invoke(
        grf::probability_forest,
        X = as.matrix(task$data(cols = task$feature_names)),
        Y = task$truth(),
        sample.weights = private$.get_weights(task),
        .args = pars
      )
    },

    .predict = function(task) {
      pars = self$param_set$get_values(tags = "predict")
      newdata = as.matrix(ordered_features(task, self))

      pred = invoke(predict, self$model, newdata = newdata, .args = pars)
      prob = pred$predictions
      colnames(prob) = self$model$class.names

      response = colnames(prob)[max.col(prob, ties.method = "first")]

      if (self$predict_type == "response") {
        list(response = response)
      } else {
        list(response = response, prob = prob)
      }
    }
  )
)

.extralrns_dict$add("classif.grf", LearnerClassifGRF)
