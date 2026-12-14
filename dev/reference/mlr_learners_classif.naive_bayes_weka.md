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
#>   mean           0.0331   0.023
#>   std. dev.      0.0255  0.0135
#>   weight sum         75      64
#>   precision      0.0011  0.0011
#> 
#> V10
#>   mean           0.2442   0.158
#>   std. dev.      0.1325  0.0997
#>   weight sum         75      64
#>   precision      0.0051  0.0051
#> 
#> V11
#>   mean            0.291  0.1685
#>   std. dev.      0.1247  0.0981
#>   weight sum         75      64
#>   precision      0.0051  0.0051
#> 
#> V12
#>   mean           0.3043  0.1768
#>   std. dev.      0.1256  0.1218
#>   weight sum         75      64
#>   precision      0.0046  0.0046
#> 
#> V13
#>   mean           0.3177  0.2077
#>   std. dev.      0.1277  0.1274
#>   weight sum         75      64
#>   precision      0.0053  0.0053
#> 
#> V14
#>   mean           0.3154  0.2588
#>   std. dev.      0.1556  0.1623
#>   weight sum         75      64
#>   precision      0.0071  0.0071
#> 
#> V15
#>   mean           0.3281  0.2916
#>   std. dev.      0.1919  0.2151
#>   weight sum         75      64
#>   precision      0.0067  0.0067
#> 
#> V16
#>   mean           0.3842  0.3634
#>   std. dev.      0.2132  0.2588
#>   weight sum         75      64
#>   precision      0.0068  0.0068
#> 
#> V17
#>   mean           0.4363  0.4263
#>   std. dev.       0.238  0.2932
#>   weight sum         75      64
#>   precision      0.0069  0.0069
#> 
#> V18
#>   mean           0.4832  0.4606
#>   std. dev.      0.2572  0.2681
#>   weight sum         75      64
#>   precision      0.0067  0.0067
#> 
#> V19
#>   mean           0.5657  0.4622
#>   std. dev.       0.255  0.2567
#>   weight sum         75      64
#>   precision      0.0069  0.0069
#> 
#> V2
#>   mean           0.0431   0.031
#>   std. dev.      0.0327  0.0258
#>   weight sum         75      64
#>   precision      0.0012  0.0012
#> 
#> V20
#>   mean           0.6361  0.4872
#>   std. dev.      0.2532  0.2481
#>   weight sum         75      64
#>   precision      0.0069  0.0069
#> 
#> V21
#>   mean           0.6831  0.5396
#>   std. dev.      0.2393  0.2368
#>   weight sum         75      64
#>   precision       0.007   0.007
#> 
#> V22
#>   mean           0.6983  0.5851
#>   std. dev.      0.2252  0.2501
#>   weight sum         75      64
#>   precision      0.0072  0.0072
#> 
#> V23
#>   mean           0.7086  0.6351
#>   std. dev.      0.2379    0.23
#>   weight sum         75      64
#>   precision      0.0071  0.0071
#> 
#> V24
#>   mean           0.7218  0.6724
#>   std. dev.      0.2295  0.2219
#>   weight sum         75      64
#>   precision      0.0072  0.0072
#> 
#> V25
#>   mean           0.7031  0.6749
#>   std. dev.      0.2353   0.241
#>   weight sum         75      64
#>   precision      0.0074  0.0074
#> 
#> V26
#>   mean           0.7146  0.6917
#>   std. dev.      0.2461  0.2356
#>   weight sum         75      64
#>   precision       0.007   0.007
#> 
#> V27
#>   mean           0.7137  0.6945
#>   std. dev.      0.2826  0.2126
#>   weight sum         75      64
#>   precision      0.0075  0.0075
#> 
#> V28
#>   mean           0.7056  0.6714
#>   std. dev.      0.2775  0.2181
#>   weight sum         75      64
#>   precision      0.0076  0.0076
#> 
#> V29
#>   mean           0.6513   0.632
#>   std. dev.       0.245  0.2446
#>   weight sum         75      64
#>   precision      0.0073  0.0073
#> 
#> V3
#>   mean            0.049   0.037
#>   std. dev.      0.0388   0.031
#>   weight sum         75      64
#>   precision      0.0015  0.0015
#> 
#> V30
#>   mean           0.5746  0.5683
#>   std. dev.      0.1993  0.2377
#>   weight sum         75      64
#>   precision      0.0069  0.0069
#> 
#> V31
#>   mean           0.4718  0.5203
#>   std. dev.      0.2186  0.2002
#>   weight sum         75      64
#>   precision      0.0067  0.0067
#> 
#> V32
#>   mean           0.4271  0.4517
#>   std. dev.      0.2161  0.2181
#>   weight sum         75      64
#>   precision      0.0065  0.0065
#> 
#> V33
#>   mean           0.4068  0.4453
#>   std. dev.      0.1983  0.2179
#>   weight sum         75      64
#>   precision      0.0069  0.0069
#> 
#> V34
#>   mean           0.3748  0.4394
#>   std. dev.       0.209  0.2504
#>   weight sum         75      64
#>   precision      0.0068  0.0068
#> 
#> V35
#>   mean           0.3479  0.4458
#>   std. dev.      0.2505  0.2528
#>   weight sum         75      64
#>   precision      0.0072  0.0072
#> 
#> V36
#>   mean           0.3353  0.4527
#>   std. dev.      0.2431  0.2506
#>   weight sum         75      64
#>   precision      0.0072  0.0072
#> 
#> V37
#>   mean            0.328  0.4142
#>   std. dev.      0.2274  0.2252
#>   weight sum         75      64
#>   precision      0.0067  0.0067
#> 
#> V38
#>   mean           0.3429  0.3451
#>   std. dev.      0.1949  0.1993
#>   weight sum         75      64
#>   precision      0.0066  0.0066
#> 
#> V39
#>   mean           0.3302  0.2957
#>   std. dev.      0.1759   0.194
#>   weight sum         75      64
#>   precision      0.0069  0.0069
#> 
#> V4
#>   mean           0.0586  0.0414
#>   std. dev.      0.0411  0.0296
#>   weight sum         75      64
#>   precision      0.0021  0.0021
#> 
#> V40
#>   mean           0.2941  0.3003
#>   std. dev.      0.1574   0.173
#>   weight sum         75      64
#>   precision      0.0065  0.0065
#> 
#> V41
#>   mean           0.2902  0.2669
#>   std. dev.       0.163  0.1647
#>   weight sum         75      64
#>   precision      0.0053  0.0053
#> 
#> V42
#>   mean           0.2959  0.2411
#>   std. dev.      0.1761  0.1513
#>   weight sum         75      64
#>   precision      0.0059  0.0059
#> 
#> V43
#>   mean            0.268  0.2057
#>   std. dev.      0.1407  0.1133
#>   weight sum         75      64
#>   precision      0.0054  0.0054
#> 
#> V44
#>   mean           0.2486  0.1724
#>   std. dev.      0.1443  0.0915
#>   weight sum         75      64
#>   precision      0.0043  0.0043
#> 
#> V45
#>   mean            0.231  0.1393
#>   std. dev.      0.1701  0.0852
#>   weight sum         75      64
#>   precision      0.0047  0.0047
#> 
#> V46
#>   mean           0.1816  0.1123
#>   std. dev.      0.1461   0.079
#>   weight sum         75      64
#>   precision      0.0055  0.0055
#> 
#> V47
#>   mean            0.141  0.0909
#>   std. dev.      0.0953  0.0547
#>   weight sum         75      64
#>   precision      0.0042  0.0042
#> 
#> V48
#>   mean           0.1046  0.0674
#>   std. dev.      0.0693  0.0424
#>   weight sum         75      64
#>   precision      0.0024  0.0024
#> 
#> V49
#>   mean            0.059  0.0376
#>   std. dev.      0.0367  0.0254
#>   weight sum         75      64
#>   precision      0.0014  0.0014
#> 
#> V5
#>   mean           0.0804  0.0556
#>   std. dev.      0.0495  0.0387
#>   weight sum         75      64
#>   precision      0.0024  0.0024
#> 
#> V50
#>   mean           0.0208  0.0179
#>   std. dev.      0.0119  0.0117
#>   weight sum         75      64
#>   precision      0.0007  0.0007
#> 
#> V51
#>   mean           0.0198  0.0122
#>   std. dev.      0.0154  0.0082
#>   weight sum         75      64
#>   precision      0.0009  0.0009
#> 
#> V52
#>   mean           0.0159  0.0099
#>   std. dev.      0.0113  0.0067
#>   weight sum         75      64
#>   precision      0.0007  0.0007
#> 
#> V53
#>   mean           0.0113  0.0097
#>   std. dev.      0.0071  0.0067
#>   weight sum         75      64
#>   precision      0.0003  0.0003
#> 
#> V54
#>   mean           0.0122  0.0097
#>   std. dev.      0.0087  0.0055
#>   weight sum         75      64
#>   precision      0.0003  0.0003
#> 
#> V55
#>   mean           0.0098  0.0081
#>   std. dev.       0.008  0.0051
#>   weight sum         75      64
#>   precision      0.0004  0.0004
#> 
#> V56
#>   mean           0.0087   0.007
#>   std. dev.      0.0058  0.0044
#>   weight sum         75      64
#>   precision      0.0004  0.0004
#> 
#> V57
#>   mean           0.0077  0.0078
#>   std. dev.      0.0054   0.005
#>   weight sum         75      64
#>   precision      0.0002  0.0002
#> 
#> V58
#>   mean           0.0084  0.0062
#>   std. dev.      0.0063  0.0044
#>   weight sum         75      64
#>   precision      0.0003  0.0003
#> 
#> V59
#>   mean           0.0081  0.0065
#>   std. dev.      0.0065  0.0037
#>   weight sum         75      64
#>   precision      0.0004  0.0004
#> 
#> V6
#>   mean           0.1092  0.0878
#>   std. dev.      0.0489  0.0563
#>   weight sum         75      64
#>   precision      0.0022  0.0022
#> 
#> V60
#>   mean           0.0059   0.006
#>   std. dev.      0.0042  0.0035
#>   weight sum         75      64
#>   precision      0.0003  0.0003
#> 
#> V7
#>   mean           0.1276  0.1066
#>   std. dev.      0.0609  0.0571
#>   weight sum         75      64
#>   precision      0.0025  0.0025
#> 
#> V8
#>   mean           0.1469  0.1085
#>   std. dev.       0.084   0.062
#>   weight sum         75      64
#>   precision      0.0033  0.0033
#> 
#> V9
#>   mean           0.2061  0.1353
#>   std. dev.      0.1153  0.0839
#>   weight sum         75      64
#>   precision      0.0047  0.0047
#> 
#> 


# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> classif.ce 
#>  0.2898551 
```
