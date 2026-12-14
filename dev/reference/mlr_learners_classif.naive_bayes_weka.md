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
#>   mean           0.0348  0.0214
#>   std. dev.      0.0268  0.0134
#>   weight sum         73      66
#>   precision      0.0011  0.0011
#> 
#> V10
#>   mean           0.2385  0.1593
#>   std. dev.      0.1212  0.1176
#>   weight sum         73      66
#>   precision      0.0044  0.0044
#> 
#> V11
#>   mean           0.2803  0.1768
#>   std. dev.       0.112  0.1195
#>   weight sum         73      66
#>   precision      0.0044  0.0044
#> 
#> V12
#>   mean           0.2956  0.1951
#>   std. dev.      0.1217   0.131
#>   weight sum         73      66
#>   precision       0.005   0.005
#> 
#> V13
#>   mean           0.3111  0.2212
#>   std. dev.       0.135  0.1239
#>   weight sum         73      66
#>   precision      0.0052  0.0052
#> 
#> V14
#>   mean           0.3286  0.2664
#>   std. dev.      0.1715  0.1445
#>   weight sum         73      66
#>   precision      0.0072  0.0072
#> 
#> V15
#>   mean           0.3485  0.3025
#>   std. dev.      0.2094  0.1987
#>   weight sum         73      66
#>   precision      0.0067  0.0067
#> 
#> V16
#>   mean           0.4104  0.3753
#>   std. dev.      0.2184  0.2395
#>   weight sum         73      66
#>   precision      0.0067  0.0067
#> 
#> V17
#>   mean           0.4508  0.4257
#>   std. dev.      0.2403   0.294
#>   weight sum         73      66
#>   precision      0.0071  0.0071
#> 
#> V18
#>   mean           0.5036  0.4683
#>   std. dev.      0.2527   0.272
#>   weight sum         73      66
#>   precision      0.0071  0.0071
#> 
#> V19
#>   mean           0.5844  0.4924
#>   std. dev.      0.2564  0.2667
#>   weight sum         73      66
#>   precision      0.0069  0.0069
#> 
#> V2
#>   mean           0.0418  0.0292
#>   std. dev.      0.0333  0.0236
#>   weight sum         73      66
#>   precision      0.0013  0.0013
#> 
#> V20
#>   mean           0.6555  0.5178
#>   std. dev.      0.2481  0.2653
#>   weight sum         73      66
#>   precision      0.0064  0.0064
#> 
#> V21
#>   mean           0.6926  0.5535
#>   std. dev.      0.2427  0.2481
#>   weight sum         73      66
#>   precision      0.0072  0.0072
#> 
#> V22
#>   mean           0.6913  0.5674
#>   std. dev.      0.2405  0.2646
#>   weight sum         73      66
#>   precision      0.0072  0.0072
#> 
#> V23
#>   mean           0.6904  0.6109
#>   std. dev.      0.2615   0.226
#>   weight sum         73      66
#>   precision       0.007   0.007
#> 
#> V24
#>   mean           0.7005  0.6608
#>   std. dev.       0.241  0.2165
#>   weight sum         73      66
#>   precision      0.0072  0.0072
#> 
#> V25
#>   mean           0.6956  0.6677
#>   std. dev.      0.2369  0.2451
#>   weight sum         73      66
#>   precision      0.0073  0.0073
#> 
#> V26
#>   mean            0.722  0.6896
#>   std. dev.       0.234  0.2427
#>   weight sum         73      66
#>   precision      0.0066  0.0066
#> 
#> V27
#>   mean           0.7216  0.6926
#>   std. dev.      0.2693  0.2153
#>   weight sum         73      66
#>   precision      0.0072  0.0072
#> 
#> V28
#>   mean           0.7014  0.6667
#>   std. dev.      0.2675  0.2198
#>   weight sum         73      66
#>   precision      0.0075  0.0075
#> 
#> V29
#>   mean           0.6361  0.6412
#>   std. dev.      0.2424  0.2483
#>   weight sum         73      66
#>   precision      0.0074  0.0074
#> 
#> V3
#>   mean           0.0458  0.0374
#>   std. dev.      0.0353  0.0291
#>   weight sum         73      66
#>   precision      0.0015  0.0015
#> 
#> V30
#>   mean           0.5698  0.5896
#>   std. dev.      0.1992  0.2444
#>   weight sum         73      66
#>   precision       0.007   0.007
#> 
#> V31
#>   mean           0.4615   0.527
#>   std. dev.      0.2102  0.2043
#>   weight sum         73      66
#>   precision      0.0067  0.0067
#> 
#> V32
#>   mean           0.4144    0.44
#>   std. dev.      0.2116   0.212
#>   weight sum         73      66
#>   precision      0.0065  0.0065
#> 
#> V33
#>   mean           0.3874  0.4444
#>   std. dev.      0.1965  0.2114
#>   weight sum         73      66
#>   precision      0.0069  0.0069
#> 
#> V34
#>   mean           0.3479  0.4474
#>   std. dev.       0.201   0.247
#>   weight sum         73      66
#>   precision      0.0067  0.0067
#> 
#> V35
#>   mean           0.3232  0.4475
#>   std. dev.      0.2388  0.2473
#>   weight sum         73      66
#>   precision      0.0071  0.0071
#> 
#> V36
#>   mean           0.3027  0.4475
#>   std. dev.      0.2518   0.255
#>   weight sum         73      66
#>   precision      0.0072  0.0072
#> 
#> V37
#>   mean           0.3123  0.4212
#>   std. dev.      0.2342  0.2363
#>   weight sum         73      66
#>   precision      0.0066  0.0066
#> 
#> V38
#>   mean           0.3305   0.344
#>   std. dev.      0.2101  0.2125
#>   weight sum         73      66
#>   precision      0.0065  0.0065
#> 
#> V39
#>   mean           0.3391  0.3059
#>   std. dev.      0.1873  0.2081
#>   weight sum         73      66
#>   precision       0.007   0.007
#> 
#> V4
#>   mean           0.0612  0.0449
#>   std. dev.      0.0419  0.0322
#>   weight sum         73      66
#>   precision       0.002   0.002
#> 
#> V40
#>   mean             0.31  0.3083
#>   std. dev.      0.1674  0.1889
#>   weight sum         73      66
#>   precision      0.0066  0.0066
#> 
#> V41
#>   mean           0.2827  0.2837
#>   std. dev.       0.163  0.1604
#>   weight sum         73      66
#>   precision      0.0055  0.0055
#> 
#> V42
#>   mean           0.2763  0.2523
#>   std. dev.      0.1564  0.1549
#>   weight sum         73      66
#>   precision      0.0052  0.0052
#> 
#> V43
#>   mean           0.2605  0.2032
#>   std. dev.      0.1244  0.1304
#>   weight sum         73      66
#>   precision      0.0056  0.0056
#> 
#> V44
#>   mean           0.2345  0.1641
#>   std. dev.      0.1295  0.1137
#>   weight sum         73      66
#>   precision      0.0059  0.0059
#> 
#> V45
#>   mean           0.2238  0.1386
#>   std. dev.      0.1575  0.0984
#>   weight sum         73      66
#>   precision      0.0044  0.0044
#> 
#> V46
#>   mean           0.1789  0.1133
#>   std. dev.      0.1239   0.086
#>   weight sum         73      66
#>   precision      0.0043  0.0043
#> 
#> V47
#>   mean           0.1303  0.0936
#>   std. dev.      0.0692  0.0609
#>   weight sum         73      66
#>   precision      0.0029  0.0029
#> 
#> V48
#>   mean           0.0965  0.0679
#>   std. dev.      0.0562  0.0441
#>   weight sum         73      66
#>   precision      0.0021  0.0021
#> 
#> V49
#>   mean           0.0582  0.0375
#>   std. dev.      0.0322  0.0263
#>   weight sum         73      66
#>   precision      0.0011  0.0011
#> 
#> V5
#>   mean           0.0886  0.0629
#>   std. dev.      0.0568  0.0479
#>   weight sum         73      66
#>   precision      0.0024  0.0024
#> 
#> V50
#>   mean           0.0217  0.0169
#>   std. dev.      0.0141  0.0093
#>   weight sum         73      66
#>   precision      0.0008  0.0008
#> 
#> V51
#>   mean           0.0172  0.0115
#>   std. dev.      0.0089  0.0077
#>   weight sum         73      66
#>   precision      0.0003  0.0003
#> 
#> V52
#>   mean           0.0137  0.0098
#>   std. dev.      0.0075   0.006
#>   weight sum         73      66
#>   precision      0.0004  0.0004
#> 
#> V53
#>   mean           0.0109  0.0087
#>   std. dev.      0.0069  0.0058
#>   weight sum         73      66
#>   precision      0.0004  0.0004
#> 
#> V54
#>   mean           0.0112  0.0092
#>   std. dev.      0.0075   0.005
#>   weight sum         73      66
#>   precision      0.0003  0.0003
#> 
#> V55
#>   mean             0.01  0.0088
#>   std. dev.      0.0088  0.0049
#>   weight sum         73      66
#>   precision      0.0004  0.0004
#> 
#> V56
#>   mean           0.0089   0.007
#>   std. dev.      0.0062  0.0047
#>   weight sum         73      66
#>   precision      0.0004  0.0004
#> 
#> V57
#>   mean           0.0079   0.008
#>   std. dev.      0.0062  0.0055
#>   weight sum         73      66
#>   precision      0.0004  0.0004
#> 
#> V58
#>   mean           0.0092  0.0066
#>   std. dev.      0.0083   0.005
#>   weight sum         73      66
#>   precision      0.0005  0.0005
#> 
#> V59
#>   mean           0.0089  0.0075
#>   std. dev.      0.0063  0.0055
#>   weight sum         73      66
#>   precision      0.0003  0.0003
#> 
#> V6
#>   mean           0.1141  0.0913
#>   std. dev.      0.0453  0.0567
#>   weight sum         73      66
#>   precision      0.0023  0.0023
#> 
#> V60
#>   mean           0.0071  0.0058
#>   std. dev.      0.0064  0.0038
#>   weight sum         73      66
#>   precision      0.0005  0.0005
#> 
#> V7
#>   mean           0.1327  0.1074
#>   std. dev.      0.0577  0.0605
#>   weight sum         73      66
#>   precision      0.0024  0.0024
#> 
#> V8
#>   mean           0.1487    0.11
#>   std. dev.      0.0864  0.0756
#>   weight sum         73      66
#>   precision      0.0033  0.0033
#> 
#> V9
#>   mean           0.2051  0.1352
#>   std. dev.      0.1121  0.1012
#>   weight sum         73      66
#>   precision      0.0049  0.0049
#> 
#> 


# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> classif.ce 
#>  0.2608696 
```
