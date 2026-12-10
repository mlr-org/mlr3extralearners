#' @title Robust Linear Regression Learner
#' @author AdamG-wizz
#' @name mlr_learners_regr.lmrob
#'
#' @description
#' Robust linear regression using MM-estimation.
#' Calls `robustbase::lmrob()` from \CRANpkg{robustbase}.
#'
#' @templateVar id regr.lmrob
#' @template learner
#'
#' @section Initial parameter values:
#' - `max_it`:
#'   - Default: `50`
#'   - Controls the maximum number of IRWLS iterations.
#' - `tuning_psi`:
#'   - Default: `4.685061`
#'   - Controls the tuning constant of the bisquare psi function.
#'
#' @template seealso_learner
#' @template example
#' @export
LearnerRegrLmrob = R6Class("LearnerRegrLmrob",
  inherit = LearnerRegr,

  public = list(
    #' @description
    #' Creates a new instance of this R6 class.
    initialize = function() {
      default_max_iterations = 50L
      default_tuning_psi = 4.685061

      ps = ps(
        max_it = p_int(
          lower = 1L,
          default = default_max_iterations,
          tags = "train"
        ),
        tuning_psi = p_dbl(
          lower = 0.1,
          default = default_tuning_psi,
          tags = "train"
        )
      )

      ps$set_values(
        max_it = default_max_iterations,
        tuning_psi = default_tuning_psi
      )

      super$initialize(
        id = "regr.lmrob",
        packages = c("mlr3extralearners", "robustbase"),
        feature_types = c("integer", "numeric"),
        predict_types = "response",
        param_set = ps,
        properties = character(),
        man = "mlr3extralearners::mlr_learners_regr.lmrob",
        label = "Robust Linear Regression"
      )
    }
  ),

  private = list(
    .train = function(task) {
      max_iterations = self$param_set$values$max_it
      tuning_psi = self$param_set$values$tuning_psi

      model_control = robustbase::lmrob.control(
        max.it = max_iterations,
        tuning.psi = tuning_psi
      )

      robustbase::lmrob(
        formula = task$formula(),
        data = task$data(),
        control = model_control
      )
    },

    .predict = function(task) {
      prediction_data = ordered_features(task, self)

      predicted_values = stats::predict(
        self$model,
        newdata = prediction_data
      )

      list(response = unname(predicted_values))
    }
  )
)

.extralrns_dict$add("regr.lmrob", LearnerRegrLmrob)
