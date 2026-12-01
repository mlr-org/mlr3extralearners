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
#>                 (0.56)  (0.44)
#> ===============================
#> V1
#>   mean           0.0342  0.0233
#>   std. dev.       0.026  0.0147
#>   weight sum         78      61
#>   precision      0.0011  0.0011
#> 
#> V10
#>   mean           0.2549  0.1662
#>   std. dev.      0.1377  0.1233
#>   weight sum         78      61
#>   precision      0.0051  0.0051
#> 
#> V11
#>   mean           0.2907  0.1852
#>   std. dev.      0.1357  0.1266
#>   weight sum         78      61
#>   precision      0.0051  0.0051
#> 
#> V12
#>   mean           0.3044  0.1894
#>   std. dev.       0.133  0.1435
#>   weight sum         78      61
#>   precision       0.005   0.005
#> 
#> V13
#>   mean           0.3195  0.2288
#>   std. dev.      0.1355  0.1407
#>   weight sum         78      61
#>   precision      0.0052  0.0052
#> 
#> V14
#>   mean           0.3229   0.279
#>   std. dev.      0.1502  0.1704
#>   weight sum         78      61
#>   precision      0.0056  0.0056
#> 
#> V15
#>   mean           0.3317  0.3226
#>   std. dev.      0.1822  0.2132
#>   weight sum         78      61
#>   precision      0.0062  0.0062
#> 
#> V16
#>   mean           0.3846  0.3949
#>   std. dev.      0.2063  0.2496
#>   weight sum         78      61
#>   precision      0.0069  0.0069
#> 
#> V17
#>   mean           0.4312  0.4421
#>   std. dev.      0.2422   0.292
#>   weight sum         78      61
#>   precision      0.0072  0.0072
#> 
#> V18
#>   mean           0.4739  0.4715
#>   std. dev.      0.2509  0.2737
#>   weight sum         78      61
#>   precision       0.007   0.007
#> 
#> V19
#>   mean           0.5578  0.4995
#>   std. dev.      0.2474  0.2472
#>   weight sum         78      61
#>   precision      0.0065  0.0065
#> 
#> V2
#>   mean           0.0452  0.0316
#>   std. dev.      0.0382  0.0246
#>   weight sum         78      61
#>   precision      0.0019  0.0019
#> 
#> V20
#>   mean           0.6317  0.5151
#>   std. dev.      0.2509  0.2609
#>   weight sum         78      61
#>   precision      0.0069  0.0069
#> 
#> V21
#>   mean           0.6835  0.5572
#>   std. dev.      0.2407  0.2393
#>   weight sum         78      61
#>   precision      0.0071  0.0071
#> 
#> V22
#>   mean           0.6983  0.5634
#>   std. dev.      0.2264  0.2561
#>   weight sum         78      61
#>   precision      0.0073  0.0073
#> 
#> V23
#>   mean           0.6991  0.5871
#>   std. dev.      0.2426  0.2423
#>   weight sum         78      61
#>   precision       0.007   0.007
#> 
#> V24
#>   mean           0.7125  0.6399
#>   std. dev.      0.2447  0.2405
#>   weight sum         78      61
#>   precision      0.0073  0.0073
#> 
#> V25
#>   mean           0.7043  0.6484
#>   std. dev.      0.2371  0.2555
#>   weight sum         78      61
#>   precision      0.0073  0.0073
#> 
#> V26
#>   mean           0.7233  0.6744
#>   std. dev.      0.2315  0.2443
#>   weight sum         78      61
#>   precision      0.0064  0.0064
#> 
#> V27
#>   mean           0.7253  0.6806
#>   std. dev.      0.2594   0.222
#>   weight sum         78      61
#>   precision      0.0074  0.0074
#> 
#> V28
#>   mean           0.7059  0.6677
#>   std. dev.       0.251  0.2084
#>   weight sum         78      61
#>   precision      0.0071  0.0071
#> 
#> V29
#>   mean            0.639  0.6224
#>   std. dev.      0.2439  0.2348
#>   weight sum         78      61
#>   precision      0.0074  0.0074
#> 
#> V3
#>   mean           0.0555  0.0386
#>   std. dev.      0.0481  0.0311
#>   weight sum         78      61
#>   precision      0.0023  0.0023
#> 
#> V30
#>   mean           0.5687  0.5886
#>   std. dev.      0.2081  0.2361
#>   weight sum         78      61
#>   precision       0.007   0.007
#> 
#> V31
#>   mean            0.474  0.5354
#>   std. dev.      0.2175  0.2104
#>   weight sum         78      61
#>   precision      0.0067  0.0067
#> 
#> V32
#>   mean           0.4323  0.4288
#>   std. dev.      0.2111  0.2128
#>   weight sum         78      61
#>   precision      0.0065  0.0065
#> 
#> V33
#>   mean           0.4034  0.4245
#>   std. dev.      0.1836  0.2123
#>   weight sum         78      61
#>   precision      0.0066  0.0066
#> 
#> V34
#>   mean           0.3519   0.443
#>   std. dev.      0.1986  0.2547
#>   weight sum         78      61
#>   precision      0.0067  0.0067
#> 
#> V35
#>   mean           0.3113  0.4616
#>   std. dev.      0.2291  0.2666
#>   weight sum         78      61
#>   precision      0.0072  0.0072
#> 
#> V36
#>   mean           0.2994   0.473
#>   std. dev.      0.2217   0.261
#>   weight sum         78      61
#>   precision      0.0071  0.0071
#> 
#> V37
#>   mean           0.3022   0.438
#>   std. dev.      0.2002  0.2378
#>   weight sum         78      61
#>   precision      0.0066  0.0066
#> 
#> V38
#>   mean           0.3186   0.368
#>   std. dev.      0.1828  0.2177
#>   weight sum         78      61
#>   precision      0.0071  0.0071
#> 
#> V39
#>   mean           0.3267  0.3232
#>   std. dev.      0.1771  0.2075
#>   weight sum         78      61
#>   precision      0.0062  0.0062
#> 
#> V4
#>   mean           0.0681  0.0444
#>   std. dev.      0.0608  0.0335
#>   weight sum         78      61
#>   precision      0.0032  0.0032
#> 
#> V40
#>   mean           0.2986  0.3154
#>   std. dev.      0.1528  0.1846
#>   weight sum         78      61
#>   precision      0.0064  0.0064
#> 
#> V41
#>   mean           0.2889  0.2867
#>   std. dev.      0.1582  0.1592
#>   weight sum         78      61
#>   precision      0.0054  0.0054
#> 
#> V42
#>   mean           0.2965  0.2479
#>   std. dev.      0.1671    0.15
#>   weight sum         78      61
#>   precision      0.0057  0.0057
#> 
#> V43
#>   mean           0.2642  0.2049
#>   std. dev.      0.1343  0.1214
#>   weight sum         78      61
#>   precision      0.0057  0.0057
#> 
#> V44
#>   mean           0.2452  0.1669
#>   std. dev.      0.1383  0.1092
#>   weight sum         78      61
#>   precision       0.006   0.006
#> 
#> V45
#>   mean           0.2399  0.1351
#>   std. dev.      0.1732  0.0913
#>   weight sum         78      61
#>   precision      0.0051  0.0051
#> 
#> V46
#>   mean           0.1882  0.1083
#>   std. dev.      0.1444  0.0818
#>   weight sum         78      61
#>   precision      0.0047  0.0047
#> 
#> V47
#>   mean           0.1417  0.0902
#>   std. dev.       0.084  0.0598
#>   weight sum         78      61
#>   precision       0.003   0.003
#> 
#> V48
#>   mean           0.1119  0.0704
#>   std. dev.      0.0626   0.046
#>   weight sum         78      61
#>   precision      0.0021  0.0021
#> 
#> V49
#>   mean           0.0618  0.0396
#>   std. dev.      0.0333  0.0291
#>   weight sum         78      61
#>   precision      0.0012  0.0012
#> 
#> V5
#>   mean           0.0913  0.0658
#>   std. dev.       0.066  0.0508
#>   weight sum         78      61
#>   precision       0.003   0.003
#> 
#> V50
#>   mean           0.0217  0.0171
#>   std. dev.      0.0125  0.0091
#>   weight sum         78      61
#>   precision      0.0008  0.0008
#> 
#> V51
#>   mean           0.0186  0.0116
#>   std. dev.        0.01  0.0079
#>   weight sum         78      61
#>   precision      0.0004  0.0004
#> 
#> V52
#>   mean           0.0156  0.0103
#>   std. dev.      0.0094  0.0064
#>   weight sum         78      61
#>   precision      0.0004  0.0004
#> 
#> V53
#>   mean           0.0119  0.0096
#>   std. dev.      0.0081   0.006
#>   weight sum         78      61
#>   precision      0.0004  0.0004
#> 
#> V54
#>   mean           0.0123  0.0101
#>   std. dev.      0.0084  0.0054
#>   weight sum         78      61
#>   precision      0.0004  0.0004
#> 
#> V55
#>   mean           0.0093  0.0089
#>   std. dev.      0.0077  0.0052
#>   weight sum         78      61
#>   precision      0.0005  0.0005
#> 
#> V56
#>   mean           0.0093  0.0074
#>   std. dev.      0.0069  0.0048
#>   weight sum         78      61
#>   precision      0.0004  0.0004
#> 
#> V57
#>   mean           0.0078  0.0081
#>   std. dev.      0.0061  0.0062
#>   weight sum         78      61
#>   precision      0.0004  0.0004
#> 
#> V58
#>   mean           0.0084  0.0073
#>   std. dev.       0.007   0.005
#>   weight sum         78      61
#>   precision      0.0005  0.0005
#> 
#> V59
#>   mean           0.0087  0.0074
#>   std. dev.      0.0071  0.0056
#>   weight sum         78      61
#>   precision      0.0004  0.0004
#> 
#> V6
#>   mean           0.1136  0.0974
#>   std. dev.      0.0542   0.072
#>   weight sum         78      61
#>   precision      0.0029  0.0029
#> 
#> V60
#>   mean           0.0071  0.0058
#>   std. dev.      0.0063  0.0035
#>   weight sum         78      61
#>   precision      0.0005  0.0005
#> 
#> V7
#>   mean           0.1271  0.1117
#>   std. dev.      0.0558  0.0723
#>   weight sum         78      61
#>   precision      0.0028  0.0028
#> 
#> V8
#>   mean           0.1386  0.1156
#>   std. dev.      0.0736  0.0907
#>   weight sum         78      61
#>   precision      0.0033  0.0033
#> 
#> V9
#>   mean           0.2114  0.1489
#>   std. dev.      0.1123  0.1098
#>   weight sum         78      61
#>   precision      0.0047  0.0047
#> 
#> 


# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> classif.ce 
#>  0.2608696 
```
