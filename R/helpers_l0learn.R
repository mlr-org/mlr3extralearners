l0learn_check_grid = function(x) {
  if (!is.list(x)) {
    return("Must be a list of numeric vectors")
  }
  for (grid in x) {
    if (!is.numeric(grid) || !length(grid) || anyNA(grid) || any(grid <= 0) || any(diff(grid) >= 0)) {
      return("Each element must be a strictly decreasing vector of positive numbers")
    }
  }
  TRUE
}

l0learn_prepare_args = function(pv, n_features) {
  has_bounds = is.finite(pv$lows %??% -Inf) || is.finite(pv$highs %??% Inf)
  if (has_bounds && identical(pv$algorithm, "CDPSI")) {
    error_config("Bounds (lows, highs) are not supported by algorithm = \"CDPSI\".")
  }
  if ((pv$lows %??% -Inf) >= (pv$highs %??% Inf)) {
    error_config("lows must be smaller than highs.")
  }
  if ((pv$excludeFirstK %??% 0L) > n_features) {
    error_config("excludeFirstK = %i is larger than the number of features (%i).", pv$excludeFirstK, n_features)
  }
  n_grids = length(pv$lambdaGrid)
  if ((pv$penalty %??% "L0") == "L0") {
    if (n_grids > 1L) {
      error_config("penalty = \"L0\" requires lambdaGrid to contain exactly one vector.")
    }
  } else if (n_grids > 0L) {
    pv$nGamma = n_grids
  }
  pv
}

l0learn_cvfit = function(x, y, pv) {
  with_preserve_seed(tryCatch(
    invoke(L0Learn::L0Learn.cvfit, x = x, y = y, loss = "SquaredError", .args = pv),
    error = function(e) {
      msg = conditionMessage(e)
      if (grepl("out of bounds|out_of_range", msg)) {
        error_learner_train(
          "L0Learn.cvfit() failed for %i rows and nFolds = %i: %s. Choose another value of nFolds.",
          nrow(x), pv$nFolds %??% 10L, msg)
      }
      error_learner_train("L0Learn.cvfit() failed: %s", msg)
    }
  ))
}

l0learn_select = function(fit, selection, n_folds, n_rows) {
  cv_means = map(fit$cvMeans, as.numeric)
  cv_sds = map(fit$cvSDs, as.numeric)
  if (all(is.na(unlist(cv_means)))) {
    error_learner_train(
      "L0Learn.cvfit() returned only NaN cross-validation errors for %i rows and nFolds = %i, choose another nFolds.",
      n_rows, n_folds)
  }
  best_cv = map_dbl(cv_means, function(cv) if (all(is.na(cv))) Inf else min(cv, na.rm = TRUE))
  g = which.min(best_cv)
  l = max(which(cv_means[[g]] == best_cv[g]))
  if (selection == "1se") {
    if (is.na(cv_sds[[g]][l])) {
      warning_config("The standard error of the cross-validated error is not available, so the minimum is used.")
    } else {
      candidates = which(cv_means[[g]] <= best_cv[g] + cv_sds[[g]][l] / sqrt(n_folds))
      l = candidates[which.min(fit$fit$suppSize[[g]][candidates])]
    }
  }
  list(
    fit = fit,
    gamma_index = g,
    lambda_index = l,
    lambda = fit$fit$lambda[[g]][l],
    gamma = fit$fit$gamma[g],
    support_size = as.integer(fit$fit$suppSize[[g]][l]),
    cv_mean = cv_means[[g]][l],
    cv_sd = cv_sds[[g]][l]
  )
}

l0learn_coef = function(model) {
  path = model$fit$fit
  list(
    a0 = path$a0[[model$gamma_index]][model$lambda_index],
    beta = as.numeric(path$beta[[model$gamma_index]][, model$lambda_index])
  )
}
