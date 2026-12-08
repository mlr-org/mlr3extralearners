#' @title Extreme Learning Machine Classification
#' @author Julien Bougues
#' @name mlr_learners_classif.elm
#'
#' @description
#' Extreme Learning Machine.
#' Calls `elmNNRcpp::elm()` from \CRANpkg{elmNNRcpp}.
#'
#' @section Regularization:
#' For the ELM, the regularization comes from the number of hidden neurons,
#' nhid. The output weights are the minimum norm least squares solution, so a
#' model with few neurons is heavily constrained, and a model with many
#' neurons can fit the training data almost perfectly.
#'
#' On iris, nhid = 5 gives a validation error of 0.080 and a training error of
#' 0.068, nhid = 50 gives 0.027 and 0.012, and nhid = 500 gives 0.067 and
#' 0.010. Small values underfit, and large values overfit.
#'
#' This learner sets nhid = 10 by default, and the best result on iris is
#' obtained for nhid between 20 and 50. Since nhid is an integer, it should be
#' tuned over a range with a random search, for example with to_tune(5, 500).
#' The tolerance of the Moore-Penrose pseudo-inverse, moorep_pseudoinv_tol, is
#' the other regularization parameter, it drops the small singular values, but
#' its effect is smaller than the effect of nhid.
#'
#' @template learner
#' @templateVar id classif.elm
#'
#' @export
#' @template seealso_learner
#' @template example
#' @examplesIf learner_is_runnable("classif.elm") && requireNamespace("mlr3tuning", quietly = TRUE)
#' # Tune the number of hidden neurons and compare with the default value
#' task = tsk("iris")
#' learner_tuned = mlr3tuning::auto_tuner(
#'   learner = lrn("classif.elm", nhid = paradox::to_tune(5, 500)),
#'   tuner = mlr3tuning::tnr("random_search"),
#'   resampling = rsmp("cv", folds = 3),
#'   measure = msr("classif.ce"),
#'   terminator = mlr3tuning::trm("evals", n_evals = 10)
#' )
#' learner_tuned$id = "classif.elm.tuned"
#' design = benchmark_grid(task, list(lrn("classif.elm"), learner_tuned), rsmp("cv", folds = 3))
#' bmr = benchmark(design)
#' bmr$aggregate(msr("classif.ce"))

LearnerClassifElm = R6Class("LearnerClassifElm",
  inherit = LearnerClassif,

  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      ps = ps(
        nhid = p_int(lower = 1L, default = 10L, tags = "train"),
        actfun = p_fct(
          levels = c("sig", "sin", "radbas", "hardlim", "hardlims", "satlins",
            "tansig", "tribas", "relu", "purelin"),
          default = "sig",
          tags = "train"
        ),
        init_weights = p_fct(
          levels = c("normal_gaussian", "uniform_positive", "uniform_negative"),
          default = "normal_gaussian",
          tags = "train"
        ),
        bias = p_lgl(default = FALSE, tags = "train"),
        moorep_pseudoinv_tol = p_dbl(lower = 0, default = 0.01, tags = "train"),
        leaky_relu_alpha = p_dbl(lower = 0, upper = 1, default = 0, tags = "train"),
        seed = p_int(lower = 1L, default = 1L, tags = "train")
      )

      super$initialize(
        id = "classif.elm",
        packages = c("mlr3extralearners", "elmNNRcpp"),
        man = "mlr3extralearners::mlr_learners_classif.elm",
        label = "Extreme Learning Machine",
        param_set = ps,
        predict_types = c("response", "prob"),
        feature_types = c("integer", "numeric", "factor"),
        properties = c("twoclass", "multiclass")
      )

      # elm() has no default for nhid and actfun, unlike the other arguments
      self$param_set$set_values(nhid = 10L, actfun = "sig")
    }
  ),

  private = list(
    .train = function(task) {
      pv = self$param_set$get_values(tags = "train")
      invoke(elmNNRcpp::elm, formula = task$formula(), data = task$data(), .args = pv)
    },

    .predict = function(task) {
      newdata = task$data(cols = task$feature_names)
      if (self$predict_type == "prob") {
        prob = stats::predict(self$model, newdata, type = "prob")
        list(prob = prob[, task$class_names, drop = FALSE])
      } else {
        response = stats::predict(self$model, newdata, type = "class")
        list(response = factor(response, levels = task$class_names))
      }
    }
  )
)

.extralrns_dict$add("classif.elm", LearnerClassifElm)
