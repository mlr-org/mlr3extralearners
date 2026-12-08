skip_if_not_installed("randomForestSRC")

test_that("autotest", {
  withr::local_seed(42)
  learner = lrn("cmprsk.rfsrc", ntree = 20, importance = "TRUE", na.action = "na.impute")
  expect_learner(learner)
  # remove property as prediction doesn't work due to rsfrc bug
  learner$properties = setdiff(learner$properties, "selected_features")

  result = run_autotest(learner, N = 42, check_replicable = FALSE)
  expect_true(result, info = result$error)
})

test_that("importance/selected/oob_error", {
  task = tsk("pbc")
  learner = lrn("cmprsk.rfsrc", ntree = 20)
  learner$train(task)
  expect_error(learner$importance(), "Set 'importance'")
  expect_error(learner$selected_features(), "Set parameter 'var.used'")

  learner$param_set$values = list(
    var.used = "all.trees",
    importance = "random"
  )
  learner$train(task)
  expect_character(learner$selected_features())
  expect_error(learner$predict(task), "Prediction is not supported")

  expect_numeric(learner$importance(), names = "named") # cause = 1 by default
  expect_numeric(learner$importance(cause = 2), names = "named")
  expect_error(learner$importance(cause = 3), "Invalid cause")

  expect_number(learner$oob_error()) # cause = "mean" by default
  expect_number(learner$oob_error(cause = 1))
  expect_number(learner$oob_error(cause = 2))
  expect_error(learner$oob_error(cause = 3), "Invalid cause")
})

test_that("cmprsk.rfsrc selects only features used in splits", {
  withr::local_seed(42L)
  time = 1:96
  event = rep(0:3, 24L)
  task = mlr3cmprsk::as_task_cmprsk(
    data.frame(
      time = time,
      event = event,
      x = log(time),
      z = rnorm(length(time))
    )
  )

  for (observed in list(c(1L, 3L), 2L)) {
    learner = lrn("cmprsk.rfsrc", ntree = 1L, nodedepth = 1L, nodesize = 2L, var.used = "all.trees")
    learner$train(task, row_ids = task$row_ids[event %in% c(0L, observed)])
    counts = learner$model$var.used
    expect_equal(sum(counts > 0L), 1L)
    expect_identical(learner$selected_features(), names(counts)[counts > 0L])
  }
})

test_that("cmprsk.rfsrc retrieves importance and OOB errors for observed causes", {
  withr::local_seed(42L)
  event = rep(c(0L, 1L, 2L, 2L, 3L), 16L) # 1, 2 and 3 cause codes included
  task = mlr3cmprsk::as_task_cmprsk(data.frame(
    time = seq_along(event),
    event = event,
    x = rnorm(length(event)),
    z = rnorm(length(event))
  ))
  learner = lrn("cmprsk.rfsrc", ntree = 30L, importance = "random")

  # no cause 1 in the training data
  learner$train(task, row_ids = task$row_ids[event != 1L])
  model = learner$model
  oob_errors = model$err.rate[model$ntree, ]
  expect_identical(learner$importance(2L), sort(model$importance[, 1L], decreasing = TRUE))
  expect_identical(learner$importance(3L), sort(model$importance[, 2L], decreasing = TRUE))
  expect_identical(learner$oob_error(2L), oob_errors[1L])
  expect_identical(learner$oob_error(3L), oob_errors[2L])
  expect_equal(learner$oob_error(), sum(c(2 / 3, 1 / 3) * oob_errors))
  expect_error(learner$importance(1L), "Invalid cause")
  expect_error(learner$oob_error(1L), "Invalid cause")

  # only cause 2 in the training data, single forest is fitted
  learner$train(task, row_ids = task$row_ids[event %in% c(0L, 2L)])
  model = learner$model
  expect_identical(learner$importance(2L), sort(model$importance, decreasing = TRUE))
  expect_identical(learner$oob_error(2L), model$err.rate[model$ntree])
  expect_identical(learner$oob_error(), learner$oob_error(2L))
  expect_error(learner$importance(), "Invalid cause")
  expect_error(learner$oob_error(1L), "Invalid cause")
})

test_that("cmprsk.rfsrc stores CIFs at cause-specific event times on the full grid", {
  withr::local_seed(42L)
  task = tsk("pbc")
  train_rows = task$row_ids[1:250]
  test_row = task$row_ids[251L]
  expected_times = set_names(
    lapply(task$causes, function(cause) {
      task$unique_event_times(rows = train_rows, cause = cause)
    }),
    as.character(task$causes)
  )

  # all the below values for `ntime` result in a full grid from randomForestSRC side
  # with all event times from all causes, and we subset them to the cause-specific times
  for (ntime in list(0L, NULL, length(train_rows))) {
    learner = lrn("cmprsk.rfsrc", ntree = 20L, ntime = ntime)
    learner$train(task, row_ids = train_rows)

    prediction = learner$predict(task, row_ids = test_row)
    expect_identical(prediction$times, expected_times)
    expect_identical(
      lapply(prediction$cif, dim),
      lapply(expected_times, function(x) c(1L, length(x)))
    )
  }

  # When `ntime` is set to 1, the grid is reduced to a single time point for all causes
  learner = lrn("cmprsk.rfsrc", ntree = 20L, ntime = 1L)
  learner$train(task, row_ids = train_rows)

  prediction = learner$predict(task, row_ids = test_row)
  expected_time = as.numeric(learner$model$time.interest)
  expect_length(expected_time, 1L)
  expect_identical(prediction$times, list("1" = expected_time, "2" = expected_time))
  expect_identical(lapply(prediction$cif, dim), list("1" = c(1L, 1L), "2" = c(1L, 1L)))
})

test_that("cmprsk.rfsrc trains without censoring or with an absent cause", {
  withr::local_seed(42L)
  test_absent_causes(lrn("cmprsk.rfsrc", ntree = 20L))
})
