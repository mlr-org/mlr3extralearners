#' @title High Dimensional Discriminant Analysis Classification Learner
#' @author Juanel WALOP
#' @name mlr_learners_classif.hdda
#'
#' @description
#' Classification learner for mlr3 that calls HDclassif::hdda().
#'
#' @section Hyperparameters:
#' Hyperparameters, passed to HDclassif::hdda():
#' \describe{
#'   \item{model}{
#'     One of the 14 models of hdda() (default "AkjBkQkDk"), or "ALL" to estimate all
#'     models and keep the one with the highest BIC.}
#'   \item{d_select}{"Cattell" (default), "BIC" or "CV".}
#'   \item{threshold}{Strictly within 0 and 1 (default 0.2).}
#'   \item{scaling}{TRUE or FALSE (default).}
#'   \item{com_dim}{Common intrinsic dimension (integer >= 1), only used by the
#'     common dimension models ("AkjBkQkD" to "ABQD"). If not set, it is selected
#'     with d_select.}
#' }
#' Other arguments of hdda() (such as cv.dim, cv.threshold, cv.vfold or noise.ctrl) are not supported by this learner, and thus always take their default values.
#' Please refer to HDclassif::hdda for more details.
#'
#' @section Regularization:
#' These are some hyperparameters that can have an influence on regularization :
#' \describe{
#'   \item{threshold}{Higher values select fewer dimensions. Values between 0.01 and 0.5 are worth exploring, on a log scale.}
#'   \item{com_dim}{Lower values give a simpler model. It must stay below the number of features. Values from 1 to 10 are a good search space, provided they stay below the number of features (common dimension models only).}
#' }
#'
#' @section Benchmark:
#' \figure{benchmark.png}{options: width="600" alt="Test error rates of HDDA and other learners on sonar and wine (3-fold CV)"}
#'
#' @template seealso_learner
#' @template example_hdda
#' @export
LearnerClassifHDDA = R6Class("LearnerClassifHDDA",
  inherit = LearnerClassif,

  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      param_set = ps(
        model = p_fct(
          levels = c("AkjBkQkDk", "AkBkQkDk", "ABkQkDk", "AkjBQkDk", "AkBQkDk", "ABQkDk", "AkjBkQkD", "AkBkQkD", "ABkQkD", "AkjBQkD", "AkBQkD", "ABQkD", "AjBQD", "ABQD", "ALL"),
          default = "AkjBkQkDk", tags = "train"),
        d_select = p_fct(
          levels = c("Cattell", "BIC", "CV"),
          default = "Cattell",
          tags = "train"),
        threshold = p_dbl(
          lower = .Machine$double.xmin,
          upper = 1 - .Machine$double.eps / 2,
          tolerance = 0,
          default = 0.2,
          tags = "train"),
        scaling = p_lgl(
          default = FALSE,
          tags = "train"),
        com_dim = p_int(
          lower = 1,
          tags = "train")
      )

      super$initialize(
        id = "classif.hdda",
        param_set = param_set,
        predict_types = c("response", "prob"),
        feature_types = c("integer", "numeric"),
        properties = c("twoclass", "multiclass"),
        packages = c("mlr3extralearners", "HDclassif"),
        label = "High Dimensional Discriminant Analysis",
        man = "mlr3extralearners::mlr_learners_classif.hdda"
      )
    }
  ),

  private = list(
    .train = function(task) {
      pv = self$param_set$get_values(tags = "train")
      data = as.matrix(task$data(cols = task$feature_names))
      target = task$truth()

      invoke(HDclassif::hdda, data = data, cls = target, show = FALSE, .args = pv)
    },

    .predict = function(task) {
      newdata = as.matrix(task$data(cols = task$feature_names))
      
      pred = predict(self$model, newdata)

      levs = task$class_names
      response = factor(as.character(pred$class), levels = levs)
      if (self$predict_type == "prob") {
        prob = unclass(pred$posterior)
        rownames(prob) = NULL
        list(prob = prob[, levs, drop = FALSE], response = response)
      } else {
        list(response = response)
      }
    }
  )
)
.extralrns_dict$add("classif.hdda", LearnerClassifHDDA)