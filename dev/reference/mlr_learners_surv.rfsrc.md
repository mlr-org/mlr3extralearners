# Survival Random Forest SRC Learner

Random survival forest. Calls
[`randomForestSRC::rfsrc()`](https://www.randomforestsrc.org//reference/rfsrc.html)
from
[randomForestSRC](https://CRAN.R-project.org/package=randomForestSRC).

## Prediction types

This learner returns two prediction types:

1.  `distr`: a survival matrix in two dimensions, where observations are
    represented in rows and (unique event) time points in columns.
    Calculated using the internal
    [`randomForestSRC::predict.rfsrc()`](https://www.randomforestsrc.org//reference/predict.rfsrc.html)
    function.

2.  `crank`: the expected mortality using
    [`mlr3proba::surv_return()`](https://mlr3proba.mlr-org.com/reference/surv_return.html).

## Dictionary

This [Learner](https://mlr3.mlr-org.com/reference/Learner.html) can be
instantiated via
[lrn()](https://mlr3.mlr-org.com/reference/mlr_sugar.html):

    lrn("surv.rfsrc")

## Meta Information

- Task type: “surv”

- Predict Types: “crank”, “distr”

- Feature Types: “logical”, “integer”, “numeric”, “factor”

- Required Packages: [mlr3](https://CRAN.R-project.org/package=mlr3),
  [mlr3proba](https://CRAN.R-project.org/package=mlr3proba),
  [mlr3extralearners](https://CRAN.R-project.org/package=mlr3extralearners),
  [randomForestSRC](https://CRAN.R-project.org/package=randomForestSRC)

## Parameters

|  |  |  |  |  |
|----|----|----|----|----|
| Id | Type | Default | Levels | Range |
| ntree | integer | 500 |  | \\\[1, \infty)\\ |
| mtry | integer | NULL |  | \\\[1, \infty)\\ |
| mtry.ratio | numeric | \- |  | \\\[0, 1\]\\ |
| nodesize | integer | 15 |  | \\\[1, \infty)\\ |
| nodedepth | integer | NULL |  | \\\[1, \infty)\\ |
| splitrule | character | logrank | logrank, bs.gradient, logrankscore, random | \- |
| nsplit | integer | NULL |  | \\\[0, \infty)\\ |
| importance | character | FALSE | FALSE, TRUE, none, anti, permute, random | \- |
| block.size | integer | \- |  | \\\[1, \infty)\\ |
| bootstrap | character | by.root | by.root, by.user, none | \- |
| samptype | character | swor | swor, swr | \- |
| samp | untyped | NULL |  | \- |
| membership | logical | FALSE | TRUE, FALSE | \- |
| sampsize | untyped | \- |  | \- |
| sampsize.ratio | numeric | \- |  | \\\[0, 1\]\\ |
| na.action | character | na.omit | na.omit, na.impute | \- |
| nimpute | integer | 1 |  | \\\[1, \infty)\\ |
| ntime | integer | 150 |  | \\\[0, \infty)\\ |
| proximity | character | FALSE | FALSE, TRUE, inbag, oob, all | \- |
| distance | character | FALSE | FALSE, TRUE, inbag, oob, all | \- |
| forest.wt | character | FALSE | FALSE, TRUE, inbag, oob, all | \- |
| xvar.wt | untyped | NULL |  | \- |
| split.wt | untyped | NULL |  | \- |
| forest | logical | TRUE | TRUE, FALSE | \- |
| var.used | character | FALSE | FALSE, all.trees | \- |
| split.depth | character | FALSE | FALSE, all.trees, by.tree | \- |
| seed | integer | NULL |  | \\(-\infty, -1\]\\ |
| do.trace | numeric | FALSE |  | \\\[0, \infty)\\ |
| get.tree | untyped | NULL |  | \- |
| outcome | character | train | train | \- |
| ptn.count | integer | 0 |  | \\\[0, 0\]\\ |
| estimator | character | nelson | nelson, kaplan | \- |
| cores | integer | 1 |  | \\\[1, \infty)\\ |
| use.uno | logical | TRUE | TRUE, FALSE | \- |
| save.memory | logical | FALSE | TRUE, FALSE | \- |
| perf.type | character | NULL | none, default, standard | \- |
| case.depth | logical | FALSE | TRUE, FALSE | \- |
| marginal.xvar | untyped | NULL |  | \- |

## Custom mlr3 parameters

- `estimator`: Hidden parameter that controls the type of estimator used
  to derive the survival function during prediction. The default value
  is `"nelson"` which uses a bootstrapped Nelson-Aalen estimator for the
  cumulative hazard function \\H(t)\\, (Ishwaran, 2008) from which we
  calculate \\S(t) = \exp(-H(t))\\, whereas `"kaplan"` uses a
  bootstrapped Kaplan-Meier estimator to directly estimate \\S(t)\\.

&nbsp;

- `mtry`: This hyperparameter can alternatively be set via the added
  hyperparameter `mtry.ratio` as
  `mtry = max(ceiling(mtry.ratio * n_features), 1)`. Note that `mtry`
  and `mtry.ratio` are mutually exclusive.

- `sampsize`: This hyperparameter can alternatively be set via the added
  hyperparameter `sampsize.ratio` as
  `sampsize = max(ceiling(sampsize.ratio * n_obs), 1)`. Note that
  `sampsize` and `sampsize.ratio` are mutually exclusive. `sampsize` and
  `samptype` control root sampling with `bootstrap = "by.root"`. Use
  `samp` to supply in-bag counts with `bootstrap = "by.user"`.

- `block.size`: When unset, `rfsrc()` uses `NULL` without variable
  importance and `10` with it.

- `mtry`: When unset, upstream rounds up the square root of the number
  of features, or one third for regression. Random splitting uses one
  candidate feature per split.

- `nsplit`: When unset, `rfsrc()` uses `10` for standard splitting rules
  and `1` for `splitrule = "random"`.

- `na.action`: Use `"na.impute"` for missing predictors at prediction
  time. Upstream 3.10.0 can crash with `"na.random"` when the prediction
  data have missing values.

- `importance` and `block.size` apply during training because prediction
  supplies no test outcomes.

- `proximity`, `distance`, and `forest.wt` apply during training and are
  stored in the model. The matrices computed at prediction time are not
  returned.

- `outcome` and `ptn.count` retain their defaults of `"train"` and `0`
  for prediction. Upstream requires test outcomes for
  `outcome = "test"`, and pruning with `ptn.count` can suppress
  predictions.

- `cores`: This value is set as the option `rf.cores` during training
  and is set to 1 by default.

## Initial parameter values

- `ntime`: Number of time points to coerce the observed event times for
  use in the estimated survival function during prediction. We changed
  the default value of `150` to `0` in order to be in line with other
  random survival forest learners and use all the **unique event times
  from the train set**.

## References

Ishwaran H, Kogalur UB, Blackstone EH, Lauer MS (2008). “Random survival
forests.” *The Annals of Applied Statistics*, **2**(3).
[doi:10.1214/08-aoas169](https://doi.org/10.1214/08-aoas169) .
<https://doi.org/10.1214/08-aoas169>.

Breiman, Leo (2001). “Random Forests.” *Machine Learning*, **45**(1),
5–32. ISSN 1573-0565.
[doi:10.1023/A:1010933404324](https://doi.org/10.1023/A%3A1010933404324)
.

## See also

- [Dictionary](https://mlr3misc.mlr-org.com/reference/Dictionary.html)
  of [Learners](https://mlr3.mlr-org.com/reference/Learner.html):
  [mlr3::mlr_learners](https://mlr3.mlr-org.com/reference/mlr_learners.html).

- `as.data.table(mlr_learners)` for a table of available
  [Learners](https://mlr3.mlr-org.com/reference/Learner.html) in the
  running session (depending on the loaded packages).

- Chapter in the [mlr3book](https://mlr3book.mlr-org.com/):
  <https://mlr3book.mlr-org.com/chapters/chapter2/data_and_basic_modeling.html#sec-learners>

- [mlr3learners](https://CRAN.R-project.org/package=mlr3learners) for a
  selection of recommended learners.

- [mlr3cluster](https://CRAN.R-project.org/package=mlr3cluster) for
  unsupervised clustering learners.

- [mlr3pipelines](https://CRAN.R-project.org/package=mlr3pipelines) to
  combine learners with pre- and postprocessing steps.

- [mlr3tuning](https://CRAN.R-project.org/package=mlr3tuning) for tuning
  of hyperparameters,
  [mlr3tuningspaces](https://CRAN.R-project.org/package=mlr3tuningspaces)
  for established default tuning spaces.

## Author

RaphaelS1

bblodfon

## Super classes

[`mlr3::Learner`](https://mlr3.mlr-org.com/reference/Learner.html) -\>
[`mlr3proba::LearnerSurv`](https://mlr3proba.mlr-org.com/reference/LearnerSurv.html)
-\> `LearnerSurvRandomForestSRC`

## Methods

### Public methods

- [`LearnerSurvRandomForestSRC$new()`](#method-LearnerSurvRandomForestSRC-initialize)

- [`LearnerSurvRandomForestSRC$importance()`](#method-LearnerSurvRandomForestSRC-importance)

- [`LearnerSurvRandomForestSRC$selected_features()`](#method-LearnerSurvRandomForestSRC-selected_features)

- [`LearnerSurvRandomForestSRC$oob_error()`](#method-LearnerSurvRandomForestSRC-oob_error)

- [`LearnerSurvRandomForestSRC$clone()`](#method-LearnerSurvRandomForestSRC-clone)

Inherited methods

- [`mlr3::Learner$base_learner()`](https://mlr3.mlr-org.com/reference/Learner.html#method-base_learner)
- [`mlr3::Learner$configure()`](https://mlr3.mlr-org.com/reference/Learner.html#method-configure)
- [`mlr3::Learner$encapsulate()`](https://mlr3.mlr-org.com/reference/Learner.html#method-encapsulate)
- [`mlr3::Learner$format()`](https://mlr3.mlr-org.com/reference/Learner.html#method-format)
- [`mlr3::Learner$help()`](https://mlr3.mlr-org.com/reference/Learner.html#method-help)
- [`mlr3::Learner$predict()`](https://mlr3.mlr-org.com/reference/Learner.html#method-predict)
- [`mlr3::Learner$predict_newdata()`](https://mlr3.mlr-org.com/reference/Learner.html#method-predict_newdata)
- [`mlr3::Learner$print()`](https://mlr3.mlr-org.com/reference/Learner.html#method-print)
- [`mlr3::Learner$reset()`](https://mlr3.mlr-org.com/reference/Learner.html#method-reset)
- [`mlr3::Learner$train()`](https://mlr3.mlr-org.com/reference/Learner.html#method-train)

------------------------------------------------------------------------

### `LearnerSurvRandomForestSRC$new()`

Creates a new instance of this
[R6](https://r6.r-lib.org/reference/R6Class.html) class.

#### Usage

    LearnerSurvRandomForestSRC$new()

------------------------------------------------------------------------

### `LearnerSurvRandomForestSRC$importance()`

The importance scores are extracted from the model slot `importance`.

#### Usage

    LearnerSurvRandomForestSRC$importance()

#### Returns

Named [`numeric()`](https://rdrr.io/r/base/numeric.html).

------------------------------------------------------------------------

### `LearnerSurvRandomForestSRC$selected_features()`

Returns the features used in at least one split, based on the model's
`var.used` counts. Set `var.used = "all.trees"` before training to
record split counts.

#### Usage

    LearnerSurvRandomForestSRC$selected_features()

#### Returns

[`character()`](https://rdrr.io/r/base/character.html).

------------------------------------------------------------------------

### `LearnerSurvRandomForestSRC$oob_error()`

Returns the final overall out-of-bag (OOB) error.

#### Usage

    LearnerSurvRandomForestSRC$oob_error()

#### Returns

`numeric(1)`, or `NA_real_` when OOB error is unavailable.

------------------------------------------------------------------------

### `LearnerSurvRandomForestSRC$clone()`

The objects of this class are cloneable with this method.

#### Usage

    LearnerSurvRandomForestSRC$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
# Define the Learner
learner = lrn("surv.rfsrc", importance = "TRUE")
print(learner)
#> 
#> ── <LearnerSurvRandomForestSRC> (surv.rfsrc): Random Survival Forests ──────────
#> • Model: -
#> • Parameters: importance=TRUE, ntime=0
#> • Packages: mlr3, mlr3proba, mlr3extralearners, and randomForestSRC
#> • Predict Types: [crank] and distr
#> • Feature Types: logical, integer, numeric, and factor
#> • Encapsulation: none (fallback: -)
#> • Properties: importance, missings, oob_error, selected_features, and weights
#> • Other settings: use_weights = 'use', predict_raw = 'FALSE'

# Define a Task
task = tsk("grace")
# Create train and test set
ids = partition(task)

# Train the learner on the training ids
learner$train(task, row_ids = ids$train)

print(learner$model)
#>                          Sample size: 670
#>                     Number of deaths: 212
#>                      Number of trees: 500
#>            Forest terminal node size: 15
#>        Average no. of terminal nodes: 26.51
#> No. of variables tried at each split: 3
#>               Total no. of variables: 6
#>        Resampling used to grow trees: swor
#>     Resample size used to grow trees: 423
#>                             Analysis: RSF
#>                               Family: surv
#>                       Splitting rule: logrank *random*
#>        Number of random split points: 10
#>                           (OOB) CRPS: 14.83460861
#>              (OOB) standardized CRPS: 0.08381135
#>    (OOB) Requested performance error: 0.15300301
#> 
print(learner$importance())
#>    revascdays        revasc         sysbp           age           los 
#>  4.464237e-01  3.279645e-01  1.044137e-01  1.025271e-01  3.876602e-02 
#>      stchange 
#> -4.366186e-05 

# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> surv.cindex 
#>   0.8060864 
```
