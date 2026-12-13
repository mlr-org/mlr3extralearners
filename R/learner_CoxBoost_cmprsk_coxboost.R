#' @title Competing Risks Cox Learner with Likelihood Based Boosting
#' @author bblodfon
#' @name mlr_learners_cmprsk.coxboost
#'
#' @description
#' Fits a competing risks Cox model using likelihood based boosting.
#' Calls `CoxBoost::CoxBoost()` or `CoxBoost::cv.CoxBoost()` from package
#' \CRANpkg{CoxBoost}.
#' Predicts one cumulative incidence function (CIF) matrix per cause, with
#' observations in rows and time points in columns.
#' By default, each CIF is stored at that **cause's unique training event times**.
#' Set the prediction parameter `times` to use the same grid for all observed causes.
#' Causes absent from training always have a zero CIF stored only at time 0.
#'
#' @template learner
#' @templateVar id cmprsk.coxboost
#'
#' @section Custom mlr3 parameters:
#' - `cv`: If `TRUE`, uses cross-validation with `CoxBoost::cv.CoxBoost()` to
#' select the optimal number of boosting steps, then refits the final model using
#' `CoxBoost::CoxBoost()` with this value. Initialized to `FALSE` by default.
#' - `penalty`: If set to `"optimCoxBoostPenalty"`, uses `CoxBoost::optimCoxBoostPenalty()`
#' to determine the optimal penalty value and number of steps (via
#' `CoxBoost::cv.CoxBoost()`) for the final model.
#'
#' @section Initial parameter values:
#' - `cmprsk`: Type of competing risks analysis. Initialized to `"csh"`
#' (**cause-specific hazards**) which models each cause separately, treating other
#' causes as censored. `"ccsh"` (**combined cause-specific hazards**) is another
#' option which combines information across causes for variable selection using
#' a joint criterion.
#'
#' @references
#' `r format_bib("binder2009")`
#'
#' @template seealso_learner
#' @template example_cmprsk_coxboost
#' @export
LearnerCompRisksCoxboost = R6Class(
  "LearnerCompRisksCoxboost",
  inherit = mlr3cmprsk::LearnerCompRisks,

  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      param_set = ps(
        # mlr3-specific parameter
        cv = p_lgl(init = FALSE, tags = "train"),
        # cv.CoxBoost parameters
        maxstepno = p_int(default = 100L, lower = 0L, tags = "train"),
        K = p_int(default = 10L, lower = 2L, tags = "train"),
        type = p_fct(default = "verweij", levels = c("verweij", "naive"), tags = "train"),
        folds = p_uty(default = NULL, tags = "train"),
        # optimCoxBoostPenalty parameters
        minstepno = p_int(default = 50L, lower = 0L, tags = "train"),
        start.penalty = p_dbl(tags = "train"),
        iter.max = p_int(default = 10L, lower = 1L, tags = "train"),
        upper.margin = p_dbl(default = 0.05, lower = 0, upper = 1, tags = "train"),
        # CoxBoost parameters
        unpen.index = p_uty(tags = "train"),
        standardize = p_lgl(default = TRUE, tags = "train"),
        stepno = p_int(default = 100L, lower = 0L, tags = "train"),
        penalty = p_dbl(special_vals = list("optimCoxBoostPenalty"), tags = "train"),
        criterion = p_fct(default = "pscore", levels = c("pscore", "score", "hpscore", "hscore"), tags = "train"),
        stepsize.factor = p_dbl(default = 1, tags = "train"),
        sf.scheme = p_fct(default = "sigmoid", levels = c("sigmoid", "linear"), tags = "train"),
        pendistmat = p_uty(tags = "train"),
        connected.index = p_uty(tags = "train"),
        x.is.01 = p_lgl(default = FALSE, tags = "train"),
        return.score = p_lgl(default = TRUE, tags = "train"),
        trace = p_lgl(default = FALSE, tags = "train"),
        cmprsk = p_fct(init = "csh", levels = c("csh", "ccsh"), tags = "train"),
        coupled.strata = p_lgl(default = TRUE, tags = "train"),
        at.step = p_uty(tags = "predict"),
        times = p_uty(tags = "predict")
      )

      super$initialize(
        id = "cmprsk.coxboost",
        packages = c("mlr3extralearners", "CoxBoost"),
        feature_types = c("integer", "numeric"),
        predict_types = "cif",
        param_set = param_set,
        properties = c("weights", "selected_features"),
        man = "mlr3extralearners::mlr_learners_cmprsk.coxboost",
        label = "Likelihood-based Boosting for Competing Risks"
      )
    },

    #' @description
    #' Returns the set of cause-specific selected features which have non-zero coefficients.
    #' Calls the internal `coef.CoxBoost()` function.
    #'
    #' @param at_step (`integer(1)`)\cr
    #'  Which boosting step to get the coefficients for. If no step is given
    #'  (default), the final boosting step is used.
    #' @param cause (`integer(1)`)\cr
    #'  Integer code for a cause observed during training.
    #'
    #' @return (`character()`) vector of feature names.
    selected_features = function(at_step = NULL, cause = 1) {
      assert_int(at_step, lower = 0L, null.ok = TRUE)
      assert_int(cause)
      model = self$model
      if (is.null(model)) {
        stopf("No model stored")
      }

      causes = as.character(model$causes)
      cause = as.character(cause)
      if (cause %nin% causes) {
        stopf("Invalid cause. Use one of: %s", paste(causes, collapse = ", "))
      }

      coefs = stats::coef(model, at.step = at_step)
      # CoxBoost returns a named vector when only one cause was observed
      if (is.list(coefs)) {
        coefs = coefs[[cause]]
      }
      names(coefs)[coefs != 0]
    }
  ),

  private = list(
    .train = function(task) {
      pars = self$param_set$get_values(tags = "train")
      use_cv = isTRUE(pars$cv)
      pars$cv = NULL

      optim_args = c("minstepno", "start.penalty", "iter.max", "upper.margin", "penalty")
      cv_args = c("maxstepno", "K", "type", "folds")

      opt_pars = pars[names(pars) %in% optim_args]
      cv_pars = pars[names(pars) %in% cv_args]
      cox_pars = pars[names(pars) %nin% c(names(opt_pars), names(cv_pars))]
      cox_pars$weights = private$.get_weights(task)

      # penalty can be in both opt_pars and cox_pars, so handle accordingly
      if (!is.null(opt_pars$penalty) && !identical(opt_pars$penalty, "optimCoxBoostPenalty")) {
        cox_pars$penalty = opt_pars$penalty
      }

      data = task$data()
      tn = task$target_names
      time = data[[tn[1L]]]
      status = data[[tn[2L]]]
      data = as.matrix(data[, !tn, with = FALSE])

      with_package("CoxBoost", {
        if (!use_cv) {
          if (!is.null(opt_pars$penalty) && identical(opt_pars$penalty, "optimCoxBoostPenalty")) {
            stopf("'optimCoxBoostPenalty' requires `cv = TRUE`.")
          }

          return(invoke(
            CoxBoost::CoxBoost,
            time = time,
            status = status,
            x = data,
            .args = cox_pars
          ))
        }

        pen_optim = identical(opt_pars$penalty, "optimCoxBoostPenalty")
        if (pen_optim) {
          opt_pars$penalty = NULL
        } else if (is.null(opt_pars$penalty)) {
          cv_pars = insert_named(cv_pars, list(penalty = NULL))
        }

        if (pen_optim) {
          # find optimal penalty and step using optimCoxBoostPenalty
          optim = invoke(
            CoxBoost::optimCoxBoostPenalty,
            time = time,
            status = status,
            x = data,
            .args = c(opt_pars, cv_pars, cox_pars[names(cox_pars) != "stepno"])
          )

          return(invoke(
            CoxBoost::CoxBoost,
            time = time,
            status = status,
            x = data,
            stepno = optim$cv.res$optimal.step,
            penalty = optim$penalty,
            .args = cox_pars[names(cox_pars) != "stepno"]
          ))
        }

        # find optimal step using cv.CoxBoost
        optimal_step = invoke(
          CoxBoost::cv.CoxBoost,
          time = time,
          status = status,
          x = data,
          .args = c(cv_pars, cox_pars[names(cox_pars) != "stepno"])
        )$optimal.step

        invoke(
          CoxBoost::CoxBoost,
          time = time,
          status = status,
          x = data,
          stepno = optimal_step,
          .args = cox_pars[names(cox_pars) != "stepno"]
        )
      })
    },

    .predict = function(task) {
      pv = self$param_set$get_values(tags = "predict")
      use_event_times = is.null(pv$times)
      # Predict on the requested grid or the pooled training event times
      pv$times = pv$times %||% self$model$event.times
      newdata = as.matrix(ordered_features(task, self))

      cif_list = invoke(
        predict,
        self$model,
        newdata = newdata,
        type = "CIF",
        .args = pv # here `times` is passed on
      )

      observed_causes = self$model$causes
      # Edge case: one observed cause => CoxBoost returns a single matrix
      # We name it with the original event code and wrap it in a list
      if (is.matrix(cif_list)) {
        cif_list = set_names(list(cif_list), observed_causes)
      }

      # By default, subset each CIF to its cause's training event times
      if (use_event_times && length(observed_causes) > 1L) {
        times = map(self$model$model[observed_causes], function(model) as.numeric(model$event.times))
        for (cause in observed_causes) {
          columns = match(times[[cause]], pv$times)
          cif_list[[cause]] = cif_list[[cause]][, columns, drop = FALSE]
        }
      } else {
        # Use the requested grid of times otherwise
        times = set_names(
          rep(list(as.numeric(pv$times)), length(observed_causes)),
          observed_causes
        )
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

.extralrns_dict$add("cmprsk.coxboost", LearnerCompRisksCoxboost)
