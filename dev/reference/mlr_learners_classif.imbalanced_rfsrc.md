# Classification Imbalanced Random Forest Src Learner

Imbalanced Random forest for classification between two classes. Calls
[`randomForestSRC::imbalanced.rfsrc()`](https://www.randomforestsrc.org//reference/imbalanced.rfsrc.html)
from
[randomForestSRC](https://CRAN.R-project.org/package=randomForestSRC).

## Sampling and performance

The random forest quantile classifier (RFQ, `method = "rfq"`) uses the
training prevalence of the minority class as its probability threshold
for class assignment. The balanced random forest (BRF, `method = "brf"`)
changes how each tree is sampled to address class imbalance. BRF
supplies its own case weights, sample size, and sampling with
replacement. Use unweighted training data and leave `sampsize`,
`sampsize.ratio`, and `samptype` unset for BRF. For RFQ and standard
classification, setting `ratio` supplies a custom sample and replaces
`bootstrap` and `samp`. With `perf.type = NULL`, RFQ and BRF use
normalized Brier error, and standard classification uses
misclassification error. The upstream training default for `block.size`
is `NULL`, including when importance is enabled. With `fast = TRUE`, RFQ
and standard classification use the defaults of `rfsrc.fast()` for
sampling, the number of candidate split points, and forest storage.

## Dictionary

This [Learner](https://mlr3.mlr-org.com/reference/Learner.html) can be
instantiated via
[lrn()](https://mlr3.mlr-org.com/reference/mlr_sugar.html):

    lrn("classif.imbalanced_rfsrc")

## Meta Information

- Task type: “classif”

- Predict Types: “response”, “prob”

- Feature Types: “logical”, “integer”, “numeric”, “factor”, “ordered”

- Required Packages: [mlr3](https://CRAN.R-project.org/package=mlr3),
  [mlr3extralearners](https://CRAN.R-project.org/package=mlr3extralearners),
  [randomForestSRC](https://CRAN.R-project.org/package=randomForestSRC)

## Parameters

|  |  |  |  |  |
|----|----|----|----|----|
| Id | Type | Default | Levels | Range |
| ntree | integer | 3000 |  | \\\[1, \infty)\\ |
| method | character | rfq | rfq, brf, standard | \- |
| block.size | integer | NULL |  | \\\[1, \infty)\\ |
| fast | logical | FALSE | TRUE, FALSE | \- |
| ratio | numeric | NULL |  | \\\[0, 1\]\\ |
| mtry | integer | NULL |  | \\\[1, \infty)\\ |
| mtry.ratio | numeric | \- |  | \\\[0, 1\]\\ |
| nodesize | integer | 1 |  | \\\[1, \infty)\\ |
| nodedepth | integer | NULL |  | \\\[1, \infty)\\ |
| splitrule | character | auc | gini, auc, entropy, random, gini.unwt, gini.hvwt | \- |
| nsplit | integer | NULL |  | \\\[0, \infty)\\ |
| importance | character | FALSE | FALSE, TRUE, none, permute, random, anti | \- |
| bootstrap | character | by.root | by.root, by.user, none | \- |
| samptype | character | \- | swor, swr | \- |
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
| forest | logical | \- | TRUE, FALSE | \- |
| var.used | character | FALSE | FALSE, all.trees | \- |
| split.depth | character | FALSE | FALSE, all.trees, by.tree | \- |
| seed | integer | NULL |  | \\(-\infty, -1\]\\ |
| do.trace | numeric | FALSE |  | \\\[0, \infty)\\ |
| get.tree | untyped | NULL |  | \- |
| outcome | character | train | train | \- |
| ptn.count | integer | 0 |  | \\\[0, 0\]\\ |
| cores | integer | 1 |  | \\\[1, \infty)\\ |
| save.memory | logical | \- | TRUE, FALSE | \- |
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

O’Brien R, Ishwaran H (2019). “A random forests quantile classifier for
class imbalanced data.” *Pattern Recognition*, **90**, 232–249.
[doi:10.1016/j.patcog.2019.01.036](https://doi.org/10.1016/j.patcog.2019.01.036)
.

Chao C, Leo B (2004). “Using Random Forest to Learn Imbalanced Data.”
*University of California, Berkeley*.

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

HarutyunyanLiana

bblodfon

## Super classes

[`mlr3::Learner`](https://mlr3.mlr-org.com/reference/Learner.html) -\>
[`mlr3::LearnerClassif`](https://mlr3.mlr-org.com/reference/LearnerClassif.html)
-\> `LearnerClassifImbalancedRandomForestSRC`

## Methods

### Public methods

- [`LearnerClassifImbalancedRandomForestSRC$new()`](#method-LearnerClassifImbalancedRandomForestSRC-initialize)

- [`LearnerClassifImbalancedRandomForestSRC$importance()`](#method-LearnerClassifImbalancedRandomForestSRC-importance)

- [`LearnerClassifImbalancedRandomForestSRC$selected_features()`](#method-LearnerClassifImbalancedRandomForestSRC-selected_features)

- [`LearnerClassifImbalancedRandomForestSRC$oob_error()`](#method-LearnerClassifImbalancedRandomForestSRC-oob_error)

- [`LearnerClassifImbalancedRandomForestSRC$clone()`](#method-LearnerClassifImbalancedRandomForestSRC-clone)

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

### `LearnerClassifImbalancedRandomForestSRC$new()`

Creates a new instance of this
[R6](https://r6.r-lib.org/reference/R6Class.html) class.

#### Usage

    LearnerClassifImbalancedRandomForestSRC$new()

------------------------------------------------------------------------

### `LearnerClassifImbalancedRandomForestSRC$importance()`

The importance scores are extracted from the slot `importance`.

#### Usage

    LearnerClassifImbalancedRandomForestSRC$importance()

#### Returns

Named [`numeric()`](https://rdrr.io/r/base/numeric.html).

------------------------------------------------------------------------

### `LearnerClassifImbalancedRandomForestSRC$selected_features()`

Returns the features used in at least one split, based on the model's
`var.used` counts. Set `var.used = "all.trees"` before training to
record split counts.

#### Usage

    LearnerClassifImbalancedRandomForestSRC$selected_features()

#### Returns

[`character()`](https://rdrr.io/r/base/character.html).

------------------------------------------------------------------------

### `LearnerClassifImbalancedRandomForestSRC$oob_error()`

Returns the final overall out-of-bag (OOB) error.

#### Usage

    LearnerClassifImbalancedRandomForestSRC$oob_error()

#### Returns

`numeric(1)`, or `NA_real_` when OOB error is unavailable.

------------------------------------------------------------------------

### `LearnerClassifImbalancedRandomForestSRC$clone()`

The objects of this class are cloneable with this method.

#### Usage

    LearnerClassifImbalancedRandomForestSRC$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
# Define the Learner
learner = lrn("classif.imbalanced_rfsrc", importance = "TRUE")
print(learner)
#> 
#> ── <LearnerClassifImbalancedRandomForestSRC> (classif.imbalanced_rfsrc): Imbalan
#> • Model: -
#> • Parameters: importance=TRUE
#> • Packages: mlr3, mlr3extralearners, and randomForestSRC
#> • Predict Types: [response] and prob
#> • Feature Types: logical, integer, numeric, factor, and ordered
#> • Encapsulation: none (fallback: -)
#> • Properties: importance, missings, oob_error, selected_features, twoclass, and
#> weights
#> • Other settings: use_weights = 'use', predict_raw = 'FALSE'

# Define a Task
task = tsk("sonar")
# Create train and test set
ids = partition(task)

# Train the learner on the training ids
learner$train(task, row_ids = ids$train)

print(learner$model)
#>                          Sample size: 139
#>            Frequency of class labels: M=69, R=70
#>                      Number of trees: 3000
#>            Forest terminal node size: 1
#>        Average no. of terminal nodes: 17.2593
#> No. of variables tried at each split: 8
#>               Total no. of variables: 60
#>        Resampling used to grow trees: swor
#>     Resample size used to grow trees: 88
#>                             Analysis: RFQ
#>                               Family: class
#>                       Splitting rule: auc *random*
#>        Number of random split points: 10
#>                     Imbalanced ratio: 1.0145
#>                    (OOB) Brier score: 0.14496647
#>         (OOB) Normalized Brier score: 0.57986589
#>                            (OOB) AUC: 0.9
#>                       (OOB) Log-loss: 0.4521504
#>                         (OOB) PR-AUC: 0.90407085
#>                         (OOB) G-mean: 0.79308607
#>    (OOB) Requested performance error: 0.57986589, 0.28993294, 0.28993294
#> 
#> Confusion matrix:
#> 
#>           predicted
#>   observed  M  R class.error class.freq
#>          M 62  7      0.1014         69
#>          R 21 49      0.3000         70
#> 
#>       (OOB) Misclassification rate: 0.2014388
#> 
#> Random-classifier baselines (uniform):
#>    Brier: 0.25   Normalized Brier: 1   Log-loss: 0.69314718   PR-AUC: 0.49640288
print(learner$importance())
#>           V11           V12           V21            V9           V27 
#>  0.1023575332  0.1021141309  0.0370159545  0.0333423212  0.0316762919 
#>           V20           V10           V36           V52           V49 
#>  0.0313951357  0.0291229523  0.0279568038  0.0268464648  0.0265694545 
#>           V45           V28           V47           V48           V31 
#>  0.0258509218  0.0217264529  0.0209056246  0.0204424774  0.0182940867 
#>           V35           V22           V51           V46           V44 
#>  0.0181677010  0.0179069473  0.0178091536  0.0165944329  0.0157577130 
#>           V37           V33            V1           V17           V58 
#>  0.0148700889  0.0145031868  0.0134558880  0.0131918156  0.0114173154 
#>           V26            V4           V16           V23           V32 
#>  0.0102465492  0.0097221531  0.0094617489  0.0089929141  0.0085559585 
#>            V5           V54           V42           V15           V50 
#>  0.0078886962  0.0078312231  0.0077394122  0.0076817769  0.0076353398 
#>           V18           V43           V59           V55           V13 
#>  0.0072152427  0.0070589958  0.0067655264  0.0056767386  0.0056465054 
#>           V19           V57           V39           V29           V41 
#>  0.0055654063  0.0049675165  0.0047427318  0.0041727385  0.0039569076 
#>           V34            V2            V6           V24            V8 
#>  0.0035131141  0.0033433977  0.0028527426  0.0026216199  0.0023276878 
#>           V38           V60           V53           V25           V14 
#>  0.0021318292  0.0021163320  0.0018455070  0.0015628034  0.0012921735 
#>           V40           V30            V7           V56            V3 
#>  0.0012354177  0.0010771859  0.0009309626 -0.0001982221 -0.0006414284 

# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> classif.ce 
#>  0.1014493 
```
