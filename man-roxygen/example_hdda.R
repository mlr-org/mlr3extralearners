#' @examples
#'
#' ## Benchmark with tuning of the regularization hyperparameters
#' if (requireNamespace("mlr3learners", quietly = TRUE) &&
#'     requireNamespace("mlr3tuning", quietly = TRUE) &&
#'     requireNamespace("kknn", quietly = TRUE) &&
#'     requireNamespace("glmnet", quietly = TRUE) &&
#'     requireNamespace("ggplot2", quietly = TRUE)) {
#'
#'   # Setting up task list ----
#'   tasks = list(mlr3::tsk("sonar"), mlr3::tsk("wine"))
#'
#'   # Setting up learner list ----
#'   knn_learner = mlr3learners::LearnerClassifKKNN$new()$configure(
#'     id = "knn", k = paradox::to_tune(1, 30))
#'   knn_learner_tuned = mlr3tuning::auto_tuner(
#'       learner = knn_learner,
#'       tuner = mlr3tuning::tnr("grid_search", resolution = 10),
#'       resampling = mlr3::rsmp("cv", folds = 3),
#'       measure = mlr3::msr("classif.ce"))
#'
#'   hdda_threshold_learner = LearnerClassifHDDA$new()$configure(
#'     id = "hdda_threshold",
#'     threshold = paradox::to_tune(0.01, 0.5, logscale = TRUE)) # 0.01 and 0.5 come from my own testing experience on these two datasets.
#'   hdda_threshold_tuned = mlr3tuning::auto_tuner(
#'       learner = hdda_threshold_learner,
#'       tuner = mlr3tuning::tnr("grid_search", resolution = 10),
#'       resampling = mlr3::rsmp("cv", folds = 3),
#'       measure = mlr3::msr("classif.ce"))
#'
#'   hdda_dim_learner = LearnerClassifHDDA$new()$configure(
#'     id = "hdda_dim",
#'     model = "AkjBkQkD",
#'     com_dim = paradox::to_tune(1, 10))
#'   hdda_dim_learner$encapsulate("evaluate", fallback = mlr3::lrn("classif.featureless"))
#'   hdda_dim_tuned = mlr3tuning::auto_tuner(
#'       learner = hdda_dim_learner,
#'       tuner = mlr3tuning::tnr("grid_search"),
#'       resampling = mlr3::rsmp("cv", folds = 3),
#'       measure = mlr3::msr("classif.ce"))
#'
#'   learner_list = list(
#'     mlr3::lrn("classif.featureless", id = "featureless"),
#'     mlr3::lrn("classif.cv_glmnet", id = "cv_glmnet"),
#'     knn_learner_tuned,
#'     LearnerClassifHDDA$new()$configure(id = "hdda"),
#'     hdda_threshold_tuned,
#'     hdda_dim_tuned
#'   )
#'
#'   # Assembling and running benchmark ----
#'   set.seed(1)
#'   grid = mlr3::benchmark_grid(tasks, learner_list, mlr3::rsmp("cv", folds = 3))
#'   bench = mlr3::benchmark(grid)
#'   score_dt = bench$score()
#'
#'   # Displaying results ----
#'   plot = (
#'       ggplot2::ggplot(score_dt, ggplot2::aes(x=classif.ce, y=learner_id))+
#'       ggplot2::geom_point()+
#'       ggplot2::facet_grid(task_id ~ .)+
#'       ggplot2::labs(x="Error", y="Learner")
#'   )
#'   print(plot)
#' }