#' @title Classification Tree Learner
#' @author gaborverdier
#' @name mlr_learners_classif.tree
#'
#' @description
#' Classification tree. Calls [tree::tree()] from \CRANpkg{tree}.
#'
#' @section Initial parameter values:
#' `mindev` is an argument of [tree::tree.control()] that controls when the tree
#' stops splitting its nodes. When we increase its value, the tree becomes smaller
#' and can become too simple. But when it is too low, the tree is too big, which
#' results in overfitting. We recommend choosing the best value between 1e-4 and 1 with an `auto_tuner`, on a log scale.
#' @templateVar id classif.tree
#' @template learner
#'
#' @export
#' @template seealso_learner
#' @examples
#' if (requireNamespace("mlr3tuning", quietly = TRUE)) {
#'   library(mlr3)
#'   library(mlr3tuning)
#'   task = tsk("spam")
#'
#'   # default tree (mindev = 0.01)
#'   default_tree = LearnerClassifTree$new()
#'
#'   # tuned tree: search mindev on a log scale
#'   tree_learner = LearnerClassifTree$new()
#'   tree_learner$param_set$values$mindev = to_tune(1e-4, 1, logscale = TRUE)
#'   tree_tuned = auto_tuner(
#'     tuner = tnr("grid_search", resolution = 10),
#'     learner = tree_learner,
#'     resampling = rsmp("cv", folds = 3),
#'     measure = msr("classif.ce")
#'   )
#'
#'   set.seed(1)
#'   grid = benchmark_grid(task, list(default_tree, tree_tuned), rsmp("cv", folds = 3))
#'   bmr = benchmark(grid)
#'   # the tuned tree has a lower error than the default tree
#'   bmr$aggregate(msr("classif.ce"))
#' }
LearnerClassifTree = R6Class(
    "LearnerClassifTree",
    inherit = LearnerClassif,
    public = list(
    #' @description
    #' Creates a new instance of this [R6][R6::R6Class] class.
    initialize = function() {
        ps = ps(
        split = p_fct(
            c("deviance", "gini"),
            default = "deviance",
            tags = "train"
        ),
        mindev = p_dbl(
          lower = 0,
          upper = 1,
          default = 0.01,
          tags = "train"
        )
        )

        super$initialize(
        id = "classif.tree",
        param_set = ps,
        predict_types = c("response", "prob"),
        feature_types = c("logical", "integer", "numeric"),
        properties = c("twoclass", "multiclass"),
        packages = c("mlr3extralearners", "tree"),
        label = "Classification Tree",
        man = "mlr3extralearners::mlr_learners_classif.tree"
        )
    }
    ),
    private = list(
    .train = function(task) {
        pv = self$param_set$get_values(tags = "train")
        invoke(
            tree::tree,
            formula = task$formula(),
            data = task$data(),
            .args = pv
      )
    },

    .predict = function(task) {
      newdata = task$data(cols = task$feature_names)
      if (self$predict_type == "response") {
        response = invoke(predict, self$model, newdata = newdata, type = "class")
        result = list(response = drop(response))
      } else {
        prob = invoke(predict, self$model, newdata = newdata, type = "vector")
        result = list(prob = prob)
      }
    }
    )
)

.extralrns_dict$add("classif.tree", LearnerClassifTree)