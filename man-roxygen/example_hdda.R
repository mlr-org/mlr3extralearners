#' @examples
#'
#' ## Benchmark with tuning of the regularization hyperparameters
#' if (requireNamespace("mlr3tuning", quietly = TRUE) &&
#'     requireNamespace("ggplot2", quietly = TRUE) &&
#'     requireNamespace("evaluate", quietly = TRUE)) {
#'
#'   # Setting up task list ----
#'   tasks = list(mlr3::tsk("wine"))
#'
#'   # Setting up learner list ----
#'   hdda_threshold_learner = LearnerClassifHDDA$new()$configure(
#'     id = "hdda_threshold",
#'     threshold = paradox::to_tune(0.01, 0.5, logscale = TRUE))
#'   hdda_threshold_tuned = mlr3tuning::auto_tuner(
#'       learner = hdda_threshold_learner,
#'       tuner = mlr3tuning::tnr("grid_search", resolution = 5),
#'       resampling = mlr3::rsmp("cv", folds = 3),
#'       measure = mlr3::msr("classif.ce"))
#'
#'   hdda_dim_learner = LearnerClassifHDDA$new()$configure(
#'     id = "hdda_dim",
#'     model = "AkjBkQkD",
#'     com_dim = paradox::to_tune(1, 10))
#'   hdda_dim_learner$encapsulate("evaluate",
#'       fallback = mlr3::lrn("classif.featureless"))
#'   hdda_dim_tuned = mlr3tuning::auto_tuner(
#'       learner = hdda_dim_learner,
#'       tuner = mlr3tuning::tnr("grid_search"),
#'       resampling = mlr3::rsmp("cv", folds = 3),
#'       measure = mlr3::msr("classif.ce"))
#'
#'   learner_list = list(
#'     LearnerClassifHDDA$new()$configure(id = "hdda"),
#'     hdda_threshold_tuned,
#'     hdda_dim_tuned
#'   )
#'
#'   # Assembling and running benchmark ----
#'   set.seed(1)
#'   grid = mlr3::benchmark_grid(
#'      tasks,
#'      learner_list,
#'      mlr3::rsmp("cv", folds = 3))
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