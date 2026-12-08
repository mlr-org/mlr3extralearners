#' @title Random Forest Competing Risks Learner
#' @author bblodfon
#' @name mlr_learners_cmprsk.rfsrc
#'
#' @description
#' Random survival forests for competing risks.
#' Calls `randomForestSRC::rfsrc()` from \CRANpkg{randomForestSRC}.
#'
#' @template learner
#' @templateVar id cmprsk.rfsrc
#'
#' @inheritSection mlr_learners_classif.rfsrc Custom mlr3 parameters
#'
#' @section Initial parameter values:
#' - `ntime`: Initialized to `0` (`randomForestSRC` defaults to `150`).
#'   The forest predicts on the full grid of unique training event times pooled across causes
#'   when `ntime` is `0`, `NULL`, or at least the number of points in that grid.
#'   In these cases, the learner stores each observed cause's cumulative incidence function (CIF)
#'   at that **cause's unique training event times**.
#'   A positive `ntime` below that count gives all observed causes the same reduced grid
#'   selected by `randomForestSRC`.
#'   Causes absent from training always have a zero CIF stored only at time 0.
#'
#' @references
#' `r format_bib("ishwaran2014rsf")`
#'
#' @template seealso_learner
#' @template example_cmprsk_rfsrc
#' @export
LearnerCompRisksRandomForestSRC = R6Class(
  "LearnerCompRisksRandomForestSRC",
  inherit = mlr3cmprsk::LearnerCompRisks,
  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      param_set = ps(
        ntree = p_int(default = 500L, lower = 1L, tags = "train"),
        mtry = p_int(lower = 1L, tags = "train"),
        mtry.ratio = p_dbl(lower = 0, upper = 1, tags = "train"),
        nodesize = p_int(default = 15L, lower = 1L, tags = "train"),
        nodedepth = p_int(lower = 1L, tags = "train"),
        splitrule = p_fct(levels = c("logrankCR", "logrank"), default = "logrankCR", tags = "train"),
        nsplit = p_int(lower = 0, default = 10, tags = "train"),
        importance = p_fct(
          default = "FALSE",
          levels = c("FALSE", "TRUE", "none", "anti", "permute", "random"),
          tags = c("train", "predict")
        ),
        block.size = p_int(default = 10L, lower = 1L, tags = c("train", "predict")),
        bootstrap = p_fct(default = "by.root", levels = c("by.root", "by.node", "none", "by.user"), tags = "train"), #nolint
        samptype = p_fct(default = "swor", levels = c("swor", "swr"), tags = "train"),
        samp = p_uty(tags = "train"),
        membership = p_lgl(default = FALSE, tags = c("train", "predict")),
        sampsize = p_uty(tags = "train"),
        sampsize.ratio = p_dbl(0, 1, tags = "train"),
        na.action = p_fct(default = "na.omit", levels = c("na.omit", "na.impute"), tags = c("train", "predict")),
        nimpute = p_int(lower = 1L, default = 1L, special_vals = list(NULL), tags = "train"),
        ntime = p_int(lower = 0L, default = 150L, init = 0L, special_vals = list(NULL), tags = "train"),
        cause = p_uty(tags = "train"),
        proximity = p_fct(
          default = "FALSE",
          levels = c("FALSE", "TRUE", "inbag", "oob", "all"),
          tags = c("train", "predict")
        ),
        distance = p_fct(
          default = "FALSE",
          levels = c("FALSE", "TRUE", "inbag", "oob", "all"),
          tags = c("train", "predict")
        ),
        forest.wt = p_fct(
          default = "FALSE",
          levels = c("FALSE", "TRUE", "inbag", "oob", "all"),
          tags = c("train", "predict")
        ),
        xvar.wt = p_uty(tags = "train"),
        split.wt = p_uty(tags = "train"),
        forest = p_lgl(default = TRUE, tags = "train"),
        var.used = p_fct(default = "FALSE", levels = c("FALSE", "all.trees"), tags = c("train", "predict")), #nolint
        split.depth = p_fct(
          default = "FALSE",
          levels = c("FALSE", "all.trees", "by.tree"),
          tags = c("train", "predict")
        ),
        seed = p_int(upper = -1L, tags = c("train", "predict")),
        do.trace = p_lgl(default = FALSE, tags = c("train", "predict")),
        get.tree = p_uty(tags = "predict"),
        outcome = p_fct(default = "train", levels = c("train", "test"), tags = "predict"),
        ptn.count = p_int(default = 0L, lower = 0L, tags = "predict"),
        cores = p_int(default = 1L, lower = 1L, init = 1, tags = c("train", "predict", "threads")),
        save.memory = p_lgl(default = FALSE, tags = "train"),
        use.uno = p_lgl(default = TRUE, tags = "train"),
        perf.type = p_fct(levels = "none", tags = "train"),
        case.depth = p_lgl(default = FALSE, tags = c("train", "predict")),
        marginal.xvar = p_uty(default = NULL, tags = "predict")
      )

      super$initialize(
        id = "cmprsk.rfsrc",
        packages = c("mlr3extralearners", "randomForestSRC"),
        feature_types = c("logical", "integer", "numeric", "factor"),
        predict_types = "cif",
        param_set = param_set,
        properties = c("weights", "missings", "importance", "oob_error", "selected_features"),
        man = "mlr3extralearners::mlr_learners_cmprsk.rfsrc",
        label = "Competing Risk Survival Forests"
      )
    },

    #' @description
    #' Extracts cause-specific importance scores from the model's `importance` slot.
    #' If only one cause was observed, returns the importance scores from the fitted survival forest.
    #' @param cause Integer value indicating an observed event type.
    #' @return Named `numeric()`.
    importance = function(cause = 1) {
      assert_int(cause)
      model = self$model
      if (is.null(model)) {
        stopf("No model stored")
      }

      scores = model$importance
      if (is.null(scores)) {
        stopf("Set 'importance' to one of: {'TRUE', 'permute', 'random', 'anti'}.")
      }

      causes = sort(model$event.info$event.type)
      cause_index = match(cause, causes)
      if (is.na(cause_index)) {
        stopf("Invalid cause. Use one of: %s", paste(causes, collapse = ", "))
      }

      if (is.matrix(scores)) {
        scores = scores[, cause_index]
      }
      sort(scores, decreasing = TRUE)
    },

    #' @description
    #' Returns the features used in at least one split, based on the model's `var.used` counts.
    #'
    #' **Note**: Due to a known issue in `randomForestSRC`, enabling `var.used = "all.trees"`
    #' causes prediction to fail. Therefore, this setting should be used exclusively
    #' for feature selection purposes and not when prediction is required.
    #' @return `character()`.
    selected_features = function() {
      if (is.null(self$model)) {
        stopf("No model stored")
      }

      split_counts = self$model$var.used
      if (is.null(split_counts)) {
        stopf("Set parameter 'var.used' to 'all.trees'.")
      }

      names(split_counts)[split_counts > 0L]
    },

    #' @description
    #' Extracts the out-of-bag (OOB) error from the model's `err.rate` slot.
    #'
    #' If `cause = "mean"` (default), the function returns a weighted average
    #' of the cause-specific OOB errors, where the weights correspond to the
    #' observed proportion of events for each cause in the training data.
    #' If only one cause was observed, the function returns the fitted survival forest's OOB error.
    #'
    #' @param cause Integer (observed event type) or `"mean"` (default). Use a specific
    #' event type to retrieve its OOB error, or `"mean"` to compute the weighted
    #' average across causes.
    #' @return `numeric()`.
    oob_error = function(cause = "mean") {
      assert(check_int(cause), check_choice(cause, "mean"), .var.name = "cause")
      model = self$model
      if (is.null(model)) {
        stopf("No model stored")
      }

      causes = sort(model$event.info$event.type)
      cause_index = match(cause, causes)
      if (cause != "mean" && is.na(cause_index)) {
        stopf("Invalid cause. Use one of: %s, or 'mean'", paste(causes, collapse = ", "))
      }

      if (length(causes) == 1L) {
        return(model$err.rate[model$ntree])
      }

      oob_errors = model$err.rate[model$ntree, ]
      if (cause == "mean") {
        event = model$event.info$event # only event > 0 are included here
        w = prop.table(table(event))
        sum(w * oob_errors)
      } else {
        oob_errors[cause_index]
      }
    }
  ),

  private = list(
    .train = function(task) {
      pv = self$param_set$get_values(tags = "train")
      pv = convert_ratio(pv, "mtry", "mtry.ratio", length(task$feature_names))
      pv = convert_ratio(pv, "sampsize", "sampsize.ratio", task$nrow)

      cores = pv$cores # additionally implemented by author
      pv$cores = NULL
      pv$case.wt = private$.get_weights(task)

      invoke(
        randomForestSRC::rfsrc,
        formula = task$formula(),
        data = task$data(),
        .args = pv,
        .opts = list(rf.cores = cores)
      )
    },

    .predict = function(task) {
      newdata = ordered_features(task, self)
      pv = self$param_set$get_values(tags = "predict")

      if (!is.null(pv$var.used) && pv$var.used == "all.trees") {
        mlr3misc::error_learner_predict(
          "Prediction is not supported when var.used = 'all.trees'. Use this setting only when extracting selected features."
        )
      }

      cores = pv$cores # additionally implemented by author
      pv$cores = NULL

      prediction = invoke(
        predict,
        object = self$model,
        newdata = newdata,
        .args = pv,
        .opts = list(rf.cores = cores)
      )

      event_info = self$model$event.info
      # randomForestSRC orders CIF array slices by increasing event code
      observed_causes = as.character(sort(event_info$event.type))
      time_interest = as.numeric(prediction$time.interest)

      # Check if the grid is equal to all training event times (across causes)
      all_event_times = event_info$time[event_info$cens > 0L]
      use_event_times = setequal(time_interest, all_event_times)

      cif_list = list()
      times = list()
      for (i in seq_along(observed_causes)) {
        cause = observed_causes[i]

        columns = if (use_event_times) {
          # Get the cause-specific event times
          event_times = sort(unique(event_info$time[event_info$cens == cause]))
          match(event_times, time_interest)
        } else {
          # Use the provided time grid
          seq_along(time_interest)
        }

        times[[cause]] = time_interest[columns]
        cif_list[[cause]] = if (length(observed_causes) == 1L) {
          # Edge case: only one observed cause, randomForestSRC fits a survival forest
          # CIF(t) = 1 - S(t) (rest CIFs = 0)
          1 - prediction$survival[, columns, drop = FALSE]
        } else {
          # CIF array dimensions: [obs x times x causes]
          mat = prediction$cif[, columns, i, drop = FALSE]
          # Drop only the cause dimension
          dim(mat) = dim(mat)[1:2]
          mat
        }
      }

      # Add absent causes with CIF(t=0) = 0
      causes = as.character(task$causes)
      absent_causes = setdiff(causes, observed_causes)
      if (length(absent_causes)) {
        times[absent_causes] = list(0)
        cif_list[absent_causes] = list(matrix(0, nrow = task$nrow, ncol = 1L))
      }

      # Return the CIFs in task cause order
      structure(list(cif = cif_list[causes]), times = times[causes])
    }
  )
)

.extralrns_dict$add("cmprsk.rfsrc", LearnerCompRisksRandomForestSRC)
