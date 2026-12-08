l0learn_check_grid = function(grid_list) {
  if (!is.list(grid_list)) {
    return("Must be a list of numeric vectors")
  }
  for (lambda_vec in grid_list) {
    is_valid = is.numeric(lambda_vec) && length(lambda_vec) && !anyNA(lambda_vec) && all(lambda_vec > 0)
    if (!is_valid || any(diff(lambda_vec) >= 0)) {
      return("Each element must be a strictly decreasing vector of positive numbers")
    }
  }
  TRUE
}

l0learn_prepare_args = function(param_vals, n_features) {
  has_bounds = is.finite(param_vals$lows %??% -Inf) || is.finite(param_vals$highs %??% Inf)
  if (has_bounds && identical(param_vals$algorithm, "CDPSI")) {
    error_config("Bounds (lows, highs) are not supported by algorithm = \"CDPSI\".")
  }
  if ((param_vals$lows %??% -Inf) >= (param_vals$highs %??% Inf)) {
    error_config("lows must be smaller than highs.")
  }
  if ((param_vals$excludeFirstK %??% 0L) > n_features) {
    error_config(
      "excludeFirstK = %i is larger than the number of features (%i).", param_vals$excludeFirstK, n_features)
  }
  n_grids = length(param_vals$lambdaGrid)
  if ((param_vals$penalty %??% "L0") == "L0") {
    if (n_grids > 1L) {
      error_config("penalty = \"L0\" requires lambdaGrid to contain exactly one vector.")
    }
  } else if (n_grids > 0L) {
    param_vals$nGamma = n_grids
  }
  param_vals$nFolds = param_vals$nFolds %??% 10L
  param_vals
}

l0learn_cvfit = function(feature_mat, target_vec, param_vals) {
  with_preserve_seed(tryCatch(
    invoke(L0Learn::L0Learn.cvfit, x = feature_mat, y = target_vec, loss = "SquaredError", .args = param_vals),
    error = function(error_cond) {
      error_msg = conditionMessage(error_cond)
      if (grepl("out of bounds|out_of_range", error_msg)) {
        error_learner_train(
          "L0Learn.cvfit() failed for %i rows and nFolds = %i: %s. Choose another value of nFolds.",
          nrow(feature_mat), param_vals$nFolds, error_msg)
      }
      error_learner_train("L0Learn.cvfit() failed: %s", error_msg)
    }
  ))
}

l0learn_select = function(cv_fit, selection, n_folds, n_rows) {
  cv_means = map(cv_fit$cvMeans, as.numeric)
  cv_sds = map(cv_fit$cvSDs, as.numeric)
  if (all(is.na(unlist(cv_means)))) {
    error_learner_train(
      "L0Learn.cvfit() returned only NaN cross-validation errors for %i rows and nFolds = %i, choose another nFolds.",
      n_rows, n_folds)
  }
  best_cv = map_dbl(cv_means, function(cv_vec) if (all(is.na(cv_vec))) Inf else min(cv_vec, na.rm = TRUE))
  gamma_index = which.min(best_cv)
  gamma_cv = cv_means[[gamma_index]]
  gamma_supp = cv_fit$fit$suppSize[[gamma_index]]
  lambda_index = max(which(gamma_cv == best_cv[gamma_index]))
  if (selection == "1se") {
    min_sd = cv_sds[[gamma_index]][lambda_index]
    if (is.na(min_sd)) {
      warning_config("The standard error of the cross-validated error is not available, so the minimum is used.")
    } else {
      candidates = which(gamma_cv <= best_cv[gamma_index] + min_sd / sqrt(n_folds))
      lambda_index = candidates[which.min(gamma_supp[candidates])]
    }
  }
  list(
    fit = cv_fit,
    gamma_index = gamma_index,
    lambda_index = lambda_index,
    lambda = cv_fit$fit$lambda[[gamma_index]][lambda_index],
    gamma = cv_fit$fit$gamma[gamma_index],
    support_size = as.integer(gamma_supp[lambda_index]),
    cv_mean = gamma_cv[lambda_index],
    cv_sd = cv_sds[[gamma_index]][lambda_index]
  )
}

l0learn_coef = function(model) {
  path = model$fit$fit
  list(
    a0 = path$a0[[model$gamma_index]][model$lambda_index],
    beta = as.numeric(path$beta[[model$gamma_index]][, model$lambda_index])
  )
}
