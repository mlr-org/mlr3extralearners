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
#>                  (0.5)   (0.5)
#> ===============================
#> V1
#>   mean           0.0302  0.0212
#>   std. dev.      0.0221  0.0125
#>   weight sum         69      70
#>   precision      0.0009  0.0009
#> 
#> V10
#>   mean           0.2443  0.1545
#>   std. dev.      0.1244  0.0935
#>   weight sum         69      70
#>   precision      0.0043  0.0043
#> 
#> V11
#>   mean           0.2793  0.1641
#>   std. dev.      0.1137  0.0886
#>   weight sum         69      70
#>   precision      0.0044  0.0044
#> 
#> V12
#>   mean            0.289  0.1682
#>   std. dev.      0.1199  0.1067
#>   weight sum         69      70
#>   precision      0.0039  0.0039
#> 
#> V13
#>   mean           0.3036  0.2144
#>   std. dev.      0.1193  0.1179
#>   weight sum         69      70
#>   precision      0.0045  0.0045
#> 
#> V14
#>   mean           0.3082  0.2563
#>   std. dev.      0.1613  0.1477
#>   weight sum         69      70
#>   precision      0.0071  0.0071
#> 
#> V15
#>   mean           0.3136  0.3026
#>   std. dev.      0.1895  0.2046
#>   weight sum         69      70
#>   precision      0.0067  0.0067
#> 
#> V16
#>   mean           0.3648  0.3772
#>   std. dev.      0.2042  0.2488
#>   weight sum         69      70
#>   precision      0.0069  0.0069
#> 
#> V17
#>   mean           0.4023  0.4264
#>   std. dev.       0.219  0.2896
#>   weight sum         69      70
#>   precision      0.0071  0.0071
#> 
#> V18
#>   mean           0.4428  0.4569
#>   std. dev.      0.2378   0.274
#>   weight sum         69      70
#>   precision       0.007   0.007
#> 
#> V19
#>   mean           0.5336  0.4667
#>   std. dev.      0.2455  0.2659
#>   weight sum         69      70
#>   precision      0.0069  0.0069
#> 
#> V2
#>   mean           0.0392  0.0304
#>   std. dev.      0.0292  0.0258
#>   weight sum         69      70
#>   precision      0.0013  0.0013
#> 
#> V20
#>   mean           0.6196  0.4934
#>   std. dev.      0.2415  0.2569
#>   weight sum         69      70
#>   precision      0.0069  0.0069
#> 
#> V21
#>   mean           0.6664   0.544
#>   std. dev.      0.2384  0.2484
#>   weight sum         69      70
#>   precision       0.007   0.007
#> 
#> V22
#>   mean           0.6911   0.579
#>   std. dev.      0.2266  0.2611
#>   weight sum         69      70
#>   precision      0.0067  0.0067
#> 
#> V23
#>   mean           0.7025   0.616
#>   std. dev.      0.2247  0.2547
#>   weight sum         69      70
#>   precision      0.0071  0.0071
#> 
#> V24
#>   mean           0.7079  0.6643
#>   std. dev.      0.2149  0.2274
#>   weight sum         69      70
#>   precision      0.0066  0.0066
#> 
#> V25
#>   mean           0.7047  0.6753
#>   std. dev.      0.2304  0.2339
#>   weight sum         69      70
#>   precision      0.0073  0.0073
#> 
#> V26
#>   mean           0.7408  0.6926
#>   std. dev.      0.2237  0.2329
#>   weight sum         69      70
#>   precision      0.0066  0.0066
#> 
#> V27
#>   mean           0.7601  0.6791
#>   std. dev.       0.244  0.2275
#>   weight sum         69      70
#>   precision      0.0072  0.0072
#> 
#> V28
#>   mean           0.7448   0.668
#>   std. dev.      0.2349  0.2034
#>   weight sum         69      70
#>   precision      0.0074  0.0074
#> 
#> V29
#>   mean           0.6746  0.6303
#>   std. dev.      0.2302  0.2201
#>   weight sum         69      70
#>   precision      0.0075  0.0075
#> 
#> V3
#>   mean           0.0413  0.0351
#>   std. dev.      0.0255  0.0289
#>   weight sum         69      70
#>   precision      0.0012  0.0012
#> 
#> V30
#>   mean           0.6061  0.5694
#>   std. dev.      0.2005  0.2152
#>   weight sum         69      70
#>   precision       0.007   0.007
#> 
#> V31
#>   mean           0.4955  0.5119
#>   std. dev.      0.2281  0.1852
#>   weight sum         69      70
#>   precision      0.0066  0.0066
#> 
#> V32
#>   mean           0.4483  0.4394
#>   std. dev.      0.2177   0.202
#>   weight sum         69      70
#>   precision      0.0065  0.0065
#> 
#> V33
#>   mean           0.4174  0.4242
#>   std. dev.      0.1984  0.2075
#>   weight sum         69      70
#>   precision       0.007   0.007
#> 
#> V34
#>   mean           0.3718  0.4328
#>   std. dev.      0.2001  0.2467
#>   weight sum         69      70
#>   precision      0.0068  0.0068
#> 
#> V35
#>   mean           0.3372  0.4422
#>   std. dev.      0.2492   0.254
#>   weight sum         69      70
#>   precision      0.0072  0.0072
#> 
#> V36
#>   mean           0.3275  0.4487
#>   std. dev.      0.2521  0.2576
#>   weight sum         69      70
#>   precision      0.0072  0.0072
#> 
#> V37
#>   mean           0.3247  0.3998
#>   std. dev.      0.2347  0.2434
#>   weight sum         69      70
#>   precision      0.0066  0.0066
#> 
#> V38
#>   mean           0.3385  0.3323
#>   std. dev.      0.2039  0.2144
#>   weight sum         69      70
#>   precision      0.0065  0.0065
#> 
#> V39
#>   mean           0.3428  0.2978
#>   std. dev.      0.1904  0.2053
#>   weight sum         69      70
#>   precision      0.0068  0.0068
#> 
#> V4
#>   mean           0.0508  0.0417
#>   std. dev.      0.0293  0.0291
#>   weight sum         69      70
#>   precision      0.0011  0.0011
#> 
#> V40
#>   mean           0.3228   0.309
#>   std. dev.      0.1587  0.1876
#>   weight sum         69      70
#>   precision      0.0067  0.0067
#> 
#> V41
#>   mean           0.3054  0.2755
#>   std. dev.      0.1656  0.1782
#>   weight sum         69      70
#>   precision      0.0063  0.0063
#> 
#> V42
#>   mean            0.301   0.241
#>   std. dev.      0.1638  0.1628
#>   weight sum         69      70
#>   precision      0.0059  0.0059
#> 
#> V43
#>   mean           0.2826   0.203
#>   std. dev.      0.1285  0.1328
#>   weight sum         69      70
#>   precision      0.0056  0.0056
#> 
#> V44
#>   mean            0.271  0.1713
#>   std. dev.      0.1412  0.1149
#>   weight sum         69      70
#>   precision      0.0058  0.0058
#> 
#> V45
#>   mean           0.2687  0.1418
#>   std. dev.      0.1748  0.0966
#>   weight sum         69      70
#>   precision      0.0051  0.0051
#> 
#> V46
#>   mean           0.2067  0.1192
#>   std. dev.      0.1447  0.0964
#>   weight sum         69      70
#>   precision      0.0046  0.0046
#> 
#> V47
#>   mean           0.1429  0.0983
#>   std. dev.      0.0846  0.0705
#>   weight sum         69      70
#>   precision      0.0032  0.0032
#> 
#> V48
#>   mean           0.1021  0.0713
#>   std. dev.      0.0612  0.0498
#>   weight sum         69      70
#>   precision      0.0021  0.0021
#> 
#> V49
#>   mean           0.0599  0.0398
#>   std. dev.      0.0339  0.0317
#>   weight sum         69      70
#>   precision      0.0015  0.0015
#> 
#> V5
#>   mean           0.0757  0.0619
#>   std. dev.      0.0456  0.0438
#>   weight sum         69      70
#>   precision      0.0019  0.0019
#> 
#> V50
#>   mean           0.0223  0.0185
#>   std. dev.      0.0139  0.0135
#>   weight sum         69      70
#>   precision      0.0007  0.0007
#> 
#> V51
#>   mean           0.0169  0.0135
#>   std. dev.      0.0097  0.0092
#>   weight sum         69      70
#>   precision      0.0004  0.0004
#> 
#> V52
#>   mean           0.0152  0.0107
#>   std. dev.      0.0093  0.0078
#>   weight sum         69      70
#>   precision      0.0004  0.0004
#> 
#> V53
#>   mean           0.0109  0.0095
#>   std. dev.      0.0069  0.0061
#>   weight sum         69      70
#>   precision      0.0004  0.0004
#> 
#> V54
#>   mean           0.0105  0.0096
#>   std. dev.       0.007  0.0056
#>   weight sum         69      70
#>   precision      0.0003  0.0003
#> 
#> V55
#>   mean           0.0095  0.0085
#>   std. dev.      0.0093  0.0054
#>   weight sum         69      70
#>   precision      0.0004  0.0004
#> 
#> V56
#>   mean           0.0081  0.0073
#>   std. dev.      0.0058  0.0044
#>   weight sum         69      70
#>   precision      0.0004  0.0004
#> 
#> V57
#>   mean           0.0072  0.0078
#>   std. dev.      0.0057   0.005
#>   weight sum         69      70
#>   precision      0.0004  0.0004
#> 
#> V58
#>   mean           0.0079  0.0069
#>   std. dev.      0.0069  0.0051
#>   weight sum         69      70
#>   precision      0.0005  0.0005
#> 
#> V59
#>   mean           0.0079  0.0073
#>   std. dev.      0.0063  0.0055
#>   weight sum         69      70
#>   precision      0.0004  0.0004
#> 
#> V6
#>   mean           0.1092  0.0958
#>   std. dev.      0.0508  0.0638
#>   weight sum         69      70
#>   precision      0.0028  0.0028
#> 
#> V60
#>   mean           0.0063  0.0061
#>   std. dev.      0.0044  0.0038
#>   weight sum         69      70
#>   precision      0.0002  0.0002
#> 
#> V7
#>   mean           0.1259  0.1137
#>   std. dev.      0.0604  0.0642
#>   weight sum         69      70
#>   precision      0.0028  0.0028
#> 
#> V8
#>   mean           0.1453  0.1107
#>   std. dev.      0.0876  0.0661
#>   weight sum         69      70
#>   precision      0.0033  0.0033
#> 
#> V9
#>   mean           0.2129  0.1311
#>   std. dev.      0.1135  0.0839
#>   weight sum         69      70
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
