#' @title Regression Robust Linear Model Learner
#' @author jacobtremb
#' @name mlr_learners_regr.rlm
#'
#' @description
#' Robust linear regression.
#' Calls [MASS::rlm()] from \CRANpkg{MASS}.
#'
#' @section Tuning:
#' The parameter `k` is the tuning constant of the Huber psi function [MASS::psi.huber()],
#' which is used with `method = "M"` (the default).
#' It controls the trade-off between fitting the training data and robustness to outliers:
#' * Large values of `k` give a quadratic loss for most residuals,
#'   so the model gets closer to ordinary least squares, which minimizes the training error,
#'   but can be influenced by outliers.
#' * Small values of `k` give a linear loss for most residuals,
#'   so the model gets closer to least absolute deviation (median) regression,
#'   which is more robust.
#'
#' The default is `k = 1.345`, which gives 95% efficiency for normally distributed errors.
#' Typical values are between 0.5 and 3, and extreme values are around 0.01 and 100.
#' Since `k` is a positive scale parameter, it should be tuned on the log scale,
#' for example with `to_tune(0.01, 100, logscale = TRUE)`.
#' `k` is not used with `method = "MM"`, which uses the bisquare psi function.
#'
#' @templateVar id regr.rlm
#' @template learner
#'
#' @references
#' `r format_bib("knn2002")`
#'
#' @export
#' @template seealso_learner
#' @template example

#' @examplesIf learner_is_runnable("regr.rlm") && requireNamespace("mlr3tuning", quietly = TRUE)
#' # Tune the Huber constant k on the log scale with an auto tuner,
#' # and compare with the default k = 1.345
#' task = as_task_regr(MASS::Boston, target = "medv", id = "boston")
#' learner_tuned = mlr3tuning::auto_tuner(
#'   learner = lrn("regr.rlm", k = paradox::to_tune(0.01, 100, logscale = TRUE)),
#'   tuner = mlr3tuning::tnr("grid_search", resolution = 10),
#'   resampling = rsmp("cv", folds = 3),
#'   measure = msr("regr.mse")
#' )
#' learner_tuned$id = "regr.rlm.tuned"
#' design = benchmark_grid(task, list(lrn("regr.rlm"), learner_tuned), rsmp("cv", folds = 3))
#' bmr = benchmark(design)
#' bmr$aggregate(msr("regr.mse"))

#' @examplesIf learner_is_runnable("regr.rlm") && all(sapply(c("mlr3tuning", "mlr3pipelines", "mlr3filters"), requireNamespace, quietly = TRUE))
#' # Select the number of features with a correlation filter and an auto tuner
#' task = as_task_regr(MASS::Boston, target = "medv", id = "boston")
#' graph_learner = as_learner(mlr3pipelines::concat_graphs(
#'   mlr3pipelines::po("filter", filter = mlr3filters::flt("correlation"),
#'     filter.nfeat = paradox::to_tune(1, 13)),
#'   lrn("regr.rlm")
#' ))
#' learner_nfeat = mlr3tuning::auto_tuner(
#'   learner = graph_learner,
#'   tuner = mlr3tuning::tnr("grid_search", resolution = 13),
#'   resampling = rsmp("cv", folds = 3),
#'   measure = msr("regr.mse")
#' )
#' learner_nfeat$train(task)
#' learner_nfeat$tuning_result

LearnerRegrRlm = R6Class("LearnerRegrRlm",
  inherit = LearnerRegr,
  public = list(

    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      ps = ps(
        method = p_fct(levels = c("M", "MM"), default = "M", tags = "train"),
        k = p_dbl(lower = .Machine$double.eps, default = 1.345, tags = "train"),
        scale.est = p_fct(levels = c("MAD", "Huber", "proposal 2"), default = "MAD", tags = "train"),
        k2 = p_dbl(lower = .Machine$double.eps, default = 1.345, tags = "train"),
        wt.method = p_fct(levels = c("inv.var", "case"), default = "inv.var", tags = "train"),
        maxit = p_int(lower = 1L, default = 20L, tags = "train"),
        acc = p_dbl(lower = 0, default = 1e-4, tags = "train"),
        test.vec = p_fct(levels = c("resid", "coef", "w"), default = "resid", tags = "train")
      )

      super$initialize(
        id = "regr.rlm",
        packages = c("mlr3extralearners", "MASS"),
        feature_types = c("logical", "integer", "numeric"),
        predict_types = "response",
        param_set = ps,
        man = "mlr3extralearners::mlr_learners_regr.rlm",
        label = "Robust Linear Model"
      )
    }
  ),

    private = list(
    .train = function(task) {
      pars = self$param_set$get_values(tags = "train")
      x = as_numeric_matrix(task$data(cols = task$feature_names))
      invoke(MASS::rlm,
        x = cbind("(Intercept)" = 1, x),
        y = task$truth(),
        .args = pars
      )
    },

    .predict = function(task) {
      newdata = as_numeric_matrix(ordered_features(task, self))
      response = drop(cbind(1, newdata) %*% stats::coef(self$model))
      list(response = response)
    }
  )
)

.extralrns_dict$add("regr.rlm", LearnerRegrRlm)