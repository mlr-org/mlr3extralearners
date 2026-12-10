#' @title Classification Imbalanced Random Forest Src Learner
#' @author HarutyunyanLiana
#' @author bblodfon
#' @name mlr_learners_classif.imbalanced_rfsrc
#'
#' @description
#' Imbalanced Random forest for classification between two classes.
#' Calls `randomForestSRC::imbalanced.rfsrc()` from \CRANpkg{randomForestSRC}.
#'
#' @inheritSection mlr_learners_classif.rfsrc Custom mlr3 parameters
#'
#' @section Sampling and performance:
#' The random forest quantile classifier (RFQ, `method = "rfq"`) uses the training prevalence of the minority class
#' as its probability threshold for class assignment.
#' The balanced random forest (BRF, `method = "brf"`) changes how each tree is sampled to address class imbalance.
#' BRF supplies its own case weights, sample size, and sampling with replacement.
#' Use unweighted training data and leave `sampsize`, `sampsize.ratio`, and `samptype` unset for BRF.
#' For RFQ and standard classification, setting `ratio` supplies a custom sample and replaces `bootstrap` and `samp`.
#' With `perf.type = NULL`, RFQ and BRF use normalized Brier error, and standard classification uses misclassification error.
#' The upstream training default for `block.size` is `NULL`, including when importance is enabled.
#' With `fast = TRUE`, RFQ and standard classification use the defaults of `rfsrc.fast()` for sampling,
#' the number of candidate split points, and forest storage.
#'
#' @templateVar id classif.imbalanced_rfsrc
#' @template learner
#'
#' @references
#' `r format_bib("obrien2019imbrfsrc", "chen2004imbrf")`
#'
#' @template seealso_learner
#' @template example_rfsrc
#' @export
LearnerClassifImbalancedRandomForestSRC = R6Class("LearnerClassifImbalancedRandomForestSRC",
  inherit = LearnerClassif,
  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      ps = ps(
        ntree = p_int(default = 3000L, lower = 1L, tags = "train"),
        method = p_fct(
          default = "rfq",
          levels = c("rfq", "brf", "standard"),
          tags = "train"
        ),
        block.size = p_int(default = NULL, lower = 1L, special_vals = list(NULL, FALSE, TRUE), tags = "train"),
        fast = p_lgl(default = FALSE, tags = "train"),
        ratio = p_dbl(0, 1, default = NULL, special_vals = list(NULL), tags = "train"),
        # rest of the parameters are from randomForestSRC::rfsrc()
        mtry = p_int(lower = 1L, default = NULL, special_vals = list(NULL), tags = "train"),
        mtry.ratio = p_dbl(lower = 0, upper = 1, tags = "train"),
        nodesize = p_int(default = 1L, lower = 1L, tags = "train"),
        nodedepth = p_int(lower = 1L, default = NULL, special_vals = list(NULL), tags = "train"),
        splitrule = p_fct(
            levels = c("gini", "auc", "entropy", "random", "gini.unwt", "gini.hvwt"),
            default = "auc", tags = "train"),
        nsplit = p_int(lower = 0L, default = NULL, special_vals = list(NULL), tags = "train"),
        importance = p_fct(
            default = "FALSE",
            levels = c("FALSE", "TRUE", "none", "permute", "random", "anti"),
            special_vals = list(FALSE, TRUE),
            tags = "train"),
        bootstrap = p_fct(
            default = "by.root",
            levels = c("by.root", "by.user", "none"), tags = "train"),
        samptype = p_fct(
            levels = c("swor", "swr"),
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
          levels = c("FALSE", "TRUE", "inbag", "oob", "all"),
          special_vals = list(FALSE, TRUE),
          tags = "train"),
        distance = p_fct(
          default = "FALSE",
          levels = c("FALSE", "TRUE", "inbag", "oob", "all"),
          special_vals = list(FALSE, TRUE),
          tags = "train"),
        forest.wt = p_fct(
          default = "FALSE",
          levels = c("FALSE", "TRUE", "inbag", "oob", "all"),
          special_vals = list(FALSE, TRUE),
          tags = "train"),
        xvar.wt = p_uty(default = NULL, tags = "train"),
        split.wt = p_uty(default = NULL, tags = "train"),
        forest = p_lgl(tags = "train"),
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
        save.memory = p_lgl(tags = "train"),
        perf.type = p_fct(
          default = NULL,
          levels = c("none", "default", "standard", "misclass", "brier", "gmean", "g.mean"),
          special_vals = list(NULL),
          tags = "train"
        ),
        case.depth = p_lgl(default = FALSE, tags = c("train", "predict")),
        marginal.xvar = p_uty(default = NULL, tags = "predict")
      )

      super$initialize(
        id = "classif.imbalanced_rfsrc",
        packages = c("mlr3extralearners", "randomForestSRC"),
        feature_types = c("logical", "integer", "numeric", "factor", "ordered"),
        predict_types = c("response", "prob"),
        param_set = ps,
        properties = c("weights", "missings", "importance", "oob_error", "selected_features", "twoclass"),
        man = "mlr3extralearners::mlr_learners_classif.imbalanced_rfsrc",
        label = "Imbalanced Random Forest"
      )
    },

    #' @description
    #' The importance scores are extracted from the slot `importance`.
    #' @return Named `numeric()`.
    importance = function() {
      if (is.null(self$model$importance) && !is.null(self$model)) {
        stopf("Set 'importance' to one of: {'TRUE', 'permute', 'random', 'anti'}.")
      }

      sort(self$model$importance[, 1], decreasing = TRUE)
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
      pv = self$param_set$get_values(tags = "train")
      pv = convert_ratio(pv, "mtry", "mtry.ratio", length(task$feature_names))
      pv = convert_ratio(pv, "sampsize", "sampsize.ratio", task$nrow)
      cores = pv$cores %??% 1L
      pv$cores = NULL
      pv$case.wt = private$.get_weights(task) # nolint

      if (identical(pv$method, "brf")) {
        conflicts = intersect(c("sampsize", "sampsize.ratio", "samptype"), names(self$param_set$values))
        if (length(conflicts)) {
          error_config(
            "Unset %s: method = 'brf' sets its own sample size and sampling type.",
            str_collapse(conflicts, quote = "'")
          )
        }
        if (!is.null(pv$case.wt)) {
          error_config(
            "Weights cannot be used with method = 'brf', which sets its own case weights. Set use_weights = 'ignore'."
          )
        }
      }

      invoke(randomForestSRC::imbalanced.rfsrc,
             formula = task$formula(), data = task$data(),
             .args = pv, .opts = list(rf.cores = cores))
    },

    .predict = function(task) {
      newdata = ordered_features(task, self)
      pv = self$param_set$get_values(tags = "predict")

      cores = pv$cores %??% 1L
      pv$cores = NULL

      pred = invoke(predict,
                    object = self$model,
                    newdata = newdata,
                    .args = pv,
                    .opts = list(rf.cores = cores))

      if (self$predict_type == "response") {
        list(response = pred$class)
      } else {
        list(prob = pred$predicted)
      }
    }
  )
)

.extralrns_dict$add("classif.imbalanced_rfsrc", LearnerClassifImbalancedRandomForestSRC)
