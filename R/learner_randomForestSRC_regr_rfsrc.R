#' @title Regression Random Forest SRC Learner
#' @author RaphaelS1
#' @author bblodfon
#' @name mlr_learners_regr.rfsrc
#'
#' @description
#' Random forest for regression.
#' Calls `randomForestSRC::rfsrc()` from \CRANpkg{randomForestSRC}.
#'
#' @template learner
#' @templateVar id regr.rfsrc
#'
#' @inheritSection mlr_learners_classif.rfsrc Custom mlr3 parameters
#'
#' @references
#' `r format_bib("breiman_2001")`
#'
#' @template seealso_learner
#' @template example_rfsrc
#' @export
LearnerRegrRandomForestSRC = R6Class("LearnerRegrRandomForestSRC",
  inherit = LearnerRegr,

  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      ps = ps(
        ntree = p_int(default = 500L, lower = 1L, tags = "train"),
        mtry = p_int(lower = 1L, default = NULL, special_vals = list(NULL), tags = "train"),
        mtry.ratio = p_dbl(lower = 0, upper = 1, tags = "train"),
        nodesize = p_int(default = 5L, lower = 1L, tags = "train"),
        nodedepth = p_int(lower = 1L, default = NULL, special_vals = list(NULL), tags = "train"),
        splitrule = p_fct(
          levels = c("mse", "quantile.regr", "la.quantile.regr", "random", "mse.unwt", "mse.hvwt"),
          default = "mse", tags = "train"),
        nsplit = p_int(lower = 0L, default = NULL, special_vals = list(NULL), tags = "train"),
        importance = p_fct(
          default = "FALSE",
          levels = c("FALSE", "TRUE", "none", "permute", "random", "anti"),
          special_vals = list(FALSE, TRUE),
          tags = "train"),
        block.size = p_int(lower = 1L, special_vals = list(NULL, FALSE, TRUE), tags = "train"),
        bootstrap = p_fct(
          default = "by.root",
          levels = c("by.root", "by.user", "none"), tags = "train"),
        samptype = p_fct(
          default = "swor", levels = c("swor", "swr"),
          tags = "train"),
        samp = p_uty(default = NULL, tags = "train"),
        membership = p_lgl(default = FALSE, tags = c("train", "predict")),
        sampsize = p_uty(tags = "train"),
        sampsize.ratio = p_dbl(0, 1, tags = "train"),
        na.action = p_fct(
          default = "na.omit", levels = c("na.omit", "na.impute"),
          tags = c("train", "predict")),
        nimpute = p_int(default = 1L, lower = 1L, tags = "train"),
        proximity = p_fct(
          default = "FALSE",
          levels = c("FALSE", "TRUE", "inbag", "oob", "all", "hybrid"),
          special_vals = list(FALSE, TRUE),
          tags = c("train", "predict")),
        distance = p_fct(
          default = "FALSE",
          levels = c("FALSE", "TRUE", "inbag", "oob", "all", "hybrid"),
          special_vals = list(FALSE, TRUE),
          tags = c("train", "predict")),
        forest.wt = p_fct(
          default = "FALSE",
          levels = c("FALSE", "TRUE", "inbag", "oob", "all"),
          special_vals = list(FALSE, TRUE),
          tags = c("train", "predict")),
        xvar.wt = p_uty(default = NULL, tags = "train"),
        split.wt = p_uty(default = NULL, tags = "train"),
        forest = p_lgl(default = TRUE, tags = "train"),
        var.used = p_fct(
          default = "FALSE",
          levels = c("FALSE", "all.trees"), special_vals = list(FALSE), tags = "train"),
        split.depth = p_fct(
          default = "FALSE",
          levels = c("FALSE", "all.trees", "by.tree"), special_vals = list(FALSE), tags = "train"),
        seed = p_int(upper = -1L, default = NULL, special_vals = list(NULL), tags = c("train", "predict")),
        do.trace = p_dbl(
          lower = 0, default = FALSE, special_vals = list(FALSE, TRUE), tags = c("train", "predict")
        ),
        get.tree = p_uty(default = NULL, tags = "predict"),
        outcome = p_fct(
          default = "train", levels = "train",
          tags = "predict"),
        ptn.count = p_int(default = 0L, lower = 0L, upper = 0L, tags = "predict"),
        cores = p_int(default = 1L, lower = 1L, tags = c("train", "predict", "threads")),
        save.memory = p_lgl(default = FALSE, tags = "train"),
        perf.type = p_fct(
          default = NULL, levels = c("none", "default", "standard"), special_vals = list(NULL), tags = "train"
        ),
        case.depth = p_lgl(default = FALSE, tags = c("train", "predict")),
        marginal.xvar = p_uty(default = NULL, tags = "predict")
      )

      super$initialize(
        id = "regr.rfsrc",
        packages = c("mlr3extralearners", "randomForestSRC"),
        feature_types = c("logical", "integer", "numeric", "factor"),
        predict_types = "response",
        param_set = ps,
        properties = c("weights", "missings", "importance", "oob_error", "selected_features"),
        man = "mlr3extralearners::mlr_learners_regr.rfsrc",
        label = "Random Forest"
      )
    },


    #' @description
    #' The importance scores are extracted from the model slot `importance`.
    #' @return Named `numeric()`.
    importance = function() {
      if (is.null(self$model$importance) && !is.null(self$model)) {
        stopf("Set 'importance' to one of: {'TRUE', 'permute', 'random', 'anti'}.")
      }

      sort(self$model$importance, decreasing = TRUE)
    },

    #' @description
    #' Returns the features used in at least one split, based on the model's `var.used` counts.
    #' Set `var.used = "all.trees"` before training to record split counts.
    #' @return `character()`.
    selected_features = function() {
      rfsrc_selected_features(self$model)
    },

    #' @description
    #' Returns the final overall out-of-bag (OOB) error.
    #' @return `numeric(1)`, or `NA_real_` when OOB error is unavailable.
    oob_error = function() {
      as.numeric(rfsrc_final_oob_errors(self$model)[1L])
    }
  ),

  private = list(
    .train = function(task) {
      pv = rfsrc_train_args(self$param_set$get_values(tags = "train"))
      pv = convert_ratio(pv, "mtry", "mtry.ratio", length(task$feature_names))
      pv = convert_ratio(pv, "sampsize", "sampsize.ratio", task$nrow)
      cores = pv$cores %??% 1L
      pv$cores = NULL
      pv$case.wt = private$.get_weights(task) # nolint

      invoke(randomForestSRC::rfsrc,
        formula = task$formula(), data = task$data(),
        .args = pv, .opts = list(rf.cores = cores))
    },

    .predict = function(task) {
      newdata = ordered_features(task, self)
      pv = rfsrc_predict_args(self$param_set$get_values(tags = "predict"))

      cores = pv$cores %??% 1L
      pv$cores = NULL

      list(
        response = invoke(predict,
          object = self$model, newdata = newdata,
          .args = pv, .opts = list(rf.cores = cores))$predicted
      )
    }
  )
)

.extralrns_dict$add("regr.rfsrc", LearnerRegrRandomForestSRC)
