# Classification Naive Bayes Learner From Weka

Naive Bayes Classifier Using Estimator Classes. Calls
[`RWeka::make_Weka_classifier()`](https://rdrr.io/pkg/RWeka/man/Weka_interfaces.html)
from [RWeka](https://CRAN.R-project.org/package=RWeka).

## Custom mlr3 parameters

- `output_debug_info`:

  - original id: output-debug-info

- `do_not_check_capabilities`:

  - original id: do-not-check-capabilities

- `num_decimal_places`:

  - original id: num-decimal-places

- `batch_size`:

  - original id: batch-size

- Reason for change: This learner contains changed ids of the following
  control arguments since their ids contain irregular pattern

## Dictionary

This [Learner](https://mlr3.mlr-org.com/reference/Learner.html) can be
instantiated via
[lrn()](https://mlr3.mlr-org.com/reference/mlr_sugar.html):

    lrn("classif.naive_bayes_weka")

## Meta Information

- Task type: “classif”

- Predict Types: “response”, “prob”

- Feature Types: “logical”, “integer”, “numeric”, “factor”, “ordered”

- Required Packages: [mlr3](https://CRAN.R-project.org/package=mlr3),
  [mlr3extralearners](https://CRAN.R-project.org/package=mlr3extralearners),
  [RWeka](https://CRAN.R-project.org/package=RWeka)

## Parameters

|                           |         |         |             |                  |
|---------------------------|---------|---------|-------------|------------------|
| Id                        | Type    | Default | Levels      | Range            |
| subset                    | untyped | \-      |             | \-               |
| na.action                 | untyped | \-      |             | \-               |
| K                         | logical | FALSE   | TRUE, FALSE | \-               |
| D                         | logical | FALSE   | TRUE, FALSE | \-               |
| O                         | logical | FALSE   | TRUE, FALSE | \-               |
| output_debug_info         | logical | FALSE   | TRUE, FALSE | \-               |
| do_not_check_capabilities | logical | FALSE   | TRUE, FALSE | \-               |
| num_decimal_places        | integer | 2       |             | \\\[1, \infty)\\ |
| batch_size                | integer | 100     |             | \\\[1, \infty)\\ |
| options                   | untyped | NULL    |             | \-               |

## References

John GH, Langley P (1995). “Estimating Continuous Distributions in
Bayesian Classifiers.” In *Eleventh Conference on Uncertainty in
Artificial Intelligence*, 338-345.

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

damirpolat

## Super classes

[`mlr3::Learner`](https://mlr3.mlr-org.com/reference/Learner.html) -\>
[`mlr3::LearnerClassif`](https://mlr3.mlr-org.com/reference/LearnerClassif.html)
-\> `LearnerClassifNaiveBayesWeka`

## Active bindings

- `marshaled`:

  (`logical(1)`)  
  Whether the learner has been marshaled.

## Methods

### Public methods

- [`LearnerClassifNaiveBayesWeka$new()`](#method-LearnerClassifNaiveBayesWeka-initialize)

- [`LearnerClassifNaiveBayesWeka$marshal()`](#method-LearnerClassifNaiveBayesWeka-marshal)

- [`LearnerClassifNaiveBayesWeka$unmarshal()`](#method-LearnerClassifNaiveBayesWeka-unmarshal)

- [`LearnerClassifNaiveBayesWeka$clone()`](#method-LearnerClassifNaiveBayesWeka-clone)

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
- [`mlr3::Learner$selected_features()`](https://mlr3.mlr-org.com/reference/Learner.html#method-selected_features)
- [`mlr3::Learner$train()`](https://mlr3.mlr-org.com/reference/Learner.html#method-train)
- [`mlr3::LearnerClassif$predict_newdata_fast()`](https://mlr3.mlr-org.com/reference/LearnerClassif.html#method-predict_newdata_fast)

------------------------------------------------------------------------

### `LearnerClassifNaiveBayesWeka$new()`

Creates a new instance of this
[R6](https://r6.r-lib.org/reference/R6Class.html) class.

#### Usage

    LearnerClassifNaiveBayesWeka$new()

------------------------------------------------------------------------

### `LearnerClassifNaiveBayesWeka$marshal()`

Marshal the learner's model.

#### Usage

    LearnerClassifNaiveBayesWeka$marshal(...)

#### Arguments

- `...`:

  (any)  
  Additional arguments passed to
  [`mlr3::marshal_model()`](https://mlr3.mlr-org.com/reference/marshaling.html).

------------------------------------------------------------------------

### `LearnerClassifNaiveBayesWeka$unmarshal()`

Unmarshal the learner's model.

#### Usage

    LearnerClassifNaiveBayesWeka$unmarshal(...)

#### Arguments

- `...`:

  (any)  
  Additional arguments passed to
  [`mlr3::unmarshal_model()`](https://mlr3.mlr-org.com/reference/marshaling.html).

------------------------------------------------------------------------

### `LearnerClassifNaiveBayesWeka$clone()`

The objects of this class are cloneable with this method.

#### Usage

    LearnerClassifNaiveBayesWeka$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
# Define the Learner
learner = lrn("classif.naive_bayes_weka")
print(learner)
#> 
#> ── <LearnerClassifNaiveBayesWeka> (classif.naive_bayes_weka): Naive Bayes ──────
#> • Model: -
#> • Parameters: list()
#> • Packages: mlr3, mlr3extralearners, and RWeka
#> • Predict Types: [response] and prob
#> • Feature Types: logical, integer, numeric, factor, and ordered
#> • Encapsulation: none (fallback: -)
#> • Properties: marshal, missings, multiclass, and twoclass
#> • Other settings: use_weights = 'error', predict_raw = 'FALSE'

# Define a Task
task = tsk("sonar")

# Create train and test set
ids = partition(task)

# Train the learner on the training ids
learner$train(task, row_ids = ids$train)

print(learner$model)
#> Naive Bayes Classifier
#> 
#>                  Class
#> Attribute            M       R
#>                 (0.52)  (0.48)
#> ===============================
#> V1
#>   mean           0.0364  0.0243
#>   std. dev.      0.0257  0.0157
#>   weight sum         72      67
#>   precision       0.001   0.001
#> 
#> V10
#>   mean           0.2592  0.1565
#>   std. dev.      0.1404  0.1009
#>   weight sum         72      67
#>   precision      0.0047  0.0047
#> 
#> V11
#>   mean            0.293  0.1742
#>   std. dev.      0.1258  0.0936
#>   weight sum         72      67
#>   precision      0.0047  0.0047
#> 
#> V12
#>   mean           0.3084  0.1784
#>   std. dev.      0.1202  0.1112
#>   weight sum         72      67
#>   precision      0.0041  0.0041
#> 
#> V13
#>   mean           0.3138  0.2167
#>   std. dev.      0.1302  0.1193
#>   weight sum         72      67
#>   precision      0.0051  0.0051
#> 
#> V14
#>   mean           0.3144  0.2711
#>   std. dev.      0.1442  0.1555
#>   weight sum         72      67
#>   precision      0.0056  0.0056
#> 
#> V15
#>   mean           0.3259   0.321
#>   std. dev.      0.1813  0.2185
#>   weight sum         72      67
#>   precision      0.0063  0.0063
#> 
#> V16
#>   mean           0.3744  0.3897
#>   std. dev.      0.1986  0.2607
#>   weight sum         72      67
#>   precision      0.0071  0.0071
#> 
#> V17
#>   mean           0.4003  0.4323
#>   std. dev.      0.2285  0.2919
#>   weight sum         72      67
#>   precision      0.0069  0.0069
#> 
#> V18
#>   mean           0.4393  0.4533
#>   std. dev.      0.2435  0.2758
#>   weight sum         72      67
#>   precision      0.0068  0.0068
#> 
#> V19
#>   mean           0.5209  0.4609
#>   std. dev.      0.2453  0.2596
#>   weight sum         72      67
#>   precision      0.0069  0.0069
#> 
#> V2
#>   mean           0.0495  0.0314
#>   std. dev.      0.0408  0.0259
#>   weight sum         72      67
#>   precision      0.0018  0.0018
#> 
#> V20
#>   mean           0.6148  0.4927
#>   std. dev.      0.2583  0.2504
#>   weight sum         72      67
#>   precision      0.0068  0.0068
#> 
#> V21
#>   mean           0.6719  0.5438
#>   std. dev.      0.2592  0.2339
#>   weight sum         72      67
#>   precision      0.0071  0.0071
#> 
#> V22
#>   mean           0.6746  0.5904
#>   std. dev.      0.2409  0.2364
#>   weight sum         72      67
#>   precision      0.0073  0.0073
#> 
#> V23
#>   mean            0.672   0.642
#>   std. dev.      0.2489  0.2336
#>   weight sum         72      67
#>   precision      0.0071  0.0071
#> 
#> V24
#>   mean           0.6877  0.6938
#>   std. dev.      0.2471   0.213
#>   weight sum         72      67
#>   precision      0.0073  0.0073
#> 
#> V25
#>   mean            0.681  0.7124
#>   std. dev.      0.2502  0.2269
#>   weight sum         72      67
#>   precision      0.0075  0.0075
#> 
#> V26
#>   mean           0.7054  0.7239
#>   std. dev.      0.2379  0.2264
#>   weight sum         72      67
#>   precision      0.0066  0.0066
#> 
#> V27
#>   mean           0.7227  0.7044
#>   std. dev.      0.2626  0.2094
#>   weight sum         72      67
#>   precision      0.0073  0.0073
#> 
#> V28
#>   mean           0.7186   0.679
#>   std. dev.      0.2534  0.1929
#>   weight sum         72      67
#>   precision      0.0074  0.0074
#> 
#> V29
#>   mean           0.6493  0.6408
#>   std. dev.      0.2456  0.2277
#>   weight sum         72      67
#>   precision      0.0074  0.0074
#> 
#> V3
#>   mean           0.0551  0.0367
#>   std. dev.      0.0484  0.0304
#>   weight sum         72      67
#>   precision      0.0023  0.0023
#> 
#> V30
#>   mean           0.5865  0.6078
#>   std. dev.      0.2235  0.2276
#>   weight sum         72      67
#>   precision      0.0071  0.0071
#> 
#> V31
#>   mean           0.4847  0.5496
#>   std. dev.      0.2333  0.2021
#>   weight sum         72      67
#>   precision      0.0066  0.0066
#> 
#> V32
#>   mean           0.4384  0.4513
#>   std. dev.       0.212  0.2184
#>   weight sum         72      67
#>   precision      0.0064  0.0064
#> 
#> V33
#>   mean           0.3956  0.4378
#>   std. dev.      0.1917   0.218
#>   weight sum         72      67
#>   precision      0.0068  0.0068
#> 
#> V34
#>   mean           0.3686  0.4458
#>   std. dev.      0.2138  0.2528
#>   weight sum         72      67
#>   precision      0.0068  0.0068
#> 
#> V35
#>   mean           0.3472  0.4692
#>   std. dev.      0.2602  0.2594
#>   weight sum         72      67
#>   precision      0.0072  0.0072
#> 
#> V36
#>   mean            0.342  0.4789
#>   std. dev.      0.2558  0.2663
#>   weight sum         72      67
#>   precision      0.0072  0.0072
#> 
#> V37
#>   mean           0.3487  0.4229
#>   std. dev.      0.2282  0.2455
#>   weight sum         72      67
#>   precision      0.0065  0.0065
#> 
#> V38
#>   mean           0.3554   0.345
#>   std. dev.       0.207  0.2209
#>   weight sum         72      67
#>   precision       0.007   0.007
#> 
#> V39
#>   mean           0.3485  0.2994
#>   std. dev.      0.1792  0.2042
#>   weight sum         72      67
#>   precision      0.0062  0.0062
#> 
#> V4
#>   mean           0.0707  0.0406
#>   std. dev.      0.0626  0.0296
#>   weight sum         72      67
#>   precision      0.0033  0.0033
#> 
#> V40
#>   mean           0.3183  0.3072
#>   std. dev.      0.1617  0.1765
#>   weight sum         72      67
#>   precision      0.0063  0.0063
#> 
#> V41
#>   mean           0.3053  0.2764
#>   std. dev.      0.1718   0.163
#>   weight sum         72      67
#>   precision      0.0054  0.0054
#> 
#> V42
#>   mean           0.3104  0.2491
#>   std. dev.      0.1678  0.1557
#>   weight sum         72      67
#>   precision      0.0059  0.0059
#> 
#> V43
#>   mean           0.2712  0.2131
#>   std. dev.      0.1412  0.1225
#>   weight sum         72      67
#>   precision      0.0056  0.0056
#> 
#> V44
#>   mean           0.2488   0.181
#>   std. dev.      0.1488  0.1098
#>   weight sum         72      67
#>   precision      0.0058  0.0058
#> 
#> V45
#>   mean           0.2507  0.1499
#>   std. dev.      0.1702  0.0896
#>   weight sum         72      67
#>   precision      0.0047  0.0047
#> 
#> V46
#>   mean           0.1998  0.1248
#>   std. dev.      0.1389  0.0833
#>   weight sum         72      67
#>   precision      0.0047  0.0047
#> 
#> V47
#>   mean           0.1421  0.0967
#>   std. dev.      0.0859  0.0595
#>   weight sum         72      67
#>   precision      0.0032  0.0032
#> 
#> V48
#>   mean           0.1089  0.0704
#>   std. dev.      0.0623  0.0447
#>   weight sum         72      67
#>   precision      0.0021  0.0021
#> 
#> V49
#>   mean           0.0628  0.0386
#>   std. dev.      0.0355  0.0277
#>   weight sum         72      67
#>   precision      0.0014  0.0014
#> 
#> V5
#>   mean           0.0908  0.0637
#>   std. dev.      0.0631  0.0455
#>   weight sum         72      67
#>   precision       0.003   0.003
#> 
#> V50
#>   mean            0.023  0.0177
#>   std. dev.      0.0135  0.0117
#>   weight sum         72      67
#>   precision      0.0007  0.0007
#> 
#> V51
#>   mean           0.0189  0.0124
#>   std. dev.      0.0122  0.0092
#>   weight sum         72      67
#>   precision      0.0007  0.0007
#> 
#> V52
#>   mean           0.0172  0.0106
#>   std. dev.      0.0099  0.0075
#>   weight sum         72      67
#>   precision      0.0004  0.0004
#> 
#> V53
#>   mean           0.0118  0.0094
#>   std. dev.      0.0073  0.0058
#>   weight sum         72      67
#>   precision      0.0004  0.0004
#> 
#> V54
#>   mean           0.0125  0.0092
#>   std. dev.      0.0083  0.0053
#>   weight sum         72      67
#>   precision      0.0003  0.0003
#> 
#> V55
#>   mean           0.0094   0.008
#>   std. dev.      0.0073  0.0044
#>   weight sum         72      67
#>   precision      0.0004  0.0004
#> 
#> V56
#>   mean           0.0091  0.0072
#>   std. dev.      0.0059  0.0042
#>   weight sum         72      67
#>   precision      0.0003  0.0003
#> 
#> V57
#>   mean           0.0075  0.0071
#>   std. dev.      0.0047  0.0047
#>   weight sum         72      67
#>   precision      0.0003  0.0003
#> 
#> V58
#>   mean           0.0088  0.0064
#>   std. dev.      0.0069  0.0045
#>   weight sum         72      67
#>   precision      0.0004  0.0004
#> 
#> V59
#>   mean           0.0086  0.0069
#>   std. dev.      0.0072  0.0048
#>   weight sum         72      67
#>   precision      0.0004  0.0004
#> 
#> V6
#>   mean           0.1173  0.0973
#>   std. dev.      0.0554  0.0637
#>   weight sum         72      67
#>   precision      0.0027  0.0027
#> 
#> V60
#>   mean           0.0077  0.0061
#>   std. dev.      0.0064  0.0039
#>   weight sum         72      67
#>   precision      0.0005  0.0005
#> 
#> V7
#>   mean           0.1328  0.1169
#>   std. dev.      0.0565   0.061
#>   weight sum         72      67
#>   precision      0.0027  0.0027
#> 
#> V8
#>   mean           0.1544   0.116
#>   std. dev.      0.0962   0.068
#>   weight sum         72      67
#>   precision      0.0034  0.0034
#> 
#> V9
#>   mean           0.2253  0.1366
#>   std. dev.      0.1356  0.0873
#>   weight sum         72      67
#>   precision      0.0049  0.0049
#> 
#> 


# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> classif.ce 
#>  0.3623188 
```
