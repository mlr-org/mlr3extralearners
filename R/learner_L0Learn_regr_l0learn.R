#' @title Regression L0-Regularized Learner
#' @author AymaneJoestar
#' @name mlr_learners_regr.l0learn
#'
#' @description
#' Sparse linear regression with an L0 penalty, optionally combined with an L1 or L2 penalty.
#' Calls [L0Learn::L0Learn.cvfit()] from \CRANpkg{L0Learn} with the squared error loss.
#' The penalty parameters `lambda` and `gamma` are chosen by the internal cross-validation of
#' [L0Learn::L0Learn.cvfit()], and the selected pair is used for prediction.
#'
#' @section Regularization hyperparameters:
#' The objective is the squared error plus `lambda * ||beta||_0`,
#' plus `gamma * ||beta||_1` for `penalty = "L0L1"` or `gamma * ||beta||_2^2` for `penalty = "L0L2"`.
#' Larger values of `lambda` and `gamma` give a stronger regularization and a simpler model.
#' - `lambda` is not a parameter of the learner.
#'   L0Learn computes a decreasing path of `nLambda` values (default 100),
#'   from the smallest value that gives the empty model down to the value whose support exceeds `maxSuppSize`,
#'   and the internal cross-validation picks one value on this path.
#'   The path spans several orders of magnitude, so it is a log scale.
#'   L0Learn normalizes the data, so the path hardly depends on the scale of the target:
#'   it typically starts between 0.1 and 1 and goes down to `1e-10` or less,
#'   and the selected value is often between `1e-4` and `1e-2`.
#'   Large values lead to underfitting (the empty model fits only the intercept),
#'   small values to overfitting (many non-zero coefficients).
#'   A custom path can be given with `lambdaGrid`, a list of strictly decreasing positive vectors,
#'   for example `list(10^seq(0, -4, length.out = 50))`.
#' - `gamma` is used by the `"L0L1"` and `"L0L2"` penalties only.
#'   L0Learn uses `nGamma` values (default 10) spaced on a log scale between `gammaMax` (default 10)
#'   and `gammaMin` (default `1e-4`), and the internal cross-validation picks one of them.
#'   Typical values range from `1e-4` to `10`, and extreme values from `1e-6` to `100`.
#'   Tune it on a log scale.
#'   Large values lead to underfitting (strong shrinkage of the coefficients),
#'   small values to overfitting (close to the pure L0 penalty, unstable when the features are correlated).
#'   With `nGamma = 1L` only `gamma = gammaMax` is used, which makes it possible to tune `gammaMax` directly,
#'   as in the example below.
#' - `maxSuppSize` (default 100) is the largest number of non-zero coefficients on the path,
#'   so it bounds the complexity of the selected model.
#'   Useful values range from 1 to the number of features, on a linear scale.
#'   Small values lead to underfitting, while large values allow less sparse models,
#'   and overfitting if the internal cross-validation selects one of them.
#' - `penalty` (default `"L0"`) chooses the penalty, see above.
#'
#' @section Custom mlr3 parameters:
#' - `selection` (default `"min"`) defines how the `(lambda, gamma)` pair is chosen.
#'   With `"min"` the pair with the smallest mean cross-validated error is used.
#'   When several values are tied, the smallest `lambda` (the largest support) is used.
#'   With `"1se"` the learner keeps the `gamma` of the minimum,
#'   then takes the model with the smallest support among those whose mean cross-validated error is within one
#'   standard error of the minimum.
#'   The standard error is the standard deviation of the fold errors at the minimum divided by `sqrt(nFolds)`.
#'
#' @section Cross-validation folds:
#' L0Learn cannot split every number of rows `n` into every number of folds `nFolds`.
#' When `ceiling(n / nFolds) * (nFolds - 1) >= n` it either fails or returns only `NaN` cross-validation errors,
#' for example with the default `nFolds = 10` on the 32 rows of `tsk("mtcars")`.
#' The learner then stops with an informative error, and another value of `nFolds` must be chosen.
#'
#' @section Random numbers:
#' [L0Learn::L0Learn.cvfit()] calls `set.seed(seed)` to build the folds.
#' The learner restores the state of the random number generator after training.
#'
#' @templateVar id regr.l0learn
#' @template learner
#'
#' @references
#' `r format_bib("hazimeh2020fast")`
#'
#' @importFrom withr with_preserve_seed
#' @export
#' @template seealso_learner
#' @examplesIf learner_is_runnable("regr.l0learn") && mlr3misc::require_namespaces("mlr3tuning", quietly = TRUE)
#' library(mlr3tuning)
#' set.seed(1)
#' task = tsk("mtcars")
#'
#' # default regularization, with 3 internal folds because 10 folds fail on 32 rows
#' learner = lrn("regr.l0learn", nFolds = 3L)
#' learner$train(task)
#' learner$selected_features()
#'
#' # tune the L2 penalty on a log scale
#' tuned = auto_tuner(
#'   tuner = tnr("grid_search", resolution = 6L),
#'   learner = lrn("regr.l0learn", nFolds = 3L, penalty = "L0L2", nGamma = 1L,
#'     gammaMax = to_tune(1e-3, 1e2, logscale = TRUE)),
#'   resampling = rsmp("cv", folds = 3L),
#'   measure = msr("regr.mse")
#' )
#'
#' # compare the test error of both learners
#' design = benchmark_grid(task, list(learner, tuned), rsmp("cv", folds = 3L))
#' bmr = benchmark(design)
#' bmr$aggregate(msr("regr.mse"))[, c("learner_id", "regr.mse")]
LearnerRegrL0Learn = R6Class("LearnerRegrL0Learn",
  inherit = LearnerRegr,
  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      gamma_depends = quote(penalty %in% c("L0L1", "L0L2"))
      param_set = ps(
        penalty = p_fct(c("L0", "L0L1", "L0L2"), default = "L0", tags = "train"),
        algorithm = p_fct(c("CD", "CDPSI"), default = "CD", tags = "train"),
        maxSuppSize = p_int(lower = 1L, default = 100L, tags = "train"),
        nLambda = p_int(lower = 1L, default = 100L, tags = "train"),
        nGamma = p_int(lower = 1L, default = 10L, tags = "train", depends = gamma_depends),
        gammaMax = p_dbl(lower = 0, default = 10, tags = "train", depends = gamma_depends),
        gammaMin = p_dbl(lower = 0, default = 1e-4, tags = "train", depends = gamma_depends),
        partialSort = p_lgl(default = TRUE, tags = "train"),
        maxIters = p_int(lower = 1L, default = 200L, tags = "train"),
        rtol = p_dbl(lower = 0, upper = 1 - 1e-8, default = 1e-6, tags = "train"),
        atol = p_dbl(lower = 0, default = 1e-9, tags = "train"),
        activeSet = p_lgl(default = TRUE, tags = "train"),
        activeSetNum = p_int(lower = 1L, default = 3L, tags = "train"),
        maxSwaps = p_int(lower = 1L, default = 100L, tags = "train"),
        scaleDownFactor = p_dbl(lower = 0, upper = 1, default = 0.8, tags = "train"),
        screenSize = p_int(lower = 1L, default = 1000L, tags = "train"),
        lambdaGrid = p_uty(default = list(), tags = "train", custom_check = crate(l0learn_check_grid)),
        nFolds = p_int(lower = 2L, default = 10L, tags = "train"),
        seed = p_int(default = 1L, tags = "train"),
        excludeFirstK = p_int(lower = 0L, default = 0L, tags = "train"),
        intercept = p_lgl(default = TRUE, tags = "train"),
        lows = p_dbl(upper = 0, default = -Inf, tags = "train"),
        highs = p_dbl(lower = 0, default = Inf, tags = "train"),
        selection = p_fct(c("min", "1se"), default = "min", tags = "train")
      )

      super$initialize(
        id = "regr.l0learn",
        packages = c("mlr3extralearners", "L0Learn"),
        feature_types = c("integer", "numeric"),
        predict_types = "response",
        param_set = param_set,
        properties = "selected_features",
        man = "mlr3extralearners::mlr_learners_regr.l0learn",
        label = "L0-Regularized Regression"
      )
    },

    #' @description
    #' Returns the names of the features with a non-zero coefficient at the selected `(lambda, gamma)` pair.
    #' @return `character()`.
    selected_features = function() {
      if (is.null(self$model)) {
        stopf("No model stored")
      }
      self$state$feature_names[l0learn_coef(self$model)$beta != 0]
    }
  ),

  private = list(
    .train = function(task) {
      feature_mat = as_numeric_matrix(task$data(cols = task$feature_names))
      param_vals = self$param_set$get_values(tags = "train")
      selection = param_vals$selection %??% "min"
      param_vals$selection = NULL
      cvfit_args = l0learn_prepare_args(param_vals, ncol(feature_mat))
      cv_fit = l0learn_cvfit(feature_mat, task$truth(), cvfit_args)
      l0learn_select(cv_fit, selection, cvfit_args$nFolds, nrow(feature_mat))
    },

    .predict = function(task) {
      feature_mat = as_numeric_matrix(ordered_features(task, self))
      coefs = l0learn_coef(self$model)
      list(response = as.numeric(coefs$a0 + feature_mat %*% coefs$beta))
    }
  )
)

.extralrns_dict$add("regr.l0learn", LearnerRegrL0Learn)
