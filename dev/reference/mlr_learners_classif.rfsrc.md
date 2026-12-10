# Classification Random Forest SRC Learner

Random forest for classification. Calls
[`randomForestSRC::rfsrc()`](https://www.randomforestsrc.org//reference/rfsrc.html)
from
[randomForestSRC](https://CRAN.R-project.org/package=randomForestSRC).

## Dictionary

This [Learner](https://mlr3.mlr-org.com/reference/Learner.html) can be
instantiated via
[lrn()](https://mlr3.mlr-org.com/reference/mlr_sugar.html):

    lrn("classif.rfsrc")

## Meta Information

- Task type: “classif”

- Predict Types: “response”, “prob”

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
| nodesize | integer | 1 |  | \\\[1, \infty)\\ |
| nodedepth | integer | NULL |  | \\\[1, \infty)\\ |
| splitrule | character | gini | gini, auc, entropy, random, gini.unwt, gini.hvwt | \- |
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
| perf.type | character | NULL | none, default, standard, misclass, brier, gmean, g.mean | \- |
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
[`mlr3::LearnerClassif`](https://mlr3.mlr-org.com/reference/LearnerClassif.html)
-\> `LearnerClassifRandomForestSRC`

## Methods

### Public methods

- [`LearnerClassifRandomForestSRC$new()`](#method-LearnerClassifRandomForestSRC-initialize)

- [`LearnerClassifRandomForestSRC$importance()`](#method-LearnerClassifRandomForestSRC-importance)

- [`LearnerClassifRandomForestSRC$selected_features()`](#method-LearnerClassifRandomForestSRC-selected_features)

- [`LearnerClassifRandomForestSRC$oob_error()`](#method-LearnerClassifRandomForestSRC-oob_error)

- [`LearnerClassifRandomForestSRC$clone()`](#method-LearnerClassifRandomForestSRC-clone)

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
- [`mlr3::LearnerClassif$predict_newdata_fast()`](https://mlr3.mlr-org.com/reference/LearnerClassif.html#method-predict_newdata_fast)

------------------------------------------------------------------------

### `LearnerClassifRandomForestSRC$new()`

Creates a new instance of this
[R6](https://r6.r-lib.org/reference/R6Class.html) class.

#### Usage

    LearnerClassifRandomForestSRC$new()

------------------------------------------------------------------------

### `LearnerClassifRandomForestSRC$importance()`

The importance scores are extracted from the model slot `importance`,
returned for 'all'.

#### Usage

    LearnerClassifRandomForestSRC$importance()

#### Returns

Named [`numeric()`](https://rdrr.io/r/base/numeric.html).

------------------------------------------------------------------------

### `LearnerClassifRandomForestSRC$selected_features()`

Returns the features used in at least one split, based on the model's
`var.used` counts. Set `var.used = "all.trees"` before training to
record split counts.

#### Usage

    LearnerClassifRandomForestSRC$selected_features()

#### Returns

[`character()`](https://rdrr.io/r/base/character.html).

------------------------------------------------------------------------

### `LearnerClassifRandomForestSRC$oob_error()`

Returns the final overall out-of-bag (OOB) error.

#### Usage

    LearnerClassifRandomForestSRC$oob_error()

#### Returns

`numeric(1)`, or `NA_real_` when OOB error is unavailable.

------------------------------------------------------------------------

### `LearnerClassifRandomForestSRC$clone()`

The objects of this class are cloneable with this method.

#### Usage

    LearnerClassifRandomForestSRC$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
# Define the Learner
learner = lrn("classif.rfsrc", importance = "TRUE")
print(learner)
#> 
#> ── <LearnerClassifRandomForestSRC> (classif.rfsrc): Random Forest ──────────────
#> • Model: -
#> • Parameters: importance=TRUE
#> • Packages: mlr3, mlr3extralearners, and randomForestSRC
#> • Predict Types: [response] and prob
#> • Feature Types: logical, integer, numeric, and factor
#> • Encapsulation: none (fallback: -)
#> • Properties: importance, missings, multiclass, oob_error, selected_features,
#> twoclass, and weights
#> • Other settings: use_weights = 'use', predict_raw = 'FALSE'

# Define a Task
task = tsk("sonar")
# Create train and test set
ids = partition(task)

# Train the learner on the training ids
learner$train(task, row_ids = ids$train)

print(learner$model)
#>                          Sample size: 139
#>            Frequency of class labels: M=75, R=64
#>                      Number of trees: 500
#>            Forest terminal node size: 1
#>        Average no. of terminal nodes: 17.358
#> No. of variables tried at each split: 8
#>               Total no. of variables: 60
#>        Resampling used to grow trees: swor
#>     Resample size used to grow trees: 88
#>                             Analysis: RF-C
#>                               Family: class
#>                       Splitting rule: gini *random*
#>        Number of random split points: 10
#>                     Imbalanced ratio: 1.1719
#>                    (OOB) Brier score: 0.14520247
#>         (OOB) Normalized Brier score: 0.58080989
#>                            (OOB) AUC: 0.90270833
#>                       (OOB) Log-loss: 0.45510087
#>                         (OOB) PR-AUC: 0.88783103
#>                         (OOB) G-mean: 0.79843597
#>    (OOB) Requested performance error: 0.18705036, 0.09333333, 0.296875
#> 
#> Confusion matrix:
#> 
#>           predicted
#>   observed  M  R class.error class.freq
#>          M 68  7      0.0933         75
#>          R 19 45      0.2969         64
#> 
#>       (OOB) Misclassification rate: 0.1870504
#> 
#> Random-classifier baselines (uniform):
#>    Brier: 0.25   Normalized Brier: 1   Log-loss: 0.69314718   PR-AUC: 0.46043165
print(learner$importance())
#>         V11          V9         V10         V12         V48         V47 
#> 0.070692536 0.053180722 0.033698395 0.031939878 0.031706754 0.023687243 
#>         V45         V17         V49          V5          V6         V54 
#> 0.022199868 0.020503775 0.019191011 0.016552784 0.015686397 0.015370852 
#>         V52          V4         V36         V26         V20         V18 
#> 0.014838050 0.014786410 0.014510080 0.014080523 0.012214419 0.012013606 
#>         V51         V50         V39         V13         V16         V15 
#> 0.011633574 0.011081310 0.010907040 0.010905998 0.010769100 0.009731579 
#>         V34         V53          V1         V27         V46         V25 
#> 0.009705097 0.009415244 0.009333091 0.009014159 0.008860954 0.008720091 
#>         V55         V40         V14         V28          V7         V21 
#> 0.008415348 0.007543741 0.007151341 0.006971485 0.006702851 0.006551561 
#>          V8         V44         V35         V23         V19         V32 
#> 0.005799339 0.005670081 0.005519114 0.005234425 0.005223955 0.004950139 
#>         V30         V37         V31         V57         V33          V2 
#> 0.004937225 0.004687760 0.004355415 0.004226374 0.004216666 0.004195523 
#>         V42         V24         V29         V59         V60         V22 
#> 0.004065467 0.003492137 0.003052938 0.002907214 0.002771716 0.002761306 
#>         V43         V41         V56         V58          V3         V38 
#> 0.002479635 0.002325266 0.002211018 0.002053425 0.001733963 0.001031390 

# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> classif.ce 
#>  0.1304348 
```
