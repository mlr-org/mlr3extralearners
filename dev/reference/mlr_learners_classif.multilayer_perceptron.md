# Classification MultilayerPerceptron Learner

Classifier that uses backpropagation to learn a multi-layer perceptron.
Calls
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

- `G` removed:

  - GUI will be opened

- Reason for change: The parameter is removed because we don't want to
  launch GUI.

## Dictionary

This [Learner](https://mlr3.mlr-org.com/reference/Learner.html) can be
instantiated via
[lrn()](https://mlr3.mlr-org.com/reference/mlr_sugar.html):

    lrn("classif.multilayer_perceptron")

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
| L                         | numeric | 0.3     |             | \\\[0, 1\]\\     |
| M                         | numeric | 0.2     |             | \\\[0, 1\]\\     |
| N                         | integer | 500     |             | \\\[1, \infty)\\ |
| V                         | numeric | 0       |             | \\\[0, 100\]\\   |
| S                         | integer | 0       |             | \\\[0, \infty)\\ |
| E                         | integer | 20      |             | \\\[1, \infty)\\ |
| A                         | logical | FALSE   | TRUE, FALSE | \-               |
| B                         | logical | FALSE   | TRUE, FALSE | \-               |
| H                         | untyped | "a"     |             | \-               |
| C                         | logical | FALSE   | TRUE, FALSE | \-               |
| I                         | logical | FALSE   | TRUE, FALSE | \-               |
| R                         | logical | FALSE   | TRUE, FALSE | \-               |
| D                         | logical | FALSE   | TRUE, FALSE | \-               |
| output_debug_info         | logical | FALSE   | TRUE, FALSE | \-               |
| do_not_check_capabilities | logical | FALSE   | TRUE, FALSE | \-               |
| num_decimal_places        | integer | 2       |             | \\\[1, \infty)\\ |
| batch_size                | integer | 100     |             | \\\[1, \infty)\\ |
| options                   | untyped | NULL    |             | \-               |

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
-\> `LearnerClassifMultilayerPerceptron`

## Active bindings

- `marshaled`:

  (`logical(1)`)  
  Whether the learner has been marshaled.

## Methods

### Public methods

- [`LearnerClassifMultilayerPerceptron$new()`](#method-LearnerClassifMultilayerPerceptron-initialize)

- [`LearnerClassifMultilayerPerceptron$marshal()`](#method-LearnerClassifMultilayerPerceptron-marshal)

- [`LearnerClassifMultilayerPerceptron$unmarshal()`](#method-LearnerClassifMultilayerPerceptron-unmarshal)

- [`LearnerClassifMultilayerPerceptron$clone()`](#method-LearnerClassifMultilayerPerceptron-clone)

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

### `LearnerClassifMultilayerPerceptron$new()`

Creates a new instance of this
[R6](https://r6.r-lib.org/reference/R6Class.html) class.

#### Usage

    LearnerClassifMultilayerPerceptron$new()

------------------------------------------------------------------------

### `LearnerClassifMultilayerPerceptron$marshal()`

Marshal the learner's model.

#### Usage

    LearnerClassifMultilayerPerceptron$marshal(...)

#### Arguments

- `...`:

  (any)  
  Additional arguments passed to
  [`mlr3::marshal_model()`](https://mlr3.mlr-org.com/reference/marshaling.html).

------------------------------------------------------------------------

### `LearnerClassifMultilayerPerceptron$unmarshal()`

Unmarshal the learner's model.

#### Usage

    LearnerClassifMultilayerPerceptron$unmarshal(...)

#### Arguments

- `...`:

  (any)  
  Additional arguments passed to
  [`mlr3::unmarshal_model()`](https://mlr3.mlr-org.com/reference/marshaling.html).

------------------------------------------------------------------------

### `LearnerClassifMultilayerPerceptron$clone()`

The objects of this class are cloneable with this method.

#### Usage

    LearnerClassifMultilayerPerceptron$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
# Define the Learner
learner = lrn("classif.multilayer_perceptron")
print(learner)
#> 
#> ── <LearnerClassifMultilayerPerceptron> (classif.multilayer_perceptron): Multila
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
#> Sigmoid Node 0
#>     Inputs    Weights
#>     Threshold    -0.3942338583703951
#>     Node 2    1.6554788184692886
#>     Node 3    1.298559465040041
#>     Node 4    0.8882527764750915
#>     Node 5    -2.826144728358937
#>     Node 6    1.051946810513082
#>     Node 7    2.883322389466708
#>     Node 8    0.7009425811583684
#>     Node 9    3.6964781553733794
#>     Node 10    -1.97372476568885
#>     Node 11    1.271746306776547
#>     Node 12    1.2657443048148247
#>     Node 13    0.4574224374349468
#>     Node 14    1.1178380044568728
#>     Node 15    -2.7372138752541355
#>     Node 16    -0.1636021766705549
#>     Node 17    0.4463086748829786
#>     Node 18    -0.32336264963747696
#>     Node 19    2.192708168643077
#>     Node 20    1.2435246251548233
#>     Node 21    -1.3046085955044313
#>     Node 22    0.7568965611455303
#>     Node 23    0.828540159438472
#>     Node 24    -0.19481006783875413
#>     Node 25    4.61111846175591
#>     Node 26    -0.8330421299014863
#>     Node 27    2.23787243157287
#>     Node 28    -2.7054430589644896
#>     Node 29    1.0803846139035502
#>     Node 30    -0.14574806252606978
#>     Node 31    0.45904713287608667
#>     Node 32    0.26174202285947534
#> Sigmoid Node 1
#>     Inputs    Weights
#>     Threshold    0.4334919216729738
#>     Node 2    -1.706299319143307
#>     Node 3    -1.2756285938669951
#>     Node 4    -0.8464828602011119
#>     Node 5    2.857624486890266
#>     Node 6    -1.038212056806151
#>     Node 7    -2.8632135299843315
#>     Node 8    -0.7325461748092947
#>     Node 9    -3.69567090198936
#>     Node 10    1.9210332714640552
#>     Node 11    -1.235951524433116
#>     Node 12    -1.3364450198773092
#>     Node 13    -0.4095070703976642
#>     Node 14    -1.0594631953978404
#>     Node 15    2.7474289583538716
#>     Node 16    0.13801896975711142
#>     Node 17    -0.41985195350368404
#>     Node 18    0.3560325309792022
#>     Node 19    -2.177805488683302
#>     Node 20    -1.2346381478019408
#>     Node 21    1.367500985966398
#>     Node 22    -0.8211465841560354
#>     Node 23    -0.8857921129901887
#>     Node 24    0.17130826345601782
#>     Node 25    -4.609304372971545
#>     Node 26    0.7511094016739756
#>     Node 27    -2.273554260097539
#>     Node 28    2.6649988399462785
#>     Node 29    -1.106786507305958
#>     Node 30    0.21521828080610153
#>     Node 31    -0.41418698110020924
#>     Node 32    -0.2879185032671654
#> Sigmoid Node 2
#>     Inputs    Weights
#>     Threshold    -0.07992823022305151
#>     Attrib V1    0.4438929947584899
#>     Attrib V10    0.07695695602937364
#>     Attrib V11    0.5362529606255753
#>     Attrib V12    0.49211364403523894
#>     Attrib V13    -0.47410947580997304
#>     Attrib V14    -0.007659907133088509
#>     Attrib V15    0.3896789532998909
#>     Attrib V16    -0.025461531926636857
#>     Attrib V17    0.07493883101030942
#>     Attrib V18    0.00453372195784122
#>     Attrib V19    0.031236497151947273
#>     Attrib V2    0.003734863390100861
#>     Attrib V20    0.7641662923160135
#>     Attrib V21    0.5877739042497685
#>     Attrib V22    0.48860156620276995
#>     Attrib V23    0.33150036415681217
#>     Attrib V24    0.21567466710598493
#>     Attrib V25    -0.12170784063917703
#>     Attrib V26    -0.5519601210409268
#>     Attrib V27    -0.24298728780553208
#>     Attrib V28    0.046449249442570235
#>     Attrib V29    0.5548281403270746
#>     Attrib V3    -0.1264855191837411
#>     Attrib V30    0.41713571542485384
#>     Attrib V31    -1.3816159478657153
#>     Attrib V32    -0.03266003459380512
#>     Attrib V33    0.35303895762325127
#>     Attrib V34    -0.17016325535133728
#>     Attrib V35    -0.27535631643621117
#>     Attrib V36    -0.3073741576141642
#>     Attrib V37    -0.3584063751554775
#>     Attrib V38    0.23722120502483676
#>     Attrib V39    0.5744955340201067
#>     Attrib V4    0.36297254802858137
#>     Attrib V40    0.04972992376181861
#>     Attrib V41    -0.13849813040578468
#>     Attrib V42    0.5272461013453046
#>     Attrib V43    0.4994031890128305
#>     Attrib V44    0.52395756350332
#>     Attrib V45    0.4388476032533734
#>     Attrib V46    0.03383189778354978
#>     Attrib V47    0.016485934610653483
#>     Attrib V48    0.10720817706745486
#>     Attrib V49    0.03871754369531474
#>     Attrib V5    0.03630599806395243
#>     Attrib V50    -0.9065035255898919
#>     Attrib V51    -0.11504965730084879
#>     Attrib V52    0.10405109578170044
#>     Attrib V53    0.44133983530005166
#>     Attrib V54    0.28707982396212
#>     Attrib V55    -0.1736190756870421
#>     Attrib V56    -0.022152311670652403
#>     Attrib V57    0.26328765966107065
#>     Attrib V58    0.26303519819719123
#>     Attrib V59    0.2719268118465558
#>     Attrib V6    -0.453223718228276
#>     Attrib V60    -0.5465035027920219
#>     Attrib V7    -0.6045043218012648
#>     Attrib V8    -0.0015318417397002834
#>     Attrib V9    0.30014580884417374
#> Sigmoid Node 3
#>     Inputs    Weights
#>     Threshold    0.08572473957658222
#>     Attrib V1    0.24117361623916375
#>     Attrib V10    0.1447682397705446
#>     Attrib V11    0.45404497235843205
#>     Attrib V12    0.5220613392730982
#>     Attrib V13    -0.3231771184546435
#>     Attrib V14    -0.13421634390778062
#>     Attrib V15    0.2080307456723615
#>     Attrib V16    -0.16232524207298887
#>     Attrib V17    -0.10196869588498958
#>     Attrib V18    -0.16119513608599678
#>     Attrib V19    -0.08215802977624474
#>     Attrib V2    0.050430529755580926
#>     Attrib V20    0.4065435004533956
#>     Attrib V21    0.25554122110998245
#>     Attrib V22    0.2970559125470955
#>     Attrib V23    0.19868086591590958
#>     Attrib V24    0.17718584774745513
#>     Attrib V25    0.002688952539384145
#>     Attrib V26    -0.3110895015519152
#>     Attrib V27    -0.03466500257249878
#>     Attrib V28    0.14742968863094838
#>     Attrib V29    0.44582597381893585
#>     Attrib V3    -0.11532589706777656
#>     Attrib V30    0.4351235654628391
#>     Attrib V31    -0.8649488209214307
#>     Attrib V32    0.1138453647014368
#>     Attrib V33    0.3792052411485379
#>     Attrib V34    -0.1395468403969003
#>     Attrib V35    -0.2797581369275907
#>     Attrib V36    -0.4434067652135252
#>     Attrib V37    -0.39288893015088283
#>     Attrib V38    0.008851835475508186
#>     Attrib V39    0.383103171066405
#>     Attrib V4    0.2712633636082548
#>     Attrib V40    0.06493964562344826
#>     Attrib V41    -0.07229764154999321
#>     Attrib V42    0.3720309275716909
#>     Attrib V43    0.3047844102499526
#>     Attrib V44    0.34166731897371216
#>     Attrib V45    0.30435510183655035
#>     Attrib V46    0.033492760118726345
#>     Attrib V47    0.040679804816721656
#>     Attrib V48    0.09013685611225955
#>     Attrib V49    0.02392774628434546
#>     Attrib V5    -0.09250646048040281
#>     Attrib V50    -0.791257703223916
#>     Attrib V51    -0.02532902508419106
#>     Attrib V52    0.1398053732606068
#>     Attrib V53    0.30719534112122804
#>     Attrib V54    0.2015267484184404
#>     Attrib V55    -0.1798882200731766
#>     Attrib V56    -0.08134616150239535
#>     Attrib V57    0.19074887904536408
#>     Attrib V58    0.20035015625311717
#>     Attrib V59    0.1905170061599466
#>     Attrib V6    -0.33289021489884396
#>     Attrib V60    -0.3886422691992998
#>     Attrib V7    -0.5496124443503575
#>     Attrib V8    0.013858100463362825
#>     Attrib V9    0.22075392882960973
#> Sigmoid Node 4
#>     Inputs    Weights
#>     Threshold    -0.02049068712238517
#>     Attrib V1    0.15283276624832373
#>     Attrib V10    0.061437116438475825
#>     Attrib V11    0.27091825255676805
#>     Attrib V12    0.28272476001046787
#>     Attrib V13    -0.2197572576987503
#>     Attrib V14    -0.03649735983800938
#>     Attrib V15    0.17909632263601444
#>     Attrib V16    -0.07002295214243986
#>     Attrib V17    -0.029900669588688363
#>     Attrib V18    -0.09274709353144796
#>     Attrib V19    -0.05140399905122154
#>     Attrib V2    -0.01662412149623121
#>     Attrib V20    0.31865543135249447
#>     Attrib V21    0.2542858095318105
#>     Attrib V22    0.1420277058764839
#>     Attrib V23    0.09470577983848555
#>     Attrib V24    0.06289449520646638
#>     Attrib V25    -0.07415106531981334
#>     Attrib V26    -0.21977321583742887
#>     Attrib V27    -0.06059660658073616
#>     Attrib V28    0.124505488701741
#>     Attrib V29    0.3606584623518108
#>     Attrib V3    -0.04563655867653135
#>     Attrib V30    0.2538593471512085
#>     Attrib V31    -0.6085062750731841
#>     Attrib V32    0.034512803911484265
#>     Attrib V33    0.2602607033112276
#>     Attrib V34    -0.027636170090078228
#>     Attrib V35    -0.13301799706655662
#>     Attrib V36    -0.2606721049720512
#>     Attrib V37    -0.24465748759093048
#>     Attrib V38    0.014374310089591613
#>     Attrib V39    0.27476536016241
#>     Attrib V4    0.14419210171166946
#>     Attrib V40    0.047295098044881294
#>     Attrib V41    -0.09059411212832813
#>     Attrib V42    0.25360058522886153
#>     Attrib V43    0.18470081395511206
#>     Attrib V44    0.2589323237089315
#>     Attrib V45    0.3056073603703247
#>     Attrib V46    0.00945092777240425
#>     Attrib V47    -0.02154398201595583
#>     Attrib V48    0.10536740022677547
#>     Attrib V49    0.06745139261494396
#>     Attrib V5    -0.022203476124651303
#>     Attrib V50    -0.47149204691978935
#>     Attrib V51    -0.02591618105303476
#>     Attrib V52    0.0741159907533109
#>     Attrib V53    0.2671483617892927
#>     Attrib V54    0.06952462810827584
#>     Attrib V55    -0.12610235308858533
#>     Attrib V56    -0.02587900820591523
#>     Attrib V57    0.16196665990774983
#>     Attrib V58    0.09567431956578154
#>     Attrib V59    0.11241596029903202
#>     Attrib V6    -0.23023227458926593
#>     Attrib V60    -0.31396767212961263
#>     Attrib V7    -0.335804040450218
#>     Attrib V8    -0.060235440027681136
#>     Attrib V9    0.19817047643690322
#> Sigmoid Node 5
#>     Inputs    Weights
#>     Threshold    0.11235159924918575
#>     Attrib V1    -0.7193437628282312
#>     Attrib V10    0.2611415835310786
#>     Attrib V11    -0.491662362515658
#>     Attrib V12    -0.3035438702826722
#>     Attrib V13    0.8349586978491157
#>     Attrib V14    -0.07573764365376838
#>     Attrib V15    -0.9000685750556329
#>     Attrib V16    -0.26522691938812104
#>     Attrib V17    -0.12790284233735405
#>     Attrib V18    0.09432597126263852
#>     Attrib V19    -0.10706761222337446
#>     Attrib V2    -0.016441468502698044
#>     Attrib V20    -1.148590898957425
#>     Attrib V21    -0.9137303443472892
#>     Attrib V22    -0.7609537839577878
#>     Attrib V23    -0.5223408254877434
#>     Attrib V24    -0.4170835819868979
#>     Attrib V25    0.369520620123695
#>     Attrib V26    1.1271554824711105
#>     Attrib V27    0.8524043274100059
#>     Attrib V28    0.4445434900598183
#>     Attrib V29    -0.44889080469361803
#>     Attrib V3    0.38320592923198166
#>     Attrib V30    -0.3043750717844563
#>     Attrib V31    1.9035181156060141
#>     Attrib V32    0.020816952425604697
#>     Attrib V33    -0.6314242459307229
#>     Attrib V34    0.525583877446325
#>     Attrib V35    0.8802991915320314
#>     Attrib V36    0.6848074572843309
#>     Attrib V37    0.7961740660312518
#>     Attrib V38    -0.14170949676106254
#>     Attrib V39    -0.8493493718690609
#>     Attrib V4    -0.5126176758407698
#>     Attrib V40    0.053706352737065664
#>     Attrib V41    0.36644853643630293
#>     Attrib V42    -0.7568502512511808
#>     Attrib V43    -0.7055581901560464
#>     Attrib V44    -0.5504915549075162
#>     Attrib V45    -0.5845348425815049
#>     Attrib V46    -0.17398283782364007
#>     Attrib V47    -0.18580403701738357
#>     Attrib V48    -0.2250633963531525
#>     Attrib V49    -0.1832133936064605
#>     Attrib V5    -0.14001482479944835
#>     Attrib V50    1.087125221724444
#>     Attrib V51    0.3233102813462453
#>     Attrib V52    -0.04829730649756042
#>     Attrib V53    -0.5841476360917713
#>     Attrib V54    -0.7453138182222563
#>     Attrib V55    -0.022732031770214555
#>     Attrib V56    -0.0782877314284622
#>     Attrib V57    -0.8185896567879212
#>     Attrib V58    -0.8640584094078979
#>     Attrib V59    -0.5416255784093392
#>     Attrib V6    0.5774189851850348
#>     Attrib V60    0.7771452696733482
#>     Attrib V7    0.5502635321828774
#>     Attrib V8    -0.1478787982843853
#>     Attrib V9    -0.33330926577883463
#> Sigmoid Node 6
#>     Inputs    Weights
#>     Threshold    -0.048468562628715454
#>     Attrib V1    0.32690208799498893
#>     Attrib V10    -0.09247747260134226
#>     Attrib V11    0.23524288443165228
#>     Attrib V12    0.2317060468367912
#>     Attrib V13    -0.31539503406040653
#>     Attrib V14    0.04530424791835351
#>     Attrib V15    0.3439570685330396
#>     Attrib V16    0.1452040922026936
#>     Attrib V17    0.0726754780180575
#>     Attrib V18    0.04302662303664563
#>     Attrib V19    0.06439353507062265
#>     Attrib V2    0.03289556149598194
#>     Attrib V20    0.5406655821868871
#>     Attrib V21    0.4382454395069461
#>     Attrib V22    0.28999002333832513
#>     Attrib V23    0.18207844894847136
#>     Attrib V24    0.13492288567320687
#>     Attrib V25    -0.08782343863373042
#>     Attrib V26    -0.4205244472764973
#>     Attrib V27    -0.25142783821260756
#>     Attrib V28    -0.1765022784591512
#>     Attrib V29    0.15765178397530205
#>     Attrib V3    -0.09169698895240469
#>     Attrib V30    0.11745334129885145
#>     Attrib V31    -0.8492091649505046
#>     Attrib V32    -0.015026469118184112
#>     Attrib V33    0.23033089029756076
#>     Attrib V34    -0.16001798513332555
#>     Attrib V35    -0.2050308283152905
#>     Attrib V36    -0.25608545752946466
#>     Attrib V37    -0.2924623913310889
#>     Attrib V38    0.045087054074603214
#>     Attrib V39    0.3091879638740973
#>     Attrib V4    0.218229892107039
#>     Attrib V40    -0.03253849852675803
#>     Attrib V41    -0.09404784122136883
#>     Attrib V42    0.3365979723095408
#>     Attrib V43    0.2876938460801982
#>     Attrib V44    0.2797103337672583
#>     Attrib V45    0.2848092745562788
#>     Attrib V46    0.043288856846084404
#>     Attrib V47    -3.645251238215716E-4
#>     Attrib V48    0.005955403243132928
#>     Attrib V49    0.02262919605748983
#>     Attrib V5    0.05256756988726754
#>     Attrib V50    -0.40300621941250414
#>     Attrib V51    -0.1663832912062732
#>     Attrib V52    0.01773992823622203
#>     Attrib V53    0.32553776189546524
#>     Attrib V54    0.2745169751582196
#>     Attrib V55    -0.02244702808226563
#>     Attrib V56    0.05514994215915971
#>     Attrib V57    0.31058640177442304
#>     Attrib V58    0.31035708674556217
#>     Attrib V59    0.27357858020936004
#>     Attrib V6    -0.15687030835391247
#>     Attrib V60    -0.24758565345139924
#>     Attrib V7    -0.2393107271621302
#>     Attrib V8    0.07185598388949446
#>     Attrib V9    0.18985239477594343
#> Sigmoid Node 7
#>     Inputs    Weights
#>     Threshold    0.0974991350347711
#>     Attrib V1    0.3135985078226545
#>     Attrib V10    1.0657255758568993
#>     Attrib V11    1.2736409459871378
#>     Attrib V12    1.4013866126112322
#>     Attrib V13    0.022668420535952385
#>     Attrib V14    -0.37279641796163643
#>     Attrib V15    -0.4874201916620276
#>     Attrib V16    -0.5246822006685606
#>     Attrib V17    -0.35214438814386867
#>     Attrib V18    -0.12659216623617545
#>     Attrib V19    -0.34289490328422295
#>     Attrib V2    0.3726830788803493
#>     Attrib V20    -0.032939584819148916
#>     Attrib V21    -0.06173613330754541
#>     Attrib V22    -0.13767920750488827
#>     Attrib V23    -0.12075164364778064
#>     Attrib V24    0.24671013337909953
#>     Attrib V25    0.5205178414351758
#>     Attrib V26    0.7992223252261351
#>     Attrib V27    1.326232460961302
#>     Attrib V28    1.2871291248341776
#>     Attrib V29    1.0134630522093941
#>     Attrib V3    0.38835756229081864
#>     Attrib V30    0.586953205248401
#>     Attrib V31    -0.5050844423195207
#>     Attrib V32    -0.010161637338504954
#>     Attrib V33    0.05046654090868859
#>     Attrib V34    0.2672185331293471
#>     Attrib V35    0.07380246240892727
#>     Attrib V36    -0.6869225528810738
#>     Attrib V37    -0.2397130920626991
#>     Attrib V38    0.07253521421762106
#>     Attrib V39    0.2382341062901869
#>     Attrib V4    0.5505605593799656
#>     Attrib V40    0.3468267525092648
#>     Attrib V41    0.34024856854988467
#>     Attrib V42    0.15715978897690183
#>     Attrib V43    0.15462965057613595
#>     Attrib V44    0.28593552805203876
#>     Attrib V45    0.34608320632882433
#>     Attrib V46    0.34828215340484736
#>     Attrib V47    0.18775844805498526
#>     Attrib V48    0.403014847003559
#>     Attrib V49    0.2706275831658555
#>     Attrib V5    -0.2724441858138579
#>     Attrib V50    -0.6752293665963625
#>     Attrib V51    0.7776041554956769
#>     Attrib V52    0.603955330385134
#>     Attrib V53    0.7418518142167012
#>     Attrib V54    -0.19603775457036401
#>     Attrib V55    -0.25116496335278415
#>     Attrib V56    -0.21565603988755416
#>     Attrib V57    0.256325879897258
#>     Attrib V58    -0.15166759269702848
#>     Attrib V59    0.13420226330505358
#>     Attrib V6    -0.04184783395124409
#>     Attrib V60    0.11041543131614825
#>     Attrib V7    -0.770684005391622
#>     Attrib V8    -0.056350185625810116
#>     Attrib V9    0.7615134748576612
#> Sigmoid Node 8
#>     Inputs    Weights
#>     Threshold    0.03959939194194786
#>     Attrib V1    0.14342067319079205
#>     Attrib V10    0.09942998348343367
#>     Attrib V11    0.27450315873796766
#>     Attrib V12    0.2512428982714665
#>     Attrib V13    -0.15164198453981403
#>     Attrib V14    -0.10460748160214636
#>     Attrib V15    0.06990557512886442
#>     Attrib V16    -0.020338813898716043
#>     Attrib V17    -0.05442689849199018
#>     Attrib V18    -0.10877375097539088
#>     Attrib V19    -0.045075058680538384
#>     Attrib V2    0.019093960054672645
#>     Attrib V20    0.18506460072507583
#>     Attrib V21    0.12211653991018544
#>     Attrib V22    0.04349983347871908
#>     Attrib V23    0.024874211619152285
#>     Attrib V24    0.0964604705749074
#>     Attrib V25    0.007077295511729333
#>     Attrib V26    -0.0688083638787928
#>     Attrib V27    0.08414664536079636
#>     Attrib V28    0.18446520209273726
#>     Attrib V29    0.31788315934004097
#>     Attrib V3    -0.0361111430449068
#>     Attrib V30    0.24024141114497735
#>     Attrib V31    -0.4585315102911318
#>     Attrib V32    0.04136729384218644
#>     Attrib V33    0.18856999969113014
#>     Attrib V34    -0.02608795950609681
#>     Attrib V35    -0.10195793146007774
#>     Attrib V36    -0.17723338183019638
#>     Attrib V37    -0.20796916889930125
#>     Attrib V38    0.06673548064058193
#>     Attrib V39    0.1835581632875511
#>     Attrib V4    0.1917075898926145
#>     Attrib V40    0.00552772881510466
#>     Attrib V41    -0.059921017466599356
#>     Attrib V42    0.10732957641243175
#>     Attrib V43    0.14804766798690458
#>     Attrib V44    0.24298396148538323
#>     Attrib V45    0.24384752276535374
#>     Attrib V46    0.07613180672236419
#>     Attrib V47    0.026983070181301135
#>     Attrib V48    0.13180147208050322
#>     Attrib V49    0.07280581328512785
#>     Attrib V5    -0.053320801987145984
#>     Attrib V50    -0.39546276978020845
#>     Attrib V51    -0.05597471911006666
#>     Attrib V52    0.08519022323522425
#>     Attrib V53    0.26134247571189195
#>     Attrib V54    0.093289633575507
#>     Attrib V55    -0.11386440377342863
#>     Attrib V56    -0.07110207572935408
#>     Attrib V57    0.17745849036180844
#>     Attrib V58    0.05522639480966227
#>     Attrib V59    0.12575569781711535
#>     Attrib V6    -0.17661460600150347
#>     Attrib V60    -0.1812638921506421
#>     Attrib V7    -0.26493396881193826
#>     Attrib V8    -0.04625273675200468
#>     Attrib V9    0.16202934774870797
#> Sigmoid Node 9
#>     Inputs    Weights
#>     Threshold    0.3147123694571104
#>     Attrib V1    0.07827097270518428
#>     Attrib V10    1.21148138804684
#>     Attrib V11    1.3150187341863542
#>     Attrib V12    1.7203890399947623
#>     Attrib V13    0.12066841317583146
#>     Attrib V14    -0.5298342449367205
#>     Attrib V15    -0.6587539156222318
#>     Attrib V16    -0.5136943059533217
#>     Attrib V17    -0.23201632276994083
#>     Attrib V18    0.12293138805034677
#>     Attrib V19    -0.27610635585713755
#>     Attrib V2    0.3392043958621861
#>     Attrib V20    -0.1032615129993075
#>     Attrib V21    8.620436260004586E-4
#>     Attrib V22    -0.054886341703731245
#>     Attrib V23    -0.09838995482135357
#>     Attrib V24    0.4655923493355711
#>     Attrib V25    0.7575804228605043
#>     Attrib V26    0.9729761050191028
#>     Attrib V27    1.596223526025023
#>     Attrib V28    1.3774723865944114
#>     Attrib V29    0.9005100044057394
#>     Attrib V3    0.3812823975578614
#>     Attrib V30    0.4938427762992385
#>     Attrib V31    -0.5604123182814847
#>     Attrib V32    0.012524782746193296
#>     Attrib V33    0.03387517098989769
#>     Attrib V34    0.32446765234011754
#>     Attrib V35    -0.06648989384417157
#>     Attrib V36    -1.0119712823207399
#>     Attrib V37    -0.4690519600411217
#>     Attrib V38    -0.09109514322344443
#>     Attrib V39    0.22781902070870727
#>     Attrib V4    0.6890900240653651
#>     Attrib V40    0.5813222860518383
#>     Attrib V41    0.642437830045235
#>     Attrib V42    0.23711406157989784
#>     Attrib V43    0.2929094266688322
#>     Attrib V44    0.30328650781771643
#>     Attrib V45    0.3020297070065652
#>     Attrib V46    0.3892091438301984
#>     Attrib V47    0.16541625506233426
#>     Attrib V48    0.5430399067733296
#>     Attrib V49    0.40880554974772926
#>     Attrib V5    -0.2898553596637437
#>     Attrib V50    -0.9118021488942042
#>     Attrib V51    1.0955397887239182
#>     Attrib V52    0.7599563795576267
#>     Attrib V53    1.1654653009496343
#>     Attrib V54    -0.16368920541084941
#>     Attrib V55    -0.3526091918168894
#>     Attrib V56    -0.3791451979619193
#>     Attrib V57    0.2648296117066411
#>     Attrib V58    -0.24574598872208067
#>     Attrib V59    0.2781931524023056
#>     Attrib V6    0.050705949577066665
#>     Attrib V60    0.19923994449321974
#>     Attrib V7    -0.8764354098917003
#>     Attrib V8    0.09453868628264697
#>     Attrib V9    0.7065946970220982
#> Sigmoid Node 10
#>     Inputs    Weights
#>     Threshold    0.03172379052762872
#>     Attrib V1    -0.5059013003227266
#>     Attrib V10    0.10282872547974715
#>     Attrib V11    -0.40416840993161096
#>     Attrib V12    -0.22826686840554414
#>     Attrib V13    0.6318179069913078
#>     Attrib V14    0.026253968606931626
#>     Attrib V15    -0.6803293993564506
#>     Attrib V16    -0.18229793083039622
#>     Attrib V17    -0.17207035555523015
#>     Attrib V18    0.035277205186132816
#>     Attrib V19    -0.09767510468884158
#>     Attrib V2    -0.09323337422374225
#>     Attrib V20    -0.8244709133727618
#>     Attrib V21    -0.6739121253565041
#>     Attrib V22    -0.5562956690095556
#>     Attrib V23    -0.3391561275877677
#>     Attrib V24    -0.30862629493157706
#>     Attrib V25    0.21480983572693274
#>     Attrib V26    0.8426036261505119
#>     Attrib V27    0.6411311386870127
#>     Attrib V28    0.3907306718452525
#>     Attrib V29    -0.2836312664251728
#>     Attrib V3    0.24171109334183574
#>     Attrib V30    -0.1639475647306046
#>     Attrib V31    1.324364789233958
#>     Attrib V32    -0.16958555239087528
#>     Attrib V33    -0.5198149446387975
#>     Attrib V34    0.36238114926474607
#>     Attrib V35    0.652228725231316
#>     Attrib V36    0.6318713339911344
#>     Attrib V37    0.6784900480714597
#>     Attrib V38    -0.005983264372480196
#>     Attrib V39    -0.6039659003861628
#>     Attrib V4    -0.32653826869467967
#>     Attrib V40    0.012145728073737
#>     Attrib V41    0.26751487191159296
#>     Attrib V42    -0.547662461985663
#>     Attrib V43    -0.468767064614099
#>     Attrib V44    -0.3619385172694496
#>     Attrib V45    -0.3578166149748961
#>     Attrib V46    -0.14555322373006713
#>     Attrib V47    -0.1763463466305114
#>     Attrib V48    -0.2361669042796667
#>     Attrib V49    -0.17297483822460766
#>     Attrib V5    -0.09538981365003879
#>     Attrib V50    0.8400471534588858
#>     Attrib V51    0.09223402202203758
#>     Attrib V52    -0.08516026198287985
#>     Attrib V53    -0.3671326900313262
#>     Attrib V54    -0.5131426247406841
#>     Attrib V55    -0.02820538788961612
#>     Attrib V56    -0.07095699908787097
#>     Attrib V57    -0.594037155020295
#>     Attrib V58    -0.5887530401075741
#>     Attrib V59    -0.45312286346312175
#>     Attrib V6    0.3997909661972317
#>     Attrib V60    0.4620855867483507
#>     Attrib V7    0.3989102209634764
#>     Attrib V8    -0.09091718240510781
#>     Attrib V9    -0.26555343950164606
#> Sigmoid Node 11
#>     Inputs    Weights
#>     Threshold    -0.023575816751662673
#>     Attrib V1    0.2724046348155829
#>     Attrib V10    0.04378441193246852
#>     Attrib V11    0.38395306850730093
#>     Attrib V12    0.39441232882483745
#>     Attrib V13    -0.40264796153087323
#>     Attrib V14    -0.07180215280766453
#>     Attrib V15    0.2607980416741331
#>     Attrib V16    -0.014232355194850818
#>     Attrib V17    0.08063596989525976
#>     Attrib V18    -0.012738093687964426
#>     Attrib V19    0.008757553399842563
#>     Attrib V2    -0.0378545535319296
#>     Attrib V20    0.5871468250715872
#>     Attrib V21    0.38495372565642977
#>     Attrib V22    0.3176171879289686
#>     Attrib V23    0.21288222196020562
#>     Attrib V24    0.12011613812345694
#>     Attrib V25    -0.08336748114682875
#>     Attrib V26    -0.4177397997669764
#>     Attrib V27    -0.14316413114464036
#>     Attrib V28    0.050711800912252726
#>     Attrib V29    0.40071026479404587
#>     Attrib V3    -0.15352355686958188
#>     Attrib V30    0.316258095177276
#>     Attrib V31    -1.033877224215091
#>     Attrib V32    -0.03811674952734211
#>     Attrib V33    0.28993366255859776
#>     Attrib V34    -0.06507580956826377
#>     Attrib V35    -0.13828509725523186
#>     Attrib V36    -0.217871820996627
#>     Attrib V37    -0.2862483699618261
#>     Attrib V38    0.1870464996944315
#>     Attrib V39    0.3976975255968096
#>     Attrib V4    0.27700908843818683
#>     Attrib V40    0.009303113212778207
#>     Attrib V41    -0.16330341958955583
#>     Attrib V42    0.3585495304421154
#>     Attrib V43    0.34516737760056815
#>     Attrib V44    0.4334202662245983
#>     Attrib V45    0.4415417089449283
#>     Attrib V46    0.05119734887540953
#>     Attrib V47    0.04968335364355921
#>     Attrib V48    0.1280726076787397
#>     Attrib V49    0.046841344572739446
#>     Attrib V5    0.03228199743127055
#>     Attrib V50    -0.6364493951982757
#>     Attrib V51    -0.04524614393354518
#>     Attrib V52    0.05405555482107035
#>     Attrib V53    0.32705641894233634
#>     Attrib V54    0.2628161464442024
#>     Attrib V55    -0.14551739145395967
#>     Attrib V56    -0.023622786213132276
#>     Attrib V57    0.23884845904177956
#>     Attrib V58    0.2168512916271606
#>     Attrib V59    0.12815225968335597
#>     Attrib V6    -0.27082178220048886
#>     Attrib V60    -0.4515993021421999
#>     Attrib V7    -0.4847068987855763
#>     Attrib V8    0.009325811830663184
#>     Attrib V9    0.2551596890931784
#> Sigmoid Node 12
#>     Inputs    Weights
#>     Threshold    0.1392446088326136
#>     Attrib V1    0.21681097580781472
#>     Attrib V10    0.09066763762222892
#>     Attrib V11    0.5073919240528549
#>     Attrib V12    0.43949903510420313
#>     Attrib V13    -0.36818353489244493
#>     Attrib V14    -0.12203738060938848
#>     Attrib V15    0.15768058762606912
#>     Attrib V16    -0.08954751916850649
#>     Attrib V17    -0.06766471968639956
#>     Attrib V18    -0.12235395970561597
#>     Attrib V19    -0.06052756856033649
#>     Attrib V2    0.04616119053910074
#>     Attrib V20    0.38807707368791255
#>     Attrib V21    0.2513751804923668
#>     Attrib V22    0.2701248673818095
#>     Attrib V23    0.1635204760892766
#>     Attrib V24    0.11248135812477118
#>     Attrib V25    -0.08123845797317915
#>     Attrib V26    -0.3110798375294449
#>     Attrib V27    0.033787946451289234
#>     Attrib V28    0.14929811951121613
#>     Attrib V29    0.5503894426054045
#>     Attrib V3    -0.1795702421844581
#>     Attrib V30    0.42023609436522086
#>     Attrib V31    -0.9130173658918771
#>     Attrib V32    0.046518390126952205
#>     Attrib V33    0.39681306596504634
#>     Attrib V34    -0.054855765654071055
#>     Attrib V35    -0.2302300196578675
#>     Attrib V36    -0.38537384653552276
#>     Attrib V37    -0.3835226515581671
#>     Attrib V38    0.07466133527310126
#>     Attrib V39    0.3349793706717575
#>     Attrib V4    0.2996648612719745
#>     Attrib V40    0.07643085013451316
#>     Attrib V41    -0.09847070858473043
#>     Attrib V42    0.31197255988521166
#>     Attrib V43    0.3387267743000032
#>     Attrib V44    0.2990815427095475
#>     Attrib V45    0.3765388348103463
#>     Attrib V46    0.10113331517190391
#>     Attrib V47    0.008071645243646355
#>     Attrib V48    0.18155200134843172
#>     Attrib V49    0.03596910707776683
#>     Attrib V5    -0.080228849981339
#>     Attrib V50    -0.7924847613276463
#>     Attrib V51    -0.0012596479938833604
#>     Attrib V52    0.1526209560905524
#>     Attrib V53    0.3716039606505175
#>     Attrib V54    0.1723492035584625
#>     Attrib V55    -0.23332082813544502
#>     Attrib V56    -0.08788049970461403
#>     Attrib V57    0.22346010186026113
#>     Attrib V58    0.17002742097762294
#>     Attrib V59    0.19039723504612632
#>     Attrib V6    -0.34241645122460707
#>     Attrib V60    -0.40726792518539434
#>     Attrib V7    -0.5090947804668104
#>     Attrib V8    0.018979783492196766
#>     Attrib V9    0.2826017397589965
#> Sigmoid Node 13
#>     Inputs    Weights
#>     Threshold    -0.1276902175808015
#>     Attrib V1    0.15535571133484768
#>     Attrib V10    -0.004690874623809168
#>     Attrib V11    0.15642148147110216
#>     Attrib V12    0.16072722785699908
#>     Attrib V13    -0.020180342555766447
#>     Attrib V14    0.04157701272379281
#>     Attrib V15    0.11725369344349104
#>     Attrib V16    -0.00598236650001031
#>     Attrib V17    0.03949914974553096
#>     Attrib V18    -0.003423606517028133
#>     Attrib V19    -0.0015472248495590852
#>     Attrib V2    0.012457139724938235
#>     Attrib V20    0.23082568222642175
#>     Attrib V21    0.1421627782978067
#>     Attrib V22    0.022340652373340604
#>     Attrib V23    0.056614122348962785
#>     Attrib V24    0.0566410005859276
#>     Attrib V25    0.025891319354436115
#>     Attrib V26    -0.14986166249229232
#>     Attrib V27    0.00888798719864664
#>     Attrib V28    -0.0022160994421625783
#>     Attrib V29    0.12779161091486493
#>     Attrib V3    0.05127650607946187
#>     Attrib V30    0.07743852217417317
#>     Attrib V31    -0.3837486136494361
#>     Attrib V32    -0.012052511956612569
#>     Attrib V33    0.0783522267178158
#>     Attrib V34    0.021525342137431822
#>     Attrib V35    -0.07169983397641468
#>     Attrib V36    -0.14324804106341976
#>     Attrib V37    -0.13245557510388128
#>     Attrib V38    0.003208342947797919
#>     Attrib V39    0.18145209533249007
#>     Attrib V4    0.11510953925923409
#>     Attrib V40    0.02938039460882373
#>     Attrib V41    -0.03443328688101062
#>     Attrib V42    0.15090772580920792
#>     Attrib V43    0.09530829064700014
#>     Attrib V44    0.1400807971828456
#>     Attrib V45    0.11654173954722062
#>     Attrib V46    0.05596508432594183
#>     Attrib V47    0.048715485474828776
#>     Attrib V48    0.038128986712040625
#>     Attrib V49    0.06436149005731923
#>     Attrib V5    0.04893788045758436
#>     Attrib V50    -0.2169219705683458
#>     Attrib V51    -0.09840276063504066
#>     Attrib V52    0.030922041738106656
#>     Attrib V53    0.1792425905277906
#>     Attrib V54    0.09632028470878633
#>     Attrib V55    0.005917184275941293
#>     Attrib V56    0.041588551230810684
#>     Attrib V57    0.16201669643174918
#>     Attrib V58    0.10594501023730461
#>     Attrib V59    0.16184173105565905
#>     Attrib V6    -0.04346964953125194
#>     Attrib V60    -0.06734530881610845
#>     Attrib V7    -0.08790888713594645
#>     Attrib V8    -0.03140937019356165
#>     Attrib V9    0.09380376839228495
#> Sigmoid Node 14
#>     Inputs    Weights
#>     Threshold    -0.08271756771569455
#>     Attrib V1    0.35785632527840205
#>     Attrib V10    -0.032888485806979575
#>     Attrib V11    0.3001650824603014
#>     Attrib V12    0.2109759989977185
#>     Attrib V13    -0.3455319011826533
#>     Attrib V14    6.613665708880623E-4
#>     Attrib V15    0.38449757307514437
#>     Attrib V16    0.06375011280978965
#>     Attrib V17    0.09928510809151384
#>     Attrib V18    0.01202186002128979
#>     Attrib V19    0.05175316153753635
#>     Attrib V2    0.045812515320212306
#>     Attrib V20    0.5230472470735609
#>     Attrib V21    0.40132557217029985
#>     Attrib V22    0.31712377894810245
#>     Attrib V23    0.246253180136001
#>     Attrib V24    0.10838290208762785
#>     Attrib V25    -0.12230801044690888
#>     Attrib V26    -0.41364235106123676
#>     Attrib V27    -0.3290117955442098
#>     Attrib V28    -0.2381603273547923
#>     Attrib V29    0.12177538232258767
#>     Attrib V3    -0.16337104922139548
#>     Attrib V30    0.150912046406101
#>     Attrib V31    -0.8231726918494503
#>     Attrib V32    -0.01735435392587698
#>     Attrib V33    0.2888186899991248
#>     Attrib V34    -0.18504332437765345
#>     Attrib V35    -0.24738473734155828
#>     Attrib V36    -0.30494999451598775
#>     Attrib V37    -0.31949484734508077
#>     Attrib V38    0.012177882959779932
#>     Attrib V39    0.3363825075748219
#>     Attrib V4    0.20089962501453548
#>     Attrib V40    -0.009134834151652678
#>     Attrib V41    -0.1744717565305035
#>     Attrib V42    0.2623663846699451
#>     Attrib V43    0.2581455413483079
#>     Attrib V44    0.32111809609391995
#>     Attrib V45    0.2382244922044841
#>     Attrib V46    0.0665992396241856
#>     Attrib V47    0.0277731728695395
#>     Attrib V48    0.1094267544655218
#>     Attrib V49    0.08744583486477046
#>     Attrib V5    0.041883122184672154
#>     Attrib V50    -0.45660582000197386
#>     Attrib V51    -0.1356248051556183
#>     Attrib V52    0.04773987732870092
#>     Attrib V53    0.25280825453829564
#>     Attrib V54    0.34837667908911485
#>     Attrib V55    0.01427943185715031
#>     Attrib V56    0.04423695268400167
#>     Attrib V57    0.3076687553853085
#>     Attrib V58    0.3283273169951222
#>     Attrib V59    0.23359580123174692
#>     Attrib V6    -0.20811862843606074
#>     Attrib V60    -0.24318363610354998
#>     Attrib V7    -0.2582741526105516
#>     Attrib V8    0.022827882556596457
#>     Attrib V9    0.17402872306850894
#> Sigmoid Node 15
#>     Inputs    Weights
#>     Threshold    0.06697252507374353
#>     Attrib V1    -0.6995716160174482
#>     Attrib V10    0.2970564189000335
#>     Attrib V11    -0.39820781835926083
#>     Attrib V12    -0.065537343986196
#>     Attrib V13    0.7728116962099326
#>     Attrib V14    -0.12059765505238267
#>     Attrib V15    -0.8745127090806555
#>     Attrib V16    -0.3041652342139021
#>     Attrib V17    -0.15845339257662466
#>     Attrib V18    0.06572890408660924
#>     Attrib V19    -0.06571155142049448
#>     Attrib V2    -0.09852357406340781
#>     Attrib V20    -1.0431929418235448
#>     Attrib V21    -0.924619743075587
#>     Attrib V22    -0.6359860270119034
#>     Attrib V23    -0.5085819441431116
#>     Attrib V24    -0.3617340642602301
#>     Attrib V25    0.36241277325569715
#>     Attrib V26    1.195719916333735
#>     Attrib V27    0.9339061712573969
#>     Attrib V28    0.6614161986969901
#>     Attrib V29    -0.1880316867607975
#>     Attrib V3    0.3706802754218165
#>     Attrib V30    -0.16716356610312644
#>     Attrib V31    1.653331783471721
#>     Attrib V32    -0.07907544293201181
#>     Attrib V33    -0.6538888657494938
#>     Attrib V34    0.5799883797088217
#>     Attrib V35    0.899197571355838
#>     Attrib V36    0.7582338663406445
#>     Attrib V37    0.9354872338329073
#>     Attrib V38    0.03433488521381838
#>     Attrib V39    -0.7024262205488135
#>     Attrib V4    -0.30316449727825245
#>     Attrib V40    -0.006345003103006578
#>     Attrib V41    0.33508998524170974
#>     Attrib V42    -0.7426600815995804
#>     Attrib V43    -0.6329249237320678
#>     Attrib V44    -0.463049952300604
#>     Attrib V45    -0.40447035934257114
#>     Attrib V46    -0.11966905246412538
#>     Attrib V47    -0.214290770688679
#>     Attrib V48    -0.24590819720583956
#>     Attrib V49    -0.19022895743074536
#>     Attrib V5    -0.1627268571349406
#>     Attrib V50    0.8632066887755674
#>     Attrib V51    0.31504130953790777
#>     Attrib V52    -0.0694645281141569
#>     Attrib V53    -0.4822454065948311
#>     Attrib V54    -0.8156159726076228
#>     Attrib V55    -0.09938256576602968
#>     Attrib V56    -0.08733014216137479
#>     Attrib V57    -0.8284755493083537
#>     Attrib V58    -0.8780186299536047
#>     Attrib V59    -0.5775774356161217
#>     Attrib V6    0.4427485099794726
#>     Attrib V60    0.5643717279180991
#>     Attrib V7    0.2968009489999257
#>     Attrib V8    -0.21174012708427503
#>     Attrib V9    -0.2114660945814909
#> Sigmoid Node 16
#>     Inputs    Weights
#>     Threshold    -0.16834137661712742
#>     Attrib V1    0.03384689552438138
#>     Attrib V10    0.07258955640593012
#>     Attrib V11    0.026878303130415282
#>     Attrib V12    0.024138326734997897
#>     Attrib V13    0.10409603426658476
#>     Attrib V14    0.041947156135876094
#>     Attrib V15    0.013963616902279598
#>     Attrib V16    0.10197073290358877
#>     Attrib V17    0.1017056419937036
#>     Attrib V18    0.08392710199395355
#>     Attrib V19    0.03270142846855878
#>     Attrib V2    -0.008007821867267227
#>     Attrib V20    -0.09419102418926834
#>     Attrib V21    -0.09129820301595204
#>     Attrib V22    -0.074094863699674
#>     Attrib V23    -0.09588035017189203
#>     Attrib V24    -0.04274678694112112
#>     Attrib V25    -0.01883998703134861
#>     Attrib V26    -0.0576041206246337
#>     Attrib V27    -0.07559525326840554
#>     Attrib V28    -0.04253133360017885
#>     Attrib V29    -0.05062943399409636
#>     Attrib V3    0.1007090299489587
#>     Attrib V30    -0.04635069822400058
#>     Attrib V31    0.0422251169562474
#>     Attrib V32    -0.011057520951844762
#>     Attrib V33    -0.05497217658300037
#>     Attrib V34    0.05254346593188144
#>     Attrib V35    0.048613084322783794
#>     Attrib V36    0.07501205381437503
#>     Attrib V37    0.1156999177247142
#>     Attrib V38    0.03411774929957484
#>     Attrib V39    0.013852540541116435
#>     Attrib V4    0.04479676168624931
#>     Attrib V40    0.020939788973938406
#>     Attrib V41    0.10016484867687325
#>     Attrib V42    0.09605318653929971
#>     Attrib V43    0.0408453132555859
#>     Attrib V44    0.034109862577178116
#>     Attrib V45    0.04261546463089451
#>     Attrib V46    0.05520282706650573
#>     Attrib V47    0.05164634091371547
#>     Attrib V48    0.025392821105833904
#>     Attrib V49    -6.885654949026589E-4
#>     Attrib V5    0.10231084194153524
#>     Attrib V50    0.1158119441254272
#>     Attrib V51    0.07683847343724085
#>     Attrib V52    0.06686034522816708
#>     Attrib V53    0.0938192828431545
#>     Attrib V54    -0.01150899179128261
#>     Attrib V55    0.05447800736916128
#>     Attrib V56    0.08880818328087384
#>     Attrib V57    0.049973944411251935
#>     Attrib V58    0.08446471114527968
#>     Attrib V59    0.013002394041530608
#>     Attrib V6    0.1281082730129301
#>     Attrib V60    0.10533718159136637
#>     Attrib V7    0.09399508916756893
#>     Attrib V8    0.038913848450281584
#>     Attrib V9    0.1002715074656946
#> Sigmoid Node 17
#>     Inputs    Weights
#>     Threshold    -0.04098917803423675
#>     Attrib V1    0.17298355382302272
#>     Attrib V10    0.08022343377547277
#>     Attrib V11    0.18420547147890312
#>     Attrib V12    0.12243323211496705
#>     Attrib V13    -0.13629924559042733
#>     Attrib V14    -0.00956142153260851
#>     Attrib V15    0.17865266013409917
#>     Attrib V16    0.02604331960639027
#>     Attrib V17    0.01677733493565067
#>     Attrib V18    -0.028622200678148833
#>     Attrib V19    0.014744883747039073
#>     Attrib V2    0.07250340473876639
#>     Attrib V20    0.17109096812166294
#>     Attrib V21    0.09300269329738542
#>     Attrib V22    0.09079589232595306
#>     Attrib V23    -0.01569590297267106
#>     Attrib V24    0.02369146611087204
#>     Attrib V25    -0.08357849510455369
#>     Attrib V26    -0.16424794573331947
#>     Attrib V27    -0.03611963443659403
#>     Attrib V28    -1.3859453320466003E-4
#>     Attrib V29    0.07511524061449477
#>     Attrib V3    -0.029926091673091765
#>     Attrib V30    0.10753696956391133
#>     Attrib V31    -0.2881186247802862
#>     Attrib V32    -0.02668022783664236
#>     Attrib V33    0.14129410804397705
#>     Attrib V34    -0.04392018663145254
#>     Attrib V35    -0.023864706320945707
#>     Attrib V36    -0.1481670035260783
#>     Attrib V37    -0.1624966262055697
#>     Attrib V38    0.05392237217823637
#>     Attrib V39    0.1533628233253476
#>     Attrib V4    0.08581897857988685
#>     Attrib V40    -0.03623366767844991
#>     Attrib V41    -0.034489083425545033
#>     Attrib V42    0.09440601344678591
#>     Attrib V43    0.15306732175195084
#>     Attrib V44    0.17103756787778956
#>     Attrib V45    0.18611659171901898
#>     Attrib V46    -0.005545557042626868
#>     Attrib V47    -0.039897428879982086
#>     Attrib V48    0.0958163476563725
#>     Attrib V49    0.0023572553834318205
#>     Attrib V5    -0.00313369771031697
#>     Attrib V50    -0.18688366842701395
#>     Attrib V51    -0.060969397352333934
#>     Attrib V52    0.033684000072530446
#>     Attrib V53    0.12489824017877854
#>     Attrib V54    0.07819437544803366
#>     Attrib V55    0.03642068065145655
#>     Attrib V56    0.04194319623959621
#>     Attrib V57    0.18792201423839866
#>     Attrib V58    0.06847188908013137
#>     Attrib V59    0.06141948314864822
#>     Attrib V6    -0.06444590926514285
#>     Attrib V60    -0.12120505144325566
#>     Attrib V7    -0.17856626498630868
#>     Attrib V8    0.03576622401778453
#>     Attrib V9    0.12416802003490415
#> Sigmoid Node 18
#>     Inputs    Weights
#>     Threshold    -0.18403832319139915
#>     Attrib V1    -0.029688205650437744
#>     Attrib V10    0.04897383600015276
#>     Attrib V11    -0.0396570759085718
#>     Attrib V12    -0.0686105157531335
#>     Attrib V13    0.10518445730842353
#>     Attrib V14    0.08369466150188619
#>     Attrib V15    -0.027101112601890468
#>     Attrib V16    0.06785526245856248
#>     Attrib V17    0.039257807122075127
#>     Attrib V18    0.09965474536500578
#>     Attrib V19    -0.022155996322161864
#>     Attrib V2    0.02306513496715745
#>     Attrib V20    -0.1278385267331623
#>     Attrib V21    -0.07063948665954421
#>     Attrib V22    -0.06788873098019568
#>     Attrib V23    -0.044178284966898754
#>     Attrib V24    -0.097077420927666
#>     Attrib V25    -0.02578312767096415
#>     Attrib V26    0.0033269392801160438
#>     Attrib V27    -0.07250136406794895
#>     Attrib V28    -0.11395361852253928
#>     Attrib V29    -0.12726519745991158
#>     Attrib V3    0.14767314162768475
#>     Attrib V30    -0.10284101820508755
#>     Attrib V31    0.1525328556619795
#>     Attrib V32    -0.07092172320643067
#>     Attrib V33    -0.10588899867966244
#>     Attrib V34    0.04986696322927246
#>     Attrib V35    0.07291514446416353
#>     Attrib V36    0.22721007942944085
#>     Attrib V37    0.14908813981227922
#>     Attrib V38    0.008989287206946469
#>     Attrib V39    -0.008421884980497509
#>     Attrib V4    -0.026945454356121275
#>     Attrib V40    0.04262744162007951
#>     Attrib V41    0.09529640694176315
#>     Attrib V42    0.04009135295608326
#>     Attrib V43    0.028976764792119417
#>     Attrib V44    0.07953231965462138
#>     Attrib V45    -0.06579024681783933
#>     Attrib V46    -0.007560884965069448
#>     Attrib V47    0.06626534213318863
#>     Attrib V48    0.0025311298537871577
#>     Attrib V49    0.021492248390062776
#>     Attrib V5    0.13133853809099755
#>     Attrib V50    0.09825452429161419
#>     Attrib V51    0.08638453831590773
#>     Attrib V52    -3.121387870926706E-4
#>     Attrib V53    0.009029762268449298
#>     Attrib V54    -0.06180484724827283
#>     Attrib V55    0.053463861992695316
#>     Attrib V56    0.10225551640842541
#>     Attrib V57    -0.07892692904205285
#>     Attrib V58    0.014520966538021153
#>     Attrib V59    0.04784238880267374
#>     Attrib V6    0.14506545826896244
#>     Attrib V60    0.19423530598400698
#>     Attrib V7    0.21721533447345345
#>     Attrib V8    0.13184598195490088
#>     Attrib V9    0.03744399734326736
#> Sigmoid Node 19
#>     Inputs    Weights
#>     Threshold    0.10998302627456624
#>     Attrib V1    0.12766380021759466
#>     Attrib V10    0.639546462976668
#>     Attrib V11    0.9077745770174531
#>     Attrib V12    1.193678293601603
#>     Attrib V13    -0.038745191810556336
#>     Attrib V14    -0.22563336595758626
#>     Attrib V15    -0.22145688906593566
#>     Attrib V16    -0.4209297000731417
#>     Attrib V17    -0.25745235419766316
#>     Attrib V18    -0.1138587405122135
#>     Attrib V19    -0.24746575150739905
#>     Attrib V2    0.1948585788035057
#>     Attrib V20    -0.06014356666030264
#>     Attrib V21    -0.2083542281550624
#>     Attrib V22    -0.19126469695300322
#>     Attrib V23    -0.1289079831334179
#>     Attrib V24    0.2728164944831739
#>     Attrib V25    0.47077291430020396
#>     Attrib V26    0.5787895080075519
#>     Attrib V27    1.0852722877520766
#>     Attrib V28    1.0512396859213473
#>     Attrib V29    0.7996750610163406
#>     Attrib V3    0.17499697210252815
#>     Attrib V30    0.5383676117648573
#>     Attrib V31    -0.5007700897895383
#>     Attrib V32    -0.029664375926631927
#>     Attrib V33    0.12745057207469296
#>     Attrib V34    0.14308920445495227
#>     Attrib V35    -0.013732141112676986
#>     Attrib V36    -0.5845570647614595
#>     Attrib V37    -0.3864500298579869
#>     Attrib V38    -0.03174499087739574
#>     Attrib V39    0.2346546151634511
#>     Attrib V4    0.6372000133402116
#>     Attrib V40    0.24893014590815324
#>     Attrib V41    0.18160732305020652
#>     Attrib V42    0.28238264860125417
#>     Attrib V43    0.19777354121495633
#>     Attrib V44    0.21999355125071984
#>     Attrib V45    0.3463841673924493
#>     Attrib V46    0.23968895689075628
#>     Attrib V47    0.07220687495862904
#>     Attrib V48    0.334493977941189
#>     Attrib V49    0.31647849840114944
#>     Attrib V5    -0.08522217159200117
#>     Attrib V50    -0.6888921134179222
#>     Attrib V51    0.4482626343505126
#>     Attrib V52    0.5172528727805789
#>     Attrib V53    0.7203842198602096
#>     Attrib V54    0.054118654894049927
#>     Attrib V55    -0.06542534602813331
#>     Attrib V56    -0.24149100484451555
#>     Attrib V57    0.2658498694012867
#>     Attrib V58    -9.57208067903797E-4
#>     Attrib V59    0.17733203168996237
#>     Attrib V6    -0.14291195762763895
#>     Attrib V60    0.007608102098419938
#>     Attrib V7    -0.6714310469286402
#>     Attrib V8    0.01101403346681142
#>     Attrib V9    0.4523109359429979
#> Sigmoid Node 20
#>     Inputs    Weights
#>     Threshold    -0.09332191736228451
#>     Attrib V1    0.3815502380015749
#>     Attrib V10    0.017527245819512833
#>     Attrib V11    0.3627355290959408
#>     Attrib V12    0.3699533109106272
#>     Attrib V13    -0.33589753403319095
#>     Attrib V14    0.028971181115387816
#>     Attrib V15    0.3194307908014769
#>     Attrib V16    -0.02112999254674199
#>     Attrib V17    0.0775536171097575
#>     Attrib V18    0.03787453209996047
#>     Attrib V19    0.10600662870374339
#>     Attrib V2    0.0016218092326861445
#>     Attrib V20    0.632494649661156
#>     Attrib V21    0.5352862327638915
#>     Attrib V22    0.481986308573964
#>     Attrib V23    0.3340857981225124
#>     Attrib V24    0.15905392141619654
#>     Attrib V25    -0.0893675353672515
#>     Attrib V26    -0.3608347841764266
#>     Attrib V27    -0.1500041079456897
#>     Attrib V28    -0.06498215056808791
#>     Attrib V29    0.3897028100383758
#>     Attrib V3    -0.16287607036390192
#>     Attrib V30    0.27607376892848196
#>     Attrib V31    -1.0189679982843358
#>     Attrib V32    -0.13050871477971798
#>     Attrib V33    0.21542887488805637
#>     Attrib V34    -0.16776604266462763
#>     Attrib V35    -0.16498624783171317
#>     Attrib V36    -0.11736951102410531
#>     Attrib V37    -0.19319046908874365
#>     Attrib V38    0.18385163240375715
#>     Attrib V39    0.38351930186046496
#>     Attrib V4    0.28547058258462504
#>     Attrib V40    0.0024231159697147755
#>     Attrib V41    -0.11532972709368922
#>     Attrib V42    0.34006771130975866
#>     Attrib V43    0.42799327116320335
#>     Attrib V44    0.46237991481278906
#>     Attrib V45    0.3820598498739964
#>     Attrib V46    0.025490242722853187
#>     Attrib V47    -0.019136247771297188
#>     Attrib V48    0.0559251295760466
#>     Attrib V49    0.03293717552362927
#>     Attrib V5    0.08587578083493236
#>     Attrib V50    -0.5907677724935299
#>     Attrib V51    -0.08925712353470742
#>     Attrib V52    0.08533117029888765
#>     Attrib V53    0.32530898966624094
#>     Attrib V54    0.2893644773364319
#>     Attrib V55    -0.06630420810514996
#>     Attrib V56    0.028710549763354735
#>     Attrib V57    0.19723563638933814
#>     Attrib V58    0.28765634288553454
#>     Attrib V59    0.23167170186283467
#>     Attrib V6    -0.2643686208881678
#>     Attrib V60    -0.38268736936665804
#>     Attrib V7    -0.3623725761805577
#>     Attrib V8    -0.06699581186778149
#>     Attrib V9    0.2406838181765567
#> Sigmoid Node 21
#>     Inputs    Weights
#>     Threshold    0.004720066338681289
#>     Attrib V1    -0.34598479929798676
#>     Attrib V10    -0.07768837735835198
#>     Attrib V11    -0.4311543837176259
#>     Attrib V12    -0.3925111476009983
#>     Attrib V13    0.41662507677326616
#>     Attrib V14    0.1278509477808023
#>     Attrib V15    -0.2617413032254235
#>     Attrib V16    0.06502563352495658
#>     Attrib V17    0.06771985196459614
#>     Attrib V18    0.09942719159907483
#>     Attrib V19    -0.002090276026167087
#>     Attrib V2    -0.13765167386818244
#>     Attrib V20    -0.5334473963972924
#>     Attrib V21    -0.4043565614499827
#>     Attrib V22    -0.4521036534772142
#>     Attrib V23    -0.2795406790708183
#>     Attrib V24    -0.22350821424042425
#>     Attrib V25    0.06943393196681419
#>     Attrib V26    0.4807471596690022
#>     Attrib V27    0.21915422396975023
#>     Attrib V28    0.006203451827216306
#>     Attrib V29    -0.3933544540227111
#>     Attrib V3    0.09689236186421162
#>     Attrib V30    -0.25803287418475773
#>     Attrib V31    1.0070734376263426
#>     Attrib V32    -0.1586950247234919
#>     Attrib V33    -0.44579266623066566
#>     Attrib V34    0.11455602045505837
#>     Attrib V35    0.3029993556658837
#>     Attrib V36    0.443624019901574
#>     Attrib V37    0.45131201513236524
#>     Attrib V38    -0.1367487314581815
#>     Attrib V39    -0.4700528411824711
#>     Attrib V4    -0.23056372285566146
#>     Attrib V40    -0.028306965506395707
#>     Attrib V41    0.1517821846753145
#>     Attrib V42    -0.3908482696326228
#>     Attrib V43    -0.31255919074047345
#>     Attrib V44    -0.3003306404548965
#>     Attrib V45    -0.34032123342007853
#>     Attrib V46    -0.12327587699298158
#>     Attrib V47    -0.09777688814793384
#>     Attrib V48    -0.1174001984196393
#>     Attrib V49    -0.13438734968304228
#>     Attrib V5    0.10191586090608812
#>     Attrib V50    0.779722262637865
#>     Attrib V51    0.029291118162086505
#>     Attrib V52    -0.06078747124258736
#>     Attrib V53    -0.303179471415578
#>     Attrib V54    -0.21839558880399454
#>     Attrib V55    0.12347141070437427
#>     Attrib V56    0.002410415792293071
#>     Attrib V57    -0.21966184206348913
#>     Attrib V58    -0.2799070221276318
#>     Attrib V59    -0.2134379860615011
#>     Attrib V6    0.289574873783778
#>     Attrib V60    0.41989905578978004
#>     Attrib V7    0.5060934578384878
#>     Attrib V8    0.017907694141593773
#>     Attrib V9    -0.2072761959266224
#> Sigmoid Node 22
#>     Inputs    Weights
#>     Threshold    -0.09127937735560093
#>     Attrib V1    0.29713960249870214
#>     Attrib V10    -0.0277987837512072
#>     Attrib V11    0.1811182146843337
#>     Attrib V12    0.12709388539676378
#>     Attrib V13    -0.23548588686684307
#>     Attrib V14    0.06653333808970475
#>     Attrib V15    0.25356344708397516
#>     Attrib V16    0.1612340411366995
#>     Attrib V17    0.1080273498932948
#>     Attrib V18    0.02973350956378538
#>     Attrib V19    0.054876728605719925
#>     Attrib V2    0.0523393795279289
#>     Attrib V20    0.41924295324955785
#>     Attrib V21    0.2997706663442603
#>     Attrib V22    0.18690000198312184
#>     Attrib V23    0.09013190837869088
#>     Attrib V24    0.11500701709453132
#>     Attrib V25    -0.12937190881586738
#>     Attrib V26    -0.39356637068027406
#>     Attrib V27    -0.3059784709619486
#>     Attrib V28    -0.2711779182143812
#>     Attrib V29    0.05503480535988525
#>     Attrib V3    -0.10169816184133346
#>     Attrib V30    0.030109289060582568
#>     Attrib V31    -0.5458370603080475
#>     Attrib V32    0.013174146796727645
#>     Attrib V33    0.1755452113110279
#>     Attrib V34    -0.1293613705924726
#>     Attrib V35    -0.21979328587979685
#>     Attrib V36    -0.24891200920261114
#>     Attrib V37    -0.28915601794489093
#>     Attrib V38    -0.03621881448381339
#>     Attrib V39    0.1914147223377727
#>     Attrib V4    0.13263964570320816
#>     Attrib V40    0.003700671284164419
#>     Attrib V41    -0.1653769568376178
#>     Attrib V42    0.18557343252881833
#>     Attrib V43    0.23644392817864188
#>     Attrib V44    0.17925850202604476
#>     Attrib V45    0.1407529608160098
#>     Attrib V46    0.050852695200213224
#>     Attrib V47    -0.005925973473926354
#>     Attrib V48    0.10588017035536228
#>     Attrib V49    0.05451541812903021
#>     Attrib V5    0.0813462637136586
#>     Attrib V50    -0.30562814074668443
#>     Attrib V51    -0.12202425373384618
#>     Attrib V52    0.05054882724088917
#>     Attrib V53    0.19411136104916207
#>     Attrib V54    0.2708863955918936
#>     Attrib V55    0.04534372785195958
#>     Attrib V56    0.07758332059627256
#>     Attrib V57    0.26849037765278966
#>     Attrib V58    0.2938966888394273
#>     Attrib V59    0.20295443819940562
#>     Attrib V6    -0.09905514671764187
#>     Attrib V60    -0.1534130633698952
#>     Attrib V7    -0.14552042532012396
#>     Attrib V8    -0.01505058114036478
#>     Attrib V9    0.14057037639537062
#> Sigmoid Node 23
#>     Inputs    Weights
#>     Threshold    -0.08733723222653701
#>     Attrib V1    0.2956499374306384
#>     Attrib V10    -0.11301348785780913
#>     Attrib V11    0.2100609425646539
#>     Attrib V12    0.18704137458599238
#>     Attrib V13    -0.21015873864719667
#>     Attrib V14    0.08250563882246169
#>     Attrib V15    0.30911817293633126
#>     Attrib V16    0.07956851750786785
#>     Attrib V17    0.15286404741491233
#>     Attrib V18    0.052599782188990946
#>     Attrib V19    0.10948159039968633
#>     Attrib V2    -0.012684999947117529
#>     Attrib V20    0.45353371704978435
#>     Attrib V21    0.34337034126852073
#>     Attrib V22    0.283472647955486
#>     Attrib V23    0.18769523769363924
#>     Attrib V24    0.05423191560186275
#>     Attrib V25    -0.10539621738515237
#>     Attrib V26    -0.3308057806417663
#>     Attrib V27    -0.2988913434308803
#>     Attrib V28    -0.22947543945074747
#>     Attrib V29    0.05746964002723936
#>     Attrib V3    -0.05692309862116867
#>     Attrib V30    0.04152226552764186
#>     Attrib V31    -0.7052234470745382
#>     Attrib V32    -0.05369725518516089
#>     Attrib V33    0.16302476772032368
#>     Attrib V34    -0.13624964678863846
#>     Attrib V35    -0.11545394030157989
#>     Attrib V36    -0.14999912106726748
#>     Attrib V37    -0.19470204997478438
#>     Attrib V38    0.029919847312693443
#>     Attrib V39    0.25117914801825736
#>     Attrib V4    0.19083434105112165
#>     Attrib V40    -0.04636883642703148
#>     Attrib V41    -0.13231454984616944
#>     Attrib V42    0.218834896445487
#>     Attrib V43    0.2817635511165529
#>     Attrib V44    0.24476715105881391
#>     Attrib V45    0.2631886877664036
#>     Attrib V46    0.025089427261292575
#>     Attrib V47    0.051381372098082835
#>     Attrib V48    0.0035205965235908755
#>     Attrib V49    0.03591737874929971
#>     Attrib V5    0.06917255703839914
#>     Attrib V50    -0.344754817128549
#>     Attrib V51    -0.19506032636992718
#>     Attrib V52    0.07757730705908875
#>     Attrib V53    0.27683752649877524
#>     Attrib V54    0.27341061352152496
#>     Attrib V55    0.04148628953608446
#>     Attrib V56    0.1046390913963146
#>     Attrib V57    0.22433852647608746
#>     Attrib V58    0.2644087613850371
#>     Attrib V59    0.24791531746137152
#>     Attrib V6    -0.12584317348475593
#>     Attrib V60    -0.2384400420933194
#>     Attrib V7    -0.18434796268419804
#>     Attrib V8    0.00617678860471972
#>     Attrib V9    0.12152026723959562
#> Sigmoid Node 24
#>     Inputs    Weights
#>     Threshold    -0.12287651136757997
#>     Attrib V1    0.022136881123613002
#>     Attrib V10    0.0250733284051943
#>     Attrib V11    9.062111636562314E-4
#>     Attrib V12    0.01793767822568715
#>     Attrib V13    0.060901256901911636
#>     Attrib V14    0.0799767599548874
#>     Attrib V15    0.07738187904512586
#>     Attrib V16    0.054812882764863104
#>     Attrib V17    0.11667227397093048
#>     Attrib V18    0.02818596186407818
#>     Attrib V19    0.004122167218694566
#>     Attrib V2    0.012949833679802673
#>     Attrib V20    -0.09154590561321646
#>     Attrib V21    -0.08220417470514671
#>     Attrib V22    -0.10146940972570141
#>     Attrib V23    -0.04744914581643098
#>     Attrib V24    -0.11565572325948391
#>     Attrib V25    -0.05477665294110436
#>     Attrib V26    -0.0011440805533375832
#>     Attrib V27    -0.09862452262865906
#>     Attrib V28    -0.052447808923174646
#>     Attrib V29    -0.06621716339277246
#>     Attrib V3    0.07206601649877217
#>     Attrib V30    -0.030422067688595
#>     Attrib V31    0.07811333790724388
#>     Attrib V32    -0.0041902772603798445
#>     Attrib V33    -0.10775060381550348
#>     Attrib V34    0.012577449969824581
#>     Attrib V35    0.06288132830427551
#>     Attrib V36    0.1366492777660597
#>     Attrib V37    0.08044063978957292
#>     Attrib V38    0.02342621210327932
#>     Attrib V39    -0.01930853805647093
#>     Attrib V4    0.051418360277033184
#>     Attrib V40    0.07778822513965547
#>     Attrib V41    0.12223212365006213
#>     Attrib V42    0.018750843943628547
#>     Attrib V43    0.08633309043561406
#>     Attrib V44    0.03881800582741991
#>     Attrib V45    -0.02998900457263435
#>     Attrib V46    0.03786435950367501
#>     Attrib V47    0.08331600666058463
#>     Attrib V48    0.035277487798810986
#>     Attrib V49    -0.0067916962825013225
#>     Attrib V5    0.06028900358264274
#>     Attrib V50    0.13714859735417206
#>     Attrib V51    0.05564589733781929
#>     Attrib V52    0.07737694075813716
#>     Attrib V53    0.007725869637005061
#>     Attrib V54    -0.019312287689888775
#>     Attrib V55    0.049071199510277275
#>     Attrib V56    0.11219015059342911
#>     Attrib V57    0.05780274158744385
#>     Attrib V58    0.04004641066608037
#>     Attrib V59    0.0483888807450978
#>     Attrib V6    0.1516926896508889
#>     Attrib V60    0.08944515089447362
#>     Attrib V7    0.0978177320772445
#>     Attrib V8    0.08700411621999345
#>     Attrib V9    0.09977498241814794
#> Sigmoid Node 25
#>     Inputs    Weights
#>     Threshold    0.8044434686473557
#>     Attrib V1    0.07823402900112025
#>     Attrib V10    1.0009783033196114
#>     Attrib V11    1.3566906067568492
#>     Attrib V12    1.7944971789278426
#>     Attrib V13    0.03094816177556187
#>     Attrib V14    -0.4986282266067985
#>     Attrib V15    -0.4780918233427486
#>     Attrib V16    -0.21278000136501418
#>     Attrib V17    -0.24176051723011485
#>     Attrib V18    0.03341335813326131
#>     Attrib V19    -0.6941171835784578
#>     Attrib V2    0.6623225178590503
#>     Attrib V20    -0.7090795713722212
#>     Attrib V21    -0.6410439601232631
#>     Attrib V22    -0.7583329997153276
#>     Attrib V23    -0.42585884129751916
#>     Attrib V24    0.504119224454885
#>     Attrib V25    0.5485768615136226
#>     Attrib V26    0.6626401213937884
#>     Attrib V27    1.4337501746746706
#>     Attrib V28    1.0395761968397161
#>     Attrib V29    0.44429270273478694
#>     Attrib V3    0.26337994556472366
#>     Attrib V30    0.5152261154802101
#>     Attrib V31    0.36109049050500086
#>     Attrib V32    0.8393140229970195
#>     Attrib V33    0.57800482140816
#>     Attrib V34    0.17292355094221865
#>     Attrib V35    -0.891094536666762
#>     Attrib V36    -2.096566997681875
#>     Attrib V37    -1.455844696842534
#>     Attrib V38    -0.9436197659710003
#>     Attrib V39    -0.18691398260692263
#>     Attrib V4    0.4496734193355637
#>     Attrib V40    0.6239161576442089
#>     Attrib V41    0.7062021585230585
#>     Attrib V42    0.4211652330844948
#>     Attrib V43    0.19290182153943886
#>     Attrib V44    -0.05666707951073345
#>     Attrib V45    0.1845654173700747
#>     Attrib V46    0.35410489505933535
#>     Attrib V47    0.11910327048918418
#>     Attrib V48    0.8858704588750327
#>     Attrib V49    0.6452423326873359
#>     Attrib V5    -0.395381125294726
#>     Attrib V50    -0.9430606503681752
#>     Attrib V51    1.3632368509042978
#>     Attrib V52    1.0057028540565138
#>     Attrib V53    1.1756921401898273
#>     Attrib V54    -0.01989554692697923
#>     Attrib V55    -0.01198755597166043
#>     Attrib V56    -0.5614280806135716
#>     Attrib V57    0.7947561372988112
#>     Attrib V58    0.07293768492189838
#>     Attrib V59    0.5951758434035128
#>     Attrib V6    0.1508873792135366
#>     Attrib V60    0.64752786656281
#>     Attrib V7    -0.7539300643796549
#>     Attrib V8    0.6830094624950156
#>     Attrib V9    0.6585184728557664
#> Sigmoid Node 26
#>     Inputs    Weights
#>     Threshold    -0.15421086425531372
#>     Attrib V1    -0.17842275014951658
#>     Attrib V10    -0.0887440970928111
#>     Attrib V11    -0.2825092274545182
#>     Attrib V12    -0.25789563328079074
#>     Attrib V13    0.22343072726274316
#>     Attrib V14    0.202550138928681
#>     Attrib V15    -0.051814311739431934
#>     Attrib V16    0.1364892467104552
#>     Attrib V17    0.17525819483531163
#>     Attrib V18    0.08020344241841647
#>     Attrib V19    0.11884593033812141
#>     Attrib V2    -0.054214486681921886
#>     Attrib V20    -0.26852095907715956
#>     Attrib V21    -0.18414381670902472
#>     Attrib V22    -0.15822550494238405
#>     Attrib V23    -0.08665065134468657
#>     Attrib V24    -0.13030605989395233
#>     Attrib V25    0.030802302573785
#>     Attrib V26    0.148002996961612
#>     Attrib V27    0.0018706680524102363
#>     Attrib V28    -0.06953540967394617
#>     Attrib V29    -0.24890505052650272
#>     Attrib V3    0.057465418111524204
#>     Attrib V30    -0.19987174944310948
#>     Attrib V31    0.37627510235959516
#>     Attrib V32    -0.2580324144193309
#>     Attrib V33    -0.3366571670559412
#>     Attrib V34    -0.0529630250958762
#>     Attrib V35    0.18777108821899866
#>     Attrib V36    0.3524703434168436
#>     Attrib V37    0.2908276779580199
#>     Attrib V38    -0.10039641212211697
#>     Attrib V39    -0.25858363864067185
#>     Attrib V4    -0.09864803185448769
#>     Attrib V40    -0.06652934718771956
#>     Attrib V41    0.07266159246084669
#>     Attrib V42    -0.10427325066089985
#>     Attrib V43    -0.12491542861243096
#>     Attrib V44    -0.14324297306466618
#>     Attrib V45    -0.20098493671933523
#>     Attrib V46    -0.10474094316149293
#>     Attrib V47    -0.06285962287908009
#>     Attrib V48    -0.06554212358559343
#>     Attrib V49    -0.10652158609545964
#>     Attrib V5    0.06717644314719579
#>     Attrib V50    0.43392045647478583
#>     Attrib V51    -0.04115020599763119
#>     Attrib V52    -0.10710453030063659
#>     Attrib V53    -0.192905291940633
#>     Attrib V54    -0.09578290123890314
#>     Attrib V55    0.11773586324968723
#>     Attrib V56    0.10317816135287027
#>     Attrib V57    -0.09570877584801767
#>     Attrib V58    -0.08947505629214185
#>     Attrib V59    -0.07984192309431523
#>     Attrib V6    0.22295286010019494
#>     Attrib V60    0.3184625548157769
#>     Attrib V7    0.30499226518381367
#>     Attrib V8    0.10018577486902235
#>     Attrib V9    -0.14764889010706006
#> Sigmoid Node 27
#>     Inputs    Weights
#>     Threshold    0.13670556470020762
#>     Attrib V1    0.33657511140690016
#>     Attrib V10    0.847570946743864
#>     Attrib V11    1.015714671323353
#>     Attrib V12    1.124621633157217
#>     Attrib V13    -0.06512867890113483
#>     Attrib V14    -0.34272235637470366
#>     Attrib V15    -0.306663756690298
#>     Attrib V16    -0.46545224163202736
#>     Attrib V17    -0.3701873866191062
#>     Attrib V18    -0.1511654332877628
#>     Attrib V19    -0.36059226159756624
#>     Attrib V2    0.30285892795328334
#>     Attrib V20    -0.0786847479734933
#>     Attrib V21    -0.10967768757398569
#>     Attrib V22    -0.21754030160702556
#>     Attrib V23    -0.2441541904007753
#>     Attrib V24    0.18091771675183468
#>     Attrib V25    0.3242621919521795
#>     Attrib V26    0.6060943783898993
#>     Attrib V27    1.0576876818182783
#>     Attrib V28    1.0126599933552891
#>     Attrib V29    0.8471969884699788
#>     Attrib V3    0.2344125582485676
#>     Attrib V30    0.6013889888264744
#>     Attrib V31    -0.5338268564376668
#>     Attrib V32    0.005584584592629996
#>     Attrib V33    0.1161209490817469
#>     Attrib V34    0.21976706246290645
#>     Attrib V35    0.024455340685726978
#>     Attrib V36    -0.5323152829591783
#>     Attrib V37    -0.2731468564895635
#>     Attrib V38    0.06922897644429313
#>     Attrib V39    0.3105991999552962
#>     Attrib V4    0.5161046653814244
#>     Attrib V40    0.15691387691525832
#>     Attrib V41    0.14023111539091554
#>     Attrib V42    0.1276228066653007
#>     Attrib V43    0.10531404428392863
#>     Attrib V44    0.2638000159861698
#>     Attrib V45    0.4157277654511623
#>     Attrib V46    0.22803871126356884
#>     Attrib V47    0.08352533928584087
#>     Attrib V48    0.41461457608738894
#>     Attrib V49    0.23756290871174485
#>     Attrib V5    -0.24141444238445844
#>     Attrib V50    -0.5775467808746312
#>     Attrib V51    0.5692461379172137
#>     Attrib V52    0.44666026417765153
#>     Attrib V53    0.6087586953631114
#>     Attrib V54    -0.045719632690367266
#>     Attrib V55    -0.08692410578784568
#>     Attrib V56    -0.24418102129028973
#>     Attrib V57    0.2830327842926496
#>     Attrib V58    -0.0631345291355432
#>     Attrib V59    0.1469151712034686
#>     Attrib V6    -0.1136550941686409
#>     Attrib V60    -2.2101096086261227E-4
#>     Attrib V7    -0.7420980247115805
#>     Attrib V8    0.03469605310741472
#>     Attrib V9    0.6101798166256973
#> Sigmoid Node 28
#>     Inputs    Weights
#>     Threshold    0.20369351775899516
#>     Attrib V1    -0.7317881837023529
#>     Attrib V10    -0.0468803848116733
#>     Attrib V11    -0.7620763238646691
#>     Attrib V12    -0.557584259137742
#>     Attrib V13    0.768130109796203
#>     Attrib V14    0.0238407456205651
#>     Attrib V15    -0.6891519713697806
#>     Attrib V16    0.01726276775870493
#>     Attrib V17    -0.12728199899490406
#>     Attrib V18    0.13849239011738176
#>     Attrib V19    -0.1566083968914666
#>     Attrib V2    -0.08958525320600758
#>     Attrib V20    -1.2085384398833203
#>     Attrib V21    -0.9667304090236499
#>     Attrib V22    -0.9214069679428524
#>     Attrib V23    -0.6940706994904254
#>     Attrib V24    -0.3864874333372671
#>     Attrib V25    0.11764561239567364
#>     Attrib V26    0.8022426938501395
#>     Attrib V27    0.5159048509377138
#>     Attrib V28    0.04528182785575192
#>     Attrib V29    -0.8028462887557165
#>     Attrib V3    0.3134484507432138
#>     Attrib V30    -0.5000537613358745
#>     Attrib V31    2.0024796192836534
#>     Attrib V32    0.16265189801815466
#>     Attrib V33    -0.5270495396498722
#>     Attrib V34    0.4247000722578564
#>     Attrib V35    0.5328391745276745
#>     Attrib V36    0.36634410914805554
#>     Attrib V37    0.4052955682512187
#>     Attrib V38    -0.3674451603633549
#>     Attrib V39    -0.911361804410815
#>     Attrib V4    -0.5246963121998411
#>     Attrib V40    0.0737939947946726
#>     Attrib V41    0.376134229552739
#>     Attrib V42    -0.785899038553549
#>     Attrib V43    -0.7759259031191073
#>     Attrib V44    -0.7684716244100808
#>     Attrib V45    -0.6475228123796245
#>     Attrib V46    -0.13418241823152274
#>     Attrib V47    -0.1673334600197894
#>     Attrib V48    -0.11182190808757751
#>     Attrib V49    -0.14810509482198417
#>     Attrib V5    -0.12230841672703238
#>     Attrib V50    1.2399482783901417
#>     Attrib V51    0.17225141753609058
#>     Attrib V52    0.0029082636349385942
#>     Attrib V53    -0.5462358898810807
#>     Attrib V54    -0.47816401559491445
#>     Attrib V55    0.12641797322147777
#>     Attrib V56    -0.10657164908357031
#>     Attrib V57    -0.5108493864088545
#>     Attrib V58    -0.5971239704599629
#>     Attrib V59    -0.38118645995715156
#>     Attrib V6    0.6113177425700725
#>     Attrib V60    0.9081376436477855
#>     Attrib V7    0.7689616115447376
#>     Attrib V8    0.08991478435726695
#>     Attrib V9    -0.38521163299634886
#> Sigmoid Node 29
#>     Inputs    Weights
#>     Threshold    0.09896600286948057
#>     Attrib V1    0.20061436198552418
#>     Attrib V10    0.1096165891525043
#>     Attrib V11    0.45500515466636837
#>     Attrib V12    0.46841036481788983
#>     Attrib V13    -0.28476063136054974
#>     Attrib V14    -0.08707551205834407
#>     Attrib V15    0.12148958524015187
#>     Attrib V16    -0.1488072029505221
#>     Attrib V17    -0.11175673483749986
#>     Attrib V18    -0.12840149877056423
#>     Attrib V19    -0.1424616434031246
#>     Attrib V2    0.025265228487932632
#>     Attrib V20    0.3676342965418048
#>     Attrib V21    0.2450062297903689
#>     Attrib V22    0.20120286046200608
#>     Attrib V23    0.08259434541735311
#>     Attrib V24    0.19162010897623225
#>     Attrib V25    0.07400425784231876
#>     Attrib V26    -0.18750318252008466
#>     Attrib V27    0.098338904448257
#>     Attrib V28    0.204589017335745
#>     Attrib V29    0.5062107057754718
#>     Attrib V3    -0.05857102396583824
#>     Attrib V30    0.30295791679079276
#>     Attrib V31    -0.7153170469756541
#>     Attrib V32    0.06966150975144983
#>     Attrib V33    0.2729611054361778
#>     Attrib V34    -0.06006235986386896
#>     Attrib V35    -0.16978183326691437
#>     Attrib V36    -0.3609794606390801
#>     Attrib V37    -0.28278690560495673
#>     Attrib V38    0.04801316308759821
#>     Attrib V39    0.32269966459555977
#>     Attrib V4    0.19872293325208404
#>     Attrib V40    0.03643034489038391
#>     Attrib V41    -0.06738698137893827
#>     Attrib V42    0.2533037371124365
#>     Attrib V43    0.2981443967863659
#>     Attrib V44    0.24524933856221723
#>     Attrib V45    0.358605416707242
#>     Attrib V46    0.07601910471546042
#>     Attrib V47    0.05008853288731708
#>     Attrib V48    0.12649844327019075
#>     Attrib V49    0.042292770308138015
#>     Attrib V5    -0.0945483064567826
#>     Attrib V50    -0.610117495246699
#>     Attrib V51    0.018111989295522702
#>     Attrib V52    0.1536642385235074
#>     Attrib V53    0.3019092943729876
#>     Attrib V54    0.1047924053141573
#>     Attrib V55    -0.1292179061365419
#>     Attrib V56    -0.06220356097718949
#>     Attrib V57    0.15522018831300896
#>     Attrib V58    0.07971126009069764
#>     Attrib V59    0.09953987602039124
#>     Attrib V6    -0.21119099967511065
#>     Attrib V60    -0.3020385059111911
#>     Attrib V7    -0.44041340357536113
#>     Attrib V8    -0.022068156766947847
#>     Attrib V9    0.22751520049738833
#> Sigmoid Node 30
#>     Inputs    Weights
#>     Threshold    -0.14729183662058692
#>     Attrib V1    0.056830238486889346
#>     Attrib V10    0.10504616035034521
#>     Attrib V11    0.03727499767443992
#>     Attrib V12    0.05556396787660617
#>     Attrib V13    0.13177555794979862
#>     Attrib V14    0.08772122827163796
#>     Attrib V15    0.05566264176728968
#>     Attrib V16    0.08089951139043343
#>     Attrib V17    0.11963825369892754
#>     Attrib V18    0.0489251368960611
#>     Attrib V19    -0.011882452235331327
#>     Attrib V2    0.04976113720349272
#>     Attrib V20    -0.10647551479536149
#>     Attrib V21    -0.04188983885752824
#>     Attrib V22    -0.059034057505247615
#>     Attrib V23    -0.06976095943082003
#>     Attrib V24    -0.11074611164518255
#>     Attrib V25    -0.00937064390084194
#>     Attrib V26    0.012713054840302107
#>     Attrib V27    -0.06804809564543426
#>     Attrib V28    -0.053595546700441116
#>     Attrib V29    -0.0934178594981751
#>     Attrib V3    0.059319804422585325
#>     Attrib V30    0.0033366364821845493
#>     Attrib V31    0.1473708499496122
#>     Attrib V32    -0.06534498761392785
#>     Attrib V33    -0.0971181778988194
#>     Attrib V34    -0.007472143099092849
#>     Attrib V35    0.08824554383166988
#>     Attrib V36    0.091431936156009
#>     Attrib V37    0.13975091568012274
#>     Attrib V38    -0.01325193592705313
#>     Attrib V39    0.04740207786394227
#>     Attrib V4    0.04428579343062299
#>     Attrib V40    0.06937441869912196
#>     Attrib V41    0.10331345605900072
#>     Attrib V42    0.0931387042636643
#>     Attrib V43    0.034163381698892686
#>     Attrib V44    0.02742317798088215
#>     Attrib V45    0.02465504130131852
#>     Attrib V46    0.025389305918676847
#>     Attrib V47    0.019975099369424737
#>     Attrib V48    0.06144743346567742
#>     Attrib V49    -0.0013332279151902489
#>     Attrib V5    0.05083020240610039
#>     Attrib V50    0.07122728273290964
#>     Attrib V51    -0.006671830529135559
#>     Attrib V52    0.014389993914172053
#>     Attrib V53    0.04085390585371044
#>     Attrib V54    0.005486971049694587
#>     Attrib V55    0.02193613538097147
#>     Attrib V56    0.1229786128957798
#>     Attrib V57    -0.004817383843259923
#>     Attrib V58    0.06384626236942453
#>     Attrib V59    0.08427400998153371
#>     Attrib V6    0.12543257266610633
#>     Attrib V60    0.12323105638883974
#>     Attrib V7    0.07479351520819884
#>     Attrib V8    0.06116385507418667
#>     Attrib V9    0.04580914769814881
#> Sigmoid Node 31
#>     Inputs    Weights
#>     Threshold    -0.09931985945836085
#>     Attrib V1    0.18865723159343378
#>     Attrib V10    -8.41336920803423E-4
#>     Attrib V11    0.17434565452303563
#>     Attrib V12    0.08999053418880217
#>     Attrib V13    -0.07168284863601697
#>     Attrib V14    0.07623839940786906
#>     Attrib V15    0.18578469253550178
#>     Attrib V16    0.062233723307207396
#>     Attrib V17    0.08321568874313895
#>     Attrib V18    0.038111905296225324
#>     Attrib V19    0.02584524721530962
#>     Attrib V2    0.07764359572170487
#>     Attrib V20    0.2646330596823558
#>     Attrib V21    0.11311257543054709
#>     Attrib V22    0.11081539586632914
#>     Attrib V23    0.06338766029097342
#>     Attrib V24    0.04601436992711123
#>     Attrib V25    -0.09212085774578531
#>     Attrib V26    -0.16767439223524164
#>     Attrib V27    -0.14310053874481912
#>     Attrib V28    -0.12586138034184194
#>     Attrib V29    0.014873272541307856
#>     Attrib V3    -0.06003172057516293
#>     Attrib V30    0.008649065214623618
#>     Attrib V31    -0.32902088881054414
#>     Attrib V32    -0.025597339037479877
#>     Attrib V33    0.11360042163732836
#>     Attrib V34    -0.01546185024638271
#>     Attrib V35    -0.03259304622384015
#>     Attrib V36    -0.13011489806762735
#>     Attrib V37    -0.12627008239152732
#>     Attrib V38    0.03760950749002949
#>     Attrib V39    0.09414853952671394
#>     Attrib V4    0.1072727690220334
#>     Attrib V40    -0.015410016689743265
#>     Attrib V41    -0.09464547016100079
#>     Attrib V42    0.1005962676202437
#>     Attrib V43    0.1509252398819917
#>     Attrib V44    0.17654226227175912
#>     Attrib V45    0.12052533703040656
#>     Attrib V46    0.016704186130066585
#>     Attrib V47    0.01654228450292574
#>     Attrib V48    0.0645055107007801
#>     Attrib V49    0.03404647314035205
#>     Attrib V5    0.019058163363272068
#>     Attrib V50    -0.18494232140463288
#>     Attrib V51    -0.10476245535243736
#>     Attrib V52    0.05701045108757394
#>     Attrib V53    0.1909830111399562
#>     Attrib V54    0.20073422080156933
#>     Attrib V55    0.06481207605808102
#>     Attrib V56    0.017149911019263994
#>     Attrib V57    0.16525456319180298
#>     Attrib V58    0.10856906535267445
#>     Attrib V59    0.12502219644872528
#>     Attrib V6    -0.061004909767071805
#>     Attrib V60    -0.10090879267839259
#>     Attrib V7    -0.09807500866892369
#>     Attrib V8    0.01837447255449976
#>     Attrib V9    0.13106348197487008
#> Sigmoid Node 32
#>     Inputs    Weights
#>     Threshold    -0.11276900810053964
#>     Attrib V1    0.15877687022756531
#>     Attrib V10    -0.004011209592666823
#>     Attrib V11    0.13501573124300248
#>     Attrib V12    0.1215941748421274
#>     Attrib V13    -0.06812441235732394
#>     Attrib V14    0.09197650689578606
#>     Attrib V15    0.11936423404546465
#>     Attrib V16    0.06523651994647993
#>     Attrib V17    0.00783006618724821
#>     Attrib V18    0.0577626318211535
#>     Attrib V19    -0.03762697594409963
#>     Attrib V2    0.015620529310003047
#>     Attrib V20    0.12440544273219623
#>     Attrib V21    0.0726109741681189
#>     Attrib V22    -0.01594916557710893
#>     Attrib V23    -0.0023848210074725092
#>     Attrib V24    -0.03177558123300047
#>     Attrib V25    -0.08907942007370229
#>     Attrib V26    -0.1180869292994366
#>     Attrib V27    -0.04036509934572978
#>     Attrib V28    0.017793354950686055
#>     Attrib V29    0.050309746015052635
#>     Attrib V3    0.048452954599765195
#>     Attrib V30    0.07097236105324653
#>     Attrib V31    -0.23327093384687458
#>     Attrib V32    -0.024143560001941403
#>     Attrib V33    0.07368487912538044
#>     Attrib V34    0.013830561036500506
#>     Attrib V35    9.285910083299954E-4
#>     Attrib V36    -0.007171640521775424
#>     Attrib V37    -0.06723354745892687
#>     Attrib V38    -0.027605135444693684
#>     Attrib V39    0.09962997942436229
#>     Attrib V4    0.04914664799367112
#>     Attrib V40    -0.010433470642360753
#>     Attrib V41    -0.05320624470043161
#>     Attrib V42    0.11118081053510284
#>     Attrib V43    0.05419834107303083
#>     Attrib V44    0.13744622780572918
#>     Attrib V45    0.14736981124322385
#>     Attrib V46    0.03225123387357502
#>     Attrib V47    0.014076658080427946
#>     Attrib V48    0.02790166430365719
#>     Attrib V49    0.07439732270184486
#>     Attrib V5    0.03642732532585104
#>     Attrib V50    -0.11666540458672124
#>     Attrib V51    -0.04214432275587054
#>     Attrib V52    0.08394788625042303
#>     Attrib V53    0.1361689366747615
#>     Attrib V54    0.05573846931174633
#>     Attrib V55    0.022543413636858915
#>     Attrib V56    0.0497497086334922
#>     Attrib V57    0.12008465775670762
#>     Attrib V58    0.15071004230027393
#>     Attrib V59    0.08223971460450934
#>     Attrib V6    0.010050634588716134
#>     Attrib V60    -0.056134842044539085
#>     Attrib V7    -0.0539560919585328
#>     Attrib V8    0.05629832937505918
#>     Attrib V9    0.1225290487586768
#> Class M
#>     Input
#>     Node 0
#> Class R
#>     Input
#>     Node 1
#> 


# Make predictions for the test rows
predictions = learner$predict(task, row_ids = ids$test)

# Score the predictions
predictions$score()
#> classif.ce 
#>   0.173913 
```
