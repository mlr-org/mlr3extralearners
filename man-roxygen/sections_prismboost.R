#' @section Installation:
#' This learner relies on \CRANpkg{reticulate} to handle Python dependencies.
#' It is not necessary to install any Python package manually in advance or specify a Python environment
#' via `reticulate::use_python()`, `reticulate::use_virtualenv()`, `reticulate::use_condaenv()`,
#' or `reticulate::use_miniconda()`.
#' By calling `$train()` or `$predict()`, the required Python package `prismboost` will be installed
#' automatically, if not already.
#' Reticulate will then configure and initialize an ephemeral environment satisfying those requirements,
#' unless an existing environment (e.g., `"r-reticulate"`) in reticulate's
#' [Order of Discovery](https://rstudio.github.io/reticulate/articles/versions.html#order-of-discovery)
#' contains all the necessary packages.
#'
#' @section Saving a Learner:
#' In order to save a `<%= class %>` for later usage,
#' it is necessary to call the `$marshal()` method on the `Learner`
#' before writing it to disk, as the object will otherwise not be saved correctly.
#' After loading a marshaled `<%= class %>` into R again,
#' you then need to call `$unmarshal()` to transform it into a useable state.
#'
#' @section Initial parameter values:
#' - `n_jobs` is initialized to 1 to avoid threading conflicts with \CRANpkg{future}.
#'   The fitted model does not depend on the number of threads.
#'
#' @section Custom mlr3 parameters:
#' - The parameters that accept `"auto"` upstream (`n_estimators`, `learning_rate`, `max_depth`, `min_samples_leaf`,
#'   `min_samples_split`, and `subsample`) take either a number or the special value `"auto"`,
#'   which derives the value from the size of the training data.
#' - `feature_screening` accepts either a number or the special value `"None"`, which turns screening off.
#' - `random_state`: if it is not set, a seed is drawn from R's random number generator,
#'   so that results are reproducible with `set.seed()`.
#' - `time_limit` is an argument of the `fit()` method of the Python estimator and caps the training time in seconds.
#' - `early_stopping_rounds` is not exposed, because it needs a validation set, which this learner does not support yet.
