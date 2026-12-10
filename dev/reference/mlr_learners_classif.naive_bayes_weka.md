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
#>                 (0.54)  (0.46)
#> ===============================
#> V1
#>   mean           0.0352  0.0222
#>   std. dev.      0.0261  0.0142
#>   weight sum         75      64
#>   precision      0.0011  0.0011
#> 
#> V10
#>   mean           0.2612  0.1451
#>   std. dev.      0.1375  0.0906
#>   weight sum         75      64
#>   precision      0.0051  0.0051
#> 
#> V11
#>   mean            0.299  0.1566
#>   std. dev.      0.1291  0.0861
#>   weight sum         75      64
#>   precision      0.0052  0.0052
#> 
#> V12
#>   mean           0.3006  0.1739
#>   std. dev.      0.1314   0.102
#>   weight sum         75      64
#>   precision       0.004   0.004
#> 
#> V13
#>   mean           0.3142  0.2005
#>   std. dev.      0.1357  0.1027
#>   weight sum         75      64
#>   precision      0.0051  0.0051
#> 
#> V14
#>   mean           0.3174  0.2447
#>   std. dev.      0.1694  0.1325
#>   weight sum         75      64
#>   precision      0.0072  0.0072
#> 
#> V15
#>   mean           0.3222  0.2805
#>   std. dev.      0.1987   0.193
#>   weight sum         75      64
#>   precision      0.0067  0.0067
#> 
#> V16
#>   mean           0.3692  0.3302
#>   std. dev.      0.2145  0.2256
#>   weight sum         75      64
#>   precision      0.0065  0.0065
#> 
#> V17
#>   mean           0.4063  0.3655
#>   std. dev.      0.2448  0.2749
#>   weight sum         75      64
#>   precision      0.0071  0.0071
#> 
#> V18
#>   mean            0.448  0.4015
#>   std. dev.      0.2592  0.2665
#>   weight sum         75      64
#>   precision      0.0071  0.0071
#> 
#> V19
#>   mean           0.5261  0.4355
#>   std. dev.      0.2596  0.2617
#>   weight sum         75      64
#>   precision      0.0069  0.0069
#> 
#> V2
#>   mean           0.0447  0.0294
#>   std. dev.       0.038  0.0255
#>   weight sum         75      64
#>   precision      0.0019  0.0019
#> 
#> V20
#>   mean           0.6112  0.4782
#>   std. dev.      0.2565  0.2711
#>   weight sum         75      64
#>   precision      0.0067  0.0067
#> 
#> V21
#>   mean           0.6574  0.5272
#>   std. dev.      0.2598  0.2549
#>   weight sum         75      64
#>   precision       0.007   0.007
#> 
#> V22
#>   mean           0.6665  0.5511
#>   std. dev.      0.2399  0.2656
#>   weight sum         75      64
#>   precision      0.0072  0.0072
#> 
#> V23
#>   mean           0.6597  0.6025
#>   std. dev.      0.2537  0.2354
#>   weight sum         75      64
#>   precision       0.007   0.007
#> 
#> V24
#>   mean           0.6603  0.6564
#>   std. dev.       0.249  0.2254
#>   weight sum         75      64
#>   precision      0.0073  0.0073
#> 
#> V25
#>   mean            0.653  0.6764
#>   std. dev.       0.247  0.2424
#>   weight sum         75      64
#>   precision      0.0073  0.0073
#> 
#> V26
#>   mean           0.6954  0.6992
#>   std. dev.      0.2519  0.2229
#>   weight sum         75      64
#>   precision      0.0071  0.0071
#> 
#> V27
#>   mean           0.7097  0.6899
#>   std. dev.       0.284  0.2029
#>   weight sum         75      64
#>   precision      0.0074  0.0074
#> 
#> V28
#>   mean           0.7065  0.6809
#>   std. dev.      0.2817  0.1819
#>   weight sum         75      64
#>   precision      0.0075  0.0075
#> 
#> V29
#>   mean           0.6563  0.6484
#>   std. dev.      0.2529  0.2219
#>   weight sum         75      64
#>   precision      0.0074  0.0074
#> 
#> V3
#>   mean           0.0522  0.0354
#>   std. dev.      0.0468  0.0301
#>   weight sum         75      64
#>   precision      0.0023  0.0023
#> 
#> V30
#>   mean           0.5822   0.595
#>   std. dev.      0.2135  0.2216
#>   weight sum         75      64
#>   precision      0.0066  0.0066
#> 
#> V31
#>   mean            0.477   0.542
#>   std. dev.      0.2311  0.1937
#>   weight sum         75      64
#>   precision      0.0067  0.0067
#> 
#> V32
#>   mean           0.4291  0.4501
#>   std. dev.      0.2219  0.2194
#>   weight sum         75      64
#>   precision      0.0064  0.0064
#> 
#> V33
#>   mean           0.3981  0.4484
#>   std. dev.      0.1824  0.2184
#>   weight sum         75      64
#>   precision      0.0067  0.0067
#> 
#> V34
#>   mean           0.3628  0.4686
#>   std. dev.      0.1914  0.2577
#>   weight sum         75      64
#>   precision      0.0068  0.0068
#> 
#> V35
#>   mean           0.3426  0.4845
#>   std. dev.       0.249  0.2594
#>   weight sum         75      64
#>   precision      0.0072  0.0072
#> 
#> V36
#>   mean           0.3333  0.4668
#>   std. dev.      0.2556   0.276
#>   weight sum         75      64
#>   precision      0.0072  0.0072
#> 
#> V37
#>   mean           0.3311  0.3992
#>   std. dev.      0.2342  0.2488
#>   weight sum         75      64
#>   precision      0.0066  0.0066
#> 
#> V38
#>   mean           0.3466  0.3299
#>   std. dev.      0.2044  0.2096
#>   weight sum         75      64
#>   precision      0.0066  0.0066
#> 
#> V39
#>   mean           0.3434  0.3052
#>   std. dev.      0.1851   0.212
#>   weight sum         75      64
#>   precision       0.007   0.007
#> 
#> V4
#>   mean           0.0689  0.0406
#>   std. dev.      0.0557  0.0306
#>   weight sum         75      64
#>   precision      0.0034  0.0034
#> 
#> V40
#>   mean            0.289  0.3272
#>   std. dev.      0.1557  0.1941
#>   weight sum         75      64
#>   precision      0.0065  0.0065
#> 
#> V41
#>   mean           0.2764  0.2872
#>   std. dev.      0.1593  0.1609
#>   weight sum         75      64
#>   precision      0.0054  0.0054
#> 
#> V42
#>   mean           0.3018  0.2619
#>   std. dev.      0.1755  0.1476
#>   weight sum         75      64
#>   precision      0.0059  0.0059
#> 
#> V43
#>   mean           0.2804  0.2151
#>   std. dev.      0.1398  0.1239
#>   weight sum         75      64
#>   precision      0.0056  0.0056
#> 
#> V44
#>   mean            0.259  0.1765
#>   std. dev.      0.1512  0.1116
#>   weight sum         75      64
#>   precision      0.0057  0.0057
#> 
#> V45
#>   mean           0.2567  0.1475
#>   std. dev.      0.1812  0.0984
#>   weight sum         75      64
#>   precision      0.0046  0.0046
#> 
#> V46
#>   mean           0.1992   0.125
#>   std. dev.      0.1574  0.0874
#>   weight sum         75      64
#>   precision      0.0053  0.0053
#> 
#> V47
#>   mean           0.1482  0.0978
#>   std. dev.      0.0969  0.0631
#>   weight sum         75      64
#>   precision       0.004   0.004
#> 
#> V48
#>   mean           0.1116  0.0717
#>   std. dev.      0.0721  0.0449
#>   weight sum         75      64
#>   precision      0.0024  0.0024
#> 
#> V49
#>   mean            0.063  0.0397
#>   std. dev.      0.0371  0.0282
#>   weight sum         75      64
#>   precision      0.0012  0.0012
#> 
#> V5
#>   mean           0.0884   0.059
#>   std. dev.      0.0607  0.0451
#>   weight sum         75      64
#>   precision       0.003   0.003
#> 
#> V50
#>   mean           0.0225  0.0178
#>   std. dev.       0.013  0.0117
#>   weight sum         75      64
#>   precision      0.0007  0.0007
#> 
#> V51
#>   mean           0.0197  0.0131
#>   std. dev.      0.0141  0.0083
#>   weight sum         75      64
#>   precision      0.0008  0.0008
#> 
#> V52
#>   mean           0.0166  0.0103
#>   std. dev.      0.0119  0.0071
#>   weight sum         75      64
#>   precision      0.0006  0.0006
#> 
#> V53
#>   mean           0.0114  0.0096
#>   std. dev.      0.0079  0.0061
#>   weight sum         75      64
#>   precision      0.0003  0.0003
#> 
#> V54
#>   mean           0.0117  0.0097
#>   std. dev.      0.0082  0.0055
#>   weight sum         75      64
#>   precision      0.0003  0.0003
#> 
#> V55
#>   mean           0.0099  0.0087
#>   std. dev.      0.0088  0.0048
#>   weight sum         75      64
#>   precision      0.0004  0.0004
#> 
#> V56
#>   mean           0.0091  0.0075
#>   std. dev.      0.0069  0.0041
#>   weight sum         75      64
#>   precision      0.0004  0.0004
#> 
#> V57
#>   mean           0.0077  0.0076
#>   std. dev.      0.0063   0.005
#>   weight sum         75      64
#>   precision      0.0004  0.0004
#> 
#> V58
#>   mean           0.0095  0.0065
#>   std. dev.      0.0082  0.0048
#>   weight sum         75      64
#>   precision      0.0004  0.0004
#> 
#> V59
#>   mean           0.0091  0.0067
#>   std. dev.      0.0072  0.0055
#>   weight sum         75      64
#>   precision      0.0004  0.0004
#> 
#> V6
#>   mean           0.1079  0.0907
#>   std. dev.      0.0535  0.0543
#>   weight sum         75      64
#>   precision      0.0022  0.0022
#> 
#> V60
#>   mean            0.007  0.0058
#>   std. dev.      0.0052  0.0037
#>   weight sum         75      64
#>   precision      0.0002  0.0002
#> 
#> V7
#>   mean           0.1286  0.1082
#>   std. dev.      0.0592  0.0559
#>   weight sum         75      64
#>   precision      0.0022  0.0022
#> 
#> V8
#>   mean           0.1477  0.1063
#>   std. dev.      0.0898  0.0622
#>   weight sum         75      64
#>   precision      0.0033  0.0033
#> 
#> V9
#>   mean           0.2189  0.1261
#>   std. dev.      0.1272  0.0772
#>   weight sum         75      64
#>   precision      0.0049  0.0049
#> 
#> 


# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> classif.ce 
#>  0.4202899 
```
