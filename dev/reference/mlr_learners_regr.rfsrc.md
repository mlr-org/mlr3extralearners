# Regression Random Forest SRC Learner

Random forest for regression. Calls
[`randomForestSRC::rfsrc()`](https://www.randomforestsrc.org//reference/rfsrc.html)
from
[randomForestSRC](https://CRAN.R-project.org/package=randomForestSRC).

## Dictionary

This [Learner](https://mlr3.mlr-org.com/reference/Learner.html) can be
instantiated via
[lrn()](https://mlr3.mlr-org.com/reference/mlr_sugar.html):

    lrn("regr.rfsrc")

## Meta Information

- Task type: “regr”

- Predict Types: “response”

- Feature Types: “logical”, “integer”, “numeric”, “factor”

- Required Packages: [mlr3](https://CRAN.R-project.org/package=mlr3),
  [mlr3extralearners](https://CRAN.R-project.org/package=mlr3extralearners),
  [randomForestSRC](https://CRAN.R-project.org/package=randomForestSRC)

## Parameters

|  |  |  |  |  |
|----|----|----|----|----|
| Id | Type | Default | Levels | Range |
| ntree | integer | 500 |  | \\\[1, \infty)\\ |
| mtry | integer | NULL |  | \\\[1, \infty)\\ |
| mtry.ratio | numeric | \- |  | \\\[0, 1\]\\ |
| nodesize | integer | 5 |  | \\\[1, \infty)\\ |
| nodedepth | integer | NULL |  | \\\[1, \infty)\\ |
| splitrule | character | mse | mse, quantile.regr, la.quantile.regr, random, mse.unwt, mse.hvwt | \- |
| nsplit | integer | NULL |  | \\\[0, \infty)\\ |
| importance | character | FALSE | FALSE, TRUE, none, permute, random, anti | \- |
| block.size | integer | \- |  | \\\[1, \infty)\\ |
| bootstrap | character | by.root | by.root, by.user, none | \- |
| samptype | character | swor | swor, swr | \- |
| samp | untyped | NULL |  | \- |
| membership | logical | FALSE | TRUE, FALSE | \- |
| sampsize | untyped | \- |  | \- |
| sampsize.ratio | numeric | \- |  | \\\[0, 1\]\\ |
| na.action | character | na.omit | na.omit, na.impute | \- |
| nimpute | integer | 1 |  | \\\[1, \infty)\\ |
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
| cores | integer | 1 |  | \\\[1, \infty)\\ |
| save.memory | logical | FALSE | TRUE, FALSE | \- |
| perf.type | character | NULL | none, default, standard | \- |
| case.depth | logical | FALSE | TRUE, FALSE | \- |
| marginal.xvar | untyped | NULL |  | \- |

## Custom mlr3 parameters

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

## References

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
[`mlr3::LearnerRegr`](https://mlr3.mlr-org.com/reference/LearnerRegr.html)
-\> `LearnerRegrRandomForestSRC`

## Methods

### Public methods

- [`LearnerRegrRandomForestSRC$new()`](#method-LearnerRegrRandomForestSRC-initialize)

- [`LearnerRegrRandomForestSRC$importance()`](#method-LearnerRegrRandomForestSRC-importance)

- [`LearnerRegrRandomForestSRC$selected_features()`](#method-LearnerRegrRandomForestSRC-selected_features)

- [`LearnerRegrRandomForestSRC$oob_error()`](#method-LearnerRegrRandomForestSRC-oob_error)

- [`LearnerRegrRandomForestSRC$clone()`](#method-LearnerRegrRandomForestSRC-clone)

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
- [`mlr3::LearnerRegr$predict_newdata_fast()`](https://mlr3.mlr-org.com/reference/LearnerRegr.html#method-predict_newdata_fast)

------------------------------------------------------------------------

### `LearnerRegrRandomForestSRC$new()`

Creates a new instance of this
[R6](https://r6.r-lib.org/reference/R6Class.html) class.

#### Usage

    LearnerRegrRandomForestSRC$new()

------------------------------------------------------------------------

### `LearnerRegrRandomForestSRC$importance()`

The importance scores are extracted from the model slot `importance`.

#### Usage

    LearnerRegrRandomForestSRC$importance()

#### Returns

Named [`numeric()`](https://rdrr.io/r/base/numeric.html).

------------------------------------------------------------------------

### `LearnerRegrRandomForestSRC$selected_features()`

Returns the features used in at least one split, based on the model's
`var.used` counts. Set `var.used = "all.trees"` before training to
record split counts.

#### Usage

    LearnerRegrRandomForestSRC$selected_features()

#### Returns

[`character()`](https://rdrr.io/r/base/character.html).

------------------------------------------------------------------------

### `LearnerRegrRandomForestSRC$oob_error()`

Returns the final overall out-of-bag (OOB) error.

#### Usage

    LearnerRegrRandomForestSRC$oob_error()

#### Returns

`numeric(1)`, or `NA_real_` when OOB error is unavailable.

------------------------------------------------------------------------

### `LearnerRegrRandomForestSRC$clone()`

The objects of this class are cloneable with this method.

#### Usage

    LearnerRegrRandomForestSRC$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
# Define the Learner
learner = lrn("regr.rfsrc", importance = "TRUE")
print(learner)
#> 
#> ── <LearnerRegrRandomForestSRC> (regr.rfsrc): Random Forest ────────────────────
#> • Model: -
#> • Parameters: importance=TRUE
#> • Packages: mlr3, mlr3extralearners, and randomForestSRC
#> • Predict Types: [response]
#> • Feature Types: logical, integer, numeric, and factor
#> • Encapsulation: none (fallback: -)
#> • Properties: importance, missings, oob_error, selected_features, and weights
#> • Other settings: use_weights = 'use', predict_raw = 'FALSE'

# Define a Task
task = tsk("mtcars")
# Create train and test set
ids = partition(task)

# Train the learner on the training ids
learner$train(task, row_ids = ids$train)

print(learner$model)
#>                          Sample size: 21
#>                      Number of trees: 500
#>            Forest terminal node size: 5
#>        Average no. of terminal nodes: 2.156
#> No. of variables tried at each split: 4
#>               Total no. of variables: 10
#>        Resampling used to grow trees: swor
#>     Resample size used to grow trees: 13
#>                             Analysis: RF-R
#>                               Family: regr
#>                       Splitting rule: mse *random*
#>        Number of random split points: 10
#>                      (OOB) R squared: 0.69725023
#>    (OOB) Requested performance error: 13.32743411
#> 
print(learner$importance())
#>        disp         cyl          wt          hp          vs        gear 
#> 23.61893776 16.57364913 12.03977674 11.16235308  2.85451536  0.79471054 
#>        carb        drat          am        qsec 
#>  0.59097939  0.33097581  0.09110869  0.07884844 

# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> regr.mse 
#> 5.810866 
```
