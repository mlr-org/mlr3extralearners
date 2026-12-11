#' @title Classification Based on Association Rules (CBA) Learner
#' @author anasben0
#' @name mlr_learners_classif.cba
#'
#' @description
#' Classification Based on Association rules (CBA).
#' Numeric features are discretized, class association rules are mined with apriori,
#' and the rules are sorted and pruned into an ordered rule list.
#' A new observation gets the class of the first rule it matches, or the default class if no rule matches.
#' Calls [arulesCBA::CBA()] from \CRANpkg{arulesCBA}.
#'
#' @section Regularization:
#' The complexity of the rule list is controlled by the following hyperparameters:
#' - `supp`: minimum support of a rule.
#'   Larger values keep fewer, more general rules, and tend to underfit.
#'   Smaller values keep more specific rules, tend to overfit, and make training slower.
#'   Values between 0.01 and 0.3 are worth exploring, on a log scale.
#' - `conf`: minimum confidence of a rule.
#'   Larger values keep fewer rules, so more observations fall back to the default class, and tend to underfit.
#'   Smaller values keep less reliable rules.
#'   Values between 0.5 and 0.95 are worth exploring.
#' - `maxlen`: maximum number of items in a rule (including the class).
#'   Smaller values give shorter, more general rules, and tend to underfit.
#'   Larger values give longer, more specific rules, and tend to overfit.
#'   Values from 2 to 6 are a good search space.
#' - `pruning`: pruning strategy (`"M1"` or `"M2"`) used to remove redundant rules from the rule list.
#'   It is categorical, so it has no bounds.
#'
#' `supp` has the largest effect, because it limits which rules can be mined at all.
#' It can be tuned, for example with [mlr3tuning::auto_tuner()], see the example below.
#'
#' @templateVar id classif.cba
#' @template learner
#'
#' @references
#' Liu, Bing, Hsu, Wynne, Ma, Yiming (1998).
#' "Integrating Classification and Association Rule Mining."
#' In *Proceedings of the Fourth International Conference on Knowledge Discovery and Data Mining*, 80--86.
#'
#' @template seealso_learner
#' @examplesIf learner_is_runnable("classif.cba") && requireNamespace("mlr3tuning", quietly = TRUE)
#' task = tsk("breast_cancer")
#' ids = partition(task)
#'
#' # learner with the default hyperparameters
#' learner = lrn("classif.cba")
#' learner$train(task, row_ids = ids$train)
#' learner$predict(task, row_ids = ids$test)$score()
#'
#' # tune the minimum support with an internal cross-validation
#' tuned_learner = mlr3tuning::auto_tuner(
#'   tuner = mlr3tuning::tnr("grid_search"),
#'   learner = lrn("classif.cba", supp = paradox::to_tune(c(0.01, 0.05, 0.1))),
#'   resampling = rsmp("cv", folds = 3),
#'   measure = msr("classif.ce")
#' )
#' tuned_learner$train(task, row_ids = ids$train)
#' tuned_learner$tuning_result
#' tuned_learner$predict(task, row_ids = ids$test)$score()
#' @export
LearnerClassifCBA = R6Class("LearnerClassifCBA",
  inherit = LearnerClassif,
  public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
      param_set = ps(
        supp = p_dbl(lower = 0, upper = 1, default = 0.1, tags = "train"),
        conf = p_dbl(lower = 0, upper = 1, default = 0.5, tags = "train"),
        maxlen = p_int(lower = 2L, default = 5L, tags = "train"),
        pruning = p_fct(c("M1", "M2"), default = "M1", tags = "train"),
        disc.method = p_fct(c("mdlp", "frequency", "interval", "cluster"), default = "mdlp", tags = "train"),
        balanceSupport = p_uty(default = FALSE, tags = "train"),
        verbose = p_lgl(default = FALSE, tags = "train")
      )

      super$initialize(
        id = "classif.cba",
        packages = c("mlr3extralearners", "arulesCBA"),
        feature_types = c("integer", "numeric", "factor", "ordered"),
        predict_types = "response",
        param_set = param_set,
        properties = c("twoclass", "multiclass"),
        man = "mlr3extralearners::mlr_learners_classif.cba",
        label = "Classification Based on Association Rules"
      )
    }
  ),
  private = list(
    .train = function(task) {
      pars = self$param_set$get_values(tags = "train")
      data = as.data.frame(task$data())
      invoke(arulesCBA::CBA, formula = task$formula(), data = data, .args = pars)
    },

    .predict = function(task) {
      newdata = as.data.frame(ordered_features(task, self))
      response = invoke(predict, self$model, newdata = newdata)
      list(response = as.character(response))
    }
  )
)

.extralrns_dict$add("classif.cba", LearnerClassifCBA)
