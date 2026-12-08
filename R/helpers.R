toproper = function(str, split = " ", fixed = TRUE) {
  str = strsplit(str, split, fixed)
  str = lapply(str, function(x) {
    paste0(toupper(substr(x, 1, 1)), tolower(substr(x, 2, 1000)), collapse = split)
  })
  unlist(str)
}

# a less robust but faster version of devtools::as.package
pkg_root = function(path = ".") {
  path = normalizePath(path)

  if (!grepl("mlr3extralearners", path, fixed = TRUE)) {
    stopf("Path (%s) is not in mlr3extralearners directory.", path)
  }

  repeat {
    if (file.exists(file.path(path, "DESCRIPTION"))) {
      return(path)
    } else {
      path = dirname(path)
    }
  }
}


pprob_to_matrix = function(pp, task) {
  y = matrix(c(pp, 1 - pp), ncol = 2L, nrow = length(pp))
  colnames(y) = task$class_names
  y
}

#' @title Convert a Ratio Hyperparameter
#'
#' @description
#' Given the named list `pv` (values of a [ParamSet]), converts a possibly provided hyperparameter
#' called `ratio` to an integer hyperparameter `target`.
#' If both are found in `pv`, an exception is thrown.
#'
#' @param pv (named `list()`).
#' @param target (`character(1)`)\cr
#'   Name of the integer hyperparameter.
#' @param ratio (`character(1)`)\cr
#'   Name of the ratio hyperparameter.
#' @param n (`integer(1)`)\cr
#'   Ratio of what?
#'
#' @return (named `list()`) with new hyperparameter settings.
#' @noRd
convert_ratio = function(pv, target, ratio, n) {
  switch(
    to_decimal(c(target, ratio) %in% names(pv)) + 1L,
    # !mtry && !mtry.ratio
    pv,

    # !mtry && mtry.ratio
    {
      # nolint
      pv[[target]] = max(ceiling(pv[[ratio]] * n), 1)
      remove_named(pv, ratio)
    },

    # mtry && !mtry.ratio
    pv,

    # mtry && mtry.ratio
    stopf("Hyperparameters '%s' and '%s' are mutually exclusive", target, ratio)
  )
}

# Shared helpers for randomForestSRC learners

# Remove hybrid proximity and distance settings from the training arguments.
# Hybrid matrices compare prediction rows with training rows.
rfsrc_train_args = function(pv) {
  for (id in c("proximity", "distance")) {
    if (identical(pv[[id]], "hybrid")) {
      pv[[id]] = NULL
    }
  }
  pv
}

# Remove in-bag and out-of-bag matrix settings from the arguments for new-data prediction.
# The wrappers always supply new data to predict(), which does not accept these modes.
rfsrc_predict_args = function(pv) {
  for (id in c("proximity", "distance", "forest.wt")) {
    if (isTRUE(pv[[id]] %in% c("inbag", "oob"))) {
      pv[[id]] = NULL
    }
  }
  pv
}

# Return the names of features used in at least one split, based on the fitted forest's
# split counts recorded by var.used = "all.trees".
rfsrc_selected_features = function(model) {
  if (is.null(model)) {
    stopf("No model stored")
  }

  split_counts = model$var.used
  if (is.null(split_counts)) {
    stopf("Set parameter 'var.used' to 'all.trees'.")
  }

  names(split_counts)[split_counts > 0L]
}

# Extract the final value from a vector of OOB errors or the final row from an error matrix.
# Classification uses the overall error in the first column, and competing risks uses
# one column per observed cause. Return NA_real_ if no OOB errors were recorded.
rfsrc_final_oob_errors = function(model) {
  errors = model[["err.rate"]]
  if (!length(errors)) {
    return(NA_real_)
  }

  if (is.matrix(errors)) {
    errors[nrow(errors), ]
  } else {
    errors[length(errors)]
  }
}

# Helper functions for RWeka

# Formats an RWeka argument into the mlr3 naming style
format_rweka_once = function(x) {
  first_char = substr(x, 1, 1)
  if (first_char == "-") {
    x = substr(x, 2, nchar(x))
  }
  last_char = substr(x, nchar(x), nchar(x))
  if (last_char == "-") {
    x = substr(x, 1, nchar(x) - 1)
  }
  x = gsub("-", "_", x, fixed = TRUE)
  x
}

# Vectorized formatting
format_rweka = function(x) {
  x = x[(nchar(x) > 0)]
  x = map_chr(x, format_rweka_once)
  x
}

# Get the RWeka control arguments for function f and translate them into mlr3 style
weka_control_args = function(f) {
  arg_desc = RWeka::WOW(f)
  arg_names = arg_desc$Name
  exclude = format_rweka(arg_names)
  exclude = unique(exclude)
  exclude
}

ordered_features = function(task, learner) {
  # the data_prototype is not present when calling the workhorse function, as it can blow up memory usage
  cols = names(learner$state$data_prototype) %??% learner$state$feature_names
  task$data(cols = intersect(cols, task$feature_names))
}

as_numeric_matrix = function(x) {
  # for svm / #181
  x = as.matrix(x)
  if (is.logical(x)) {
    storage.mode(x) = "double"
  }
  x
}

rename = function(x, old, new) {
  if (length(x)) {
    ii = match(names(x), old, nomatch = 0L)
    names(x)[ii > 0L] = new[ii]
  }
  x
}

#' @description Coerce time points to a grid
#'
#' Sorts and deduplicates the input time points. If `ntime` is provided,
#' the times are downsampled to approximately `ntime` equally spaced indices
#' along the sorted sequence.
#'
#' @param times (`numeric()`)\cr
#'   Vector of time points.
#' @param ntime (`integer(1)`)\cr
#'   Desired number of grid points. If `NULL`, all unique sorted time points
#'   are returned.
#'
#' @return `numeric()` vector of sorted time points, optionally reduced to
#'   a grid of length `ntime`.
#'
#' @noRd
gridify_times = function(times, ntime) {
  times = sort(unique(times))
  if (!is.null(ntime)) {
    indx = unique(round(seq.int(1, length(times), length.out = ntime)))
    times = times[indx]
  }

  times
}


#' @title Check if an example is runnable
#'
#' @description
#' Checks if an example is runnable by loading the required packages.
#'
#' @param id (`character(1)`)\cr
#'   The id of the learner.
#' @export
#' @keywords internal
learner_is_runnable = function(id) {
  l = suppressWarnings(lrn(id))
  mlr3misc::require_namespaces(l$packages, quietly = TRUE)
}
