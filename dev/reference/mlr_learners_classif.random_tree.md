# Classification Random Tree Learner

Tree that considers K randomly chosen attributes at each node. Calls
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

    lrn("classif.random_tree")

## Meta Information

- Task type: “classif”

- Predict Types: “response”, “prob”

- Feature Types: “logical”, “integer”, “numeric”, “factor”, “ordered”

- Required Packages: [mlr3](https://CRAN.R-project.org/package=mlr3),
  [mlr3extralearners](https://CRAN.R-project.org/package=mlr3extralearners),
  [RWeka](https://CRAN.R-project.org/package=RWeka)

## Parameters

|                           |         |         |             |                       |
|---------------------------|---------|---------|-------------|-----------------------|
| Id                        | Type    | Default | Levels      | Range                 |
| subset                    | untyped | \-      |             | \-                    |
| na.action                 | untyped | \-      |             | \-                    |
| K                         | integer | 0       |             | \\\[0, \infty)\\      |
| M                         | integer | 1       |             | \\\[1, \infty)\\      |
| V                         | numeric | 0.001   |             | \\(-\infty, \infty)\\ |
| S                         | integer | 1       |             | \\(-\infty, \infty)\\ |
| depth                     | integer | 0       |             | \\\[0, \infty)\\      |
| N                         | integer | 0       |             | \\\[0, \infty)\\      |
| U                         | logical | FALSE   | TRUE, FALSE | \-                    |
| B                         | logical | FALSE   | TRUE, FALSE | \-                    |
| output_debug_info         | logical | FALSE   | TRUE, FALSE | \-                    |
| do_not_check_capabilities | logical | FALSE   | TRUE, FALSE | \-                    |
| num_decimal_places        | integer | 2       |             | \\\[1, \infty)\\      |
| batch_size                | integer | 100     |             | \\\[1, \infty)\\      |
| options                   | untyped | NULL    |             | \-                    |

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
-\> `LearnerClassifRandomTree`

## Active bindings

- `marshaled`:

  (`logical(1)`)  
  Whether the learner has been marshaled.

## Methods

### Public methods

- [`LearnerClassifRandomTree$new()`](#method-LearnerClassifRandomTree-initialize)

- [`LearnerClassifRandomTree$marshal()`](#method-LearnerClassifRandomTree-marshal)

- [`LearnerClassifRandomTree$unmarshal()`](#method-LearnerClassifRandomTree-unmarshal)

- [`LearnerClassifRandomTree$clone()`](#method-LearnerClassifRandomTree-clone)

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

### `LearnerClassifRandomTree$new()`

Creates a new instance of this
[R6](https://r6.r-lib.org/reference/R6Class.html) class.

#### Usage

    LearnerClassifRandomTree$new()

------------------------------------------------------------------------

### `LearnerClassifRandomTree$marshal()`

Marshal the learner's model.

#### Usage

    LearnerClassifRandomTree$marshal(...)

#### Arguments

- `...`:

  (any)  
  Additional arguments passed to
  [`mlr3::marshal_model()`](https://mlr3.mlr-org.com/reference/marshaling.html).

------------------------------------------------------------------------

### `LearnerClassifRandomTree$unmarshal()`

Unmarshal the learner's model.

#### Usage

    LearnerClassifRandomTree$unmarshal(...)

#### Arguments

- `...`:

  (any)  
  Additional arguments passed to
  [`mlr3::unmarshal_model()`](https://mlr3.mlr-org.com/reference/marshaling.html).

------------------------------------------------------------------------

### `LearnerClassifRandomTree$clone()`

The objects of this class are cloneable with this method.

#### Usage

    LearnerClassifRandomTree$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
# Define the Learner
learner = lrn("classif.random_tree")
print(learner)
#> 
#> ── <LearnerClassifRandomTree> (classif.random_tree): Random Tree ───────────────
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
#> 
#> RandomTree
#> ==========
#> 
#> V43 < 0.08
#> |   V45 < 0.18 : R (12/0)
#> |   V45 >= 0.18 : M (1/0)
#> V43 >= 0.08
#> |   V10 < 0.19
#> |   |   V5 < 0.07
#> |   |   |   V18 < 0.19 : R (11/0)
#> |   |   |   V18 >= 0.19
#> |   |   |   |   V12 < 0.22
#> |   |   |   |   |   V38 < 0.65 : R (16/0)
#> |   |   |   |   |   V38 >= 0.65
#> |   |   |   |   |   |   V21 < 0.36 : R (1/0)
#> |   |   |   |   |   |   V21 >= 0.36 : M (1/0)
#> |   |   |   |   V12 >= 0.22
#> |   |   |   |   |   V16 < 0.52
#> |   |   |   |   |   |   V33 < 0.51
#> |   |   |   |   |   |   |   V60 < 0 : R (1/0)
#> |   |   |   |   |   |   |   V60 >= 0 : M (6/0)
#> |   |   |   |   |   |   V33 >= 0.51
#> |   |   |   |   |   |   |   V24 < 0.92 : R (5/0)
#> |   |   |   |   |   |   |   V24 >= 0.92 : M (1/0)
#> |   |   |   |   |   V16 >= 0.52 : M (4/0)
#> |   |   V5 >= 0.07
#> |   |   |   V19 < 0.34
#> |   |   |   |   V26 < 0.85 : M (3/0)
#> |   |   |   |   V26 >= 0.85 : R (2/0)
#> |   |   |   V19 >= 0.34 : M (9/0)
#> |   V10 >= 0.19
#> |   |   V49 < 0.05
#> |   |   |   V16 < 0.21 : M (5/0)
#> |   |   |   V16 >= 0.21
#> |   |   |   |   V60 < 0.01
#> |   |   |   |   |   V25 < 0.92
#> |   |   |   |   |   |   V44 < 0.15
#> |   |   |   |   |   |   |   V57 < 0.01 : M (2/0)
#> |   |   |   |   |   |   |   V57 >= 0.01
#> |   |   |   |   |   |   |   |   V23 < 0.85 : R (2/0)
#> |   |   |   |   |   |   |   |   V23 >= 0.85 : M (1/0)
#> |   |   |   |   |   |   V44 >= 0.15 : R (10/0)
#> |   |   |   |   |   V25 >= 0.92 : M (2/0)
#> |   |   |   |   V60 >= 0.01 : M (5/0)
#> |   |   V49 >= 0.05
#> |   |   |   V17 < 0.5 : M (29/0)
#> |   |   |   V17 >= 0.5
#> |   |   |   |   V19 < 0.81 : R (4/0)
#> |   |   |   |   V19 >= 0.81
#> |   |   |   |   |   V8 < 0.2 : M (4/0)
#> |   |   |   |   |   V8 >= 0.2
#> |   |   |   |   |   |   V21 < 0.85 : R (1/0)
#> |   |   |   |   |   |   V21 >= 0.85 : M (1/0)
#> 
#> Size of the tree : 51


# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> classif.ce 
#>  0.3623188 
```
