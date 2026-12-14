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
#>            Frequency of class labels: M=76, R=63
#>                      Number of trees: 500
#>            Forest terminal node size: 1
#>        Average no. of terminal nodes: 16.568
#> No. of variables tried at each split: 8
#>               Total no. of variables: 60
#>        Resampling used to grow trees: swor
#>     Resample size used to grow trees: 88
#>                             Analysis: RF-C
#>                               Family: class
#>                       Splitting rule: gini *random*
#>        Number of random split points: 10
#>                     Imbalanced ratio: 1.2063
#>                    (OOB) Brier score: 0.12705966
#>         (OOB) Normalized Brier score: 0.50823865
#>                            (OOB) AUC: 0.9390142
#>                       (OOB) Log-loss: 0.41048667
#>                         (OOB) PR-AUC: 0.93104307
#>                         (OOB) G-mean: 0.81110711
#>    (OOB) Requested performance error: 0.17266187, 0.07894737, 0.28571429
#> 
#> Confusion matrix:
#> 
#>           predicted
#>   observed  M  R class.error class.freq
#>          M 70  6      0.0789         76
#>          R 18 45      0.2857         63
#> 
#>       (OOB) Misclassification rate: 0.1726619
#> 
#> Random-classifier baselines (uniform):
#>    Brier: 0.25   Normalized Brier: 1   Log-loss: 0.69314718   PR-AUC: 0.45323741
print(learner$importance())
#>           V11           V12           V46            V9           V31 
#>  0.0578953309  0.0410395646  0.0382691449  0.0301615090  0.0292566381 
#>           V17           V18           V21           V15           V49 
#>  0.0267841023  0.0247318681  0.0244368864  0.0230066780  0.0216802219 
#>           V47           V16            V4           V32           V20 
#>  0.0215979449  0.0206613828  0.0205342146  0.0204015293  0.0203038821 
#>           V51           V48           V42           V36           V52 
#>  0.0190702996  0.0177481874  0.0173996264  0.0160442668  0.0152806719 
#>           V45            V6           V33           V27           V13 
#>  0.0150380436  0.0147124647  0.0145659489  0.0121792806  0.0120986814 
#>           V44            V5           V22           V30           V10 
#>  0.0119440222  0.0113006003  0.0104797842  0.0100345765  0.0091997686 
#>           V50           V23           V39           V37           V24 
#>  0.0091715622  0.0090177657  0.0085823475  0.0084722526  0.0081045159 
#>           V35           V43           V57           V34           V41 
#>  0.0074394034  0.0071391558  0.0070952800  0.0070196069  0.0067402090 
#>           V53           V26           V19           V28           V40 
#>  0.0062606314  0.0061056343  0.0056897417  0.0054791420  0.0053458510 
#>           V29           V38           V14           V25           V55 
#>  0.0052378750  0.0050866946  0.0050756609  0.0042093682  0.0036533698 
#>            V8           V54            V2           V59           V56 
#>  0.0036265751  0.0026357184  0.0024849054  0.0021899228  0.0014706806 
#>           V58           V60            V7            V1            V3 
#>  0.0008707618  0.0007629127  0.0002610096  0.0000236357 -0.0005805685 

# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> classif.ce 
#>  0.2318841 
```
