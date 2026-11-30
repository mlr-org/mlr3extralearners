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
#>     Threshold    -0.45886393040983076
#>     Node 2    1.9328043204948044
#>     Node 3    1.2469666512305424
#>     Node 4    0.8157111800761274
#>     Node 5    -2.491980797387508
#>     Node 6    2.0918978693990486
#>     Node 7    3.0048058014086174
#>     Node 8    2.0517007627167674
#>     Node 9    3.0151751592018297
#>     Node 10    -2.9558086869319102
#>     Node 11    1.1303880996017648
#>     Node 12    2.113433116486517
#>     Node 13    0.8881918296429437
#>     Node 14    2.205485456519781
#>     Node 15    -2.656212252369272
#>     Node 16    0.010943541838001978
#>     Node 17    0.12313019348333153
#>     Node 18    0.17282488855600675
#>     Node 19    1.945114949262147
#>     Node 20    1.445394560963502
#>     Node 21    -1.9250409874219354
#>     Node 22    0.8608217252837761
#>     Node 23    1.7980495090629707
#>     Node 24    -1.6684182516808257
#>     Node 25    3.534511578074508
#>     Node 26    -0.4389088355221598
#>     Node 27    2.415100377855245
#>     Node 28    -2.8953453203062547
#>     Node 29    1.092011640768051
#>     Node 30    -0.30042859617127177
#>     Node 31    1.0603813061630862
#>     Node 32    0.5716850758706217
#> Sigmoid Node 1
#>     Inputs    Weights
#>     Threshold    0.486598070149425
#>     Node 2    -1.9783193277139028
#>     Node 3    -1.2281433191544942
#>     Node 4    -0.7800705682551297
#>     Node 5    2.504505585283735
#>     Node 6    -2.059242251727869
#>     Node 7    -3.0149013359570467
#>     Node 8    -2.092491631473724
#>     Node 9    -3.0245122934444604
#>     Node 10    2.899620035770903
#>     Node 11    -1.0990888065448534
#>     Node 12    -2.1837635984677104
#>     Node 13    -0.8364598234736754
#>     Node 14    -2.129261773478998
#>     Node 15    2.648967736832089
#>     Node 16    -0.028984951514280342
#>     Node 17    -0.09238462309816017
#>     Node 18    -0.1351783761858673
#>     Node 19    -1.9328787452817071
#>     Node 20    -1.4385669382532094
#>     Node 21    1.981484756071774
#>     Node 22    -0.9136909241324379
#>     Node 23    -1.8365142044697689
#>     Node 24    1.6561963118355691
#>     Node 25    -3.533344782546414
#>     Node 26    0.355678054276746
#>     Node 27    -2.4442836704606496
#>     Node 28    2.8698455812199026
#>     Node 29    -1.1264098496063257
#>     Node 30    0.37480973137192186
#>     Node 31    -1.0042308714099992
#>     Node 32    -0.5923791994732401
#> Sigmoid Node 2
#>     Inputs    Weights
#>     Threshold    0.0025522104835445265
#>     Attrib V1    0.395892644872914
#>     Attrib V10    -0.21435641151557985
#>     Attrib V11    -0.14508839669178655
#>     Attrib V12    -0.14891316034626906
#>     Attrib V13    -0.4560636239181829
#>     Attrib V14    0.09537673709445345
#>     Attrib V15    0.27527960141979657
#>     Attrib V16    0.15156883348250375
#>     Attrib V17    0.2777733719952594
#>     Attrib V18    0.16920106866421694
#>     Attrib V19    -0.0749496203328699
#>     Attrib V2    -0.24177613579274365
#>     Attrib V20    0.6169001130415234
#>     Attrib V21    0.6765760521949987
#>     Attrib V22    0.3388292006037367
#>     Attrib V23    0.37593573784488765
#>     Attrib V24    0.33134803913486716
#>     Attrib V25    -0.3618304124869279
#>     Attrib V26    -1.0116588444041295
#>     Attrib V27    -0.8793231348235616
#>     Attrib V28    -0.43120514449703257
#>     Attrib V29    -0.28430063777236625
#>     Attrib V3    0.18169298495058744
#>     Attrib V30    -0.06084378051062338
#>     Attrib V31    -1.6423894357886206
#>     Attrib V32    -0.2865303592819376
#>     Attrib V33    0.511097794107008
#>     Attrib V34    0.028226289137697123
#>     Attrib V35    -0.06544401747006857
#>     Attrib V36    -0.375252844723664
#>     Attrib V37    -0.8142509500564146
#>     Attrib V38    -0.23202762008996367
#>     Attrib V39    0.04813288731355208
#>     Attrib V4    0.24701725549941125
#>     Attrib V40    0.11100339003121197
#>     Attrib V41    -0.013265651931744225
#>     Attrib V42    0.2136626399356525
#>     Attrib V43    0.21965818888643857
#>     Attrib V44    0.22748785714762038
#>     Attrib V45    0.2746187459021352
#>     Attrib V46    0.17268626651551638
#>     Attrib V47    -0.20701311487469035
#>     Attrib V48    0.2851500890566605
#>     Attrib V49    0.2463777274576846
#>     Attrib V5    0.1121826531204775
#>     Attrib V50    -0.5805972912533397
#>     Attrib V51    -0.2085903055829533
#>     Attrib V52    0.013711571143041968
#>     Attrib V53    0.36885605024392626
#>     Attrib V54    0.7262416520267525
#>     Attrib V55    -0.21636071010171062
#>     Attrib V56    0.2165646860412864
#>     Attrib V57    0.17910143378468216
#>     Attrib V58    0.7503252270932329
#>     Attrib V59    0.9988278176516598
#>     Attrib V6    -0.2711783650867891
#>     Attrib V60    0.6962024736540617
#>     Attrib V7    -0.08421991250040226
#>     Attrib V8    0.21755226529909805
#>     Attrib V9    0.489925686210354
#> Sigmoid Node 3
#>     Inputs    Weights
#>     Threshold    0.0483969520920439
#>     Attrib V1    0.29056414224691546
#>     Attrib V10    -0.14179764686181287
#>     Attrib V11    -0.094991946591418
#>     Attrib V12    -0.03542868404783828
#>     Attrib V13    -0.3241471028658014
#>     Attrib V14    0.012340133710826293
#>     Attrib V15    0.19113981249114897
#>     Attrib V16    0.05362130161235801
#>     Attrib V17    0.17433946876759482
#>     Attrib V18    0.055239963434527375
#>     Attrib V19    -0.01875226133297337
#>     Attrib V2    -0.13867540225966413
#>     Attrib V20    0.3592921962869938
#>     Attrib V21    0.32049023210321387
#>     Attrib V22    0.15861980520590246
#>     Attrib V23    0.15822934749856557
#>     Attrib V24    0.18560132154869838
#>     Attrib V25    -0.21227050093093022
#>     Attrib V26    -0.6205252093055775
#>     Attrib V27    -0.5842881424239306
#>     Attrib V28    -0.4306874465381229
#>     Attrib V29    -0.3942974216725585
#>     Attrib V3    0.09112800135927429
#>     Attrib V30    -0.09237854827344194
#>     Attrib V31    -1.009746598947674
#>     Attrib V32    -0.1050407252609583
#>     Attrib V33    0.38721444446194603
#>     Attrib V34    0.03341976698408761
#>     Attrib V35    -0.008035675954466751
#>     Attrib V36    -0.2560900944556975
#>     Attrib V37    -0.5477614420210124
#>     Attrib V38    -0.1975618123049717
#>     Attrib V39    0.08052132230052074
#>     Attrib V4    0.1806018135607983
#>     Attrib V40    0.06267565680514957
#>     Attrib V41    -0.07087427435366228
#>     Attrib V42    0.021130048651868585
#>     Attrib V43    0.09600276933922505
#>     Attrib V44    0.1321481303269627
#>     Attrib V45    0.15898483775851546
#>     Attrib V46    0.07426167383870577
#>     Attrib V47    -0.1327206618774027
#>     Attrib V48    0.20953936255275404
#>     Attrib V49    0.16778430295916655
#>     Attrib V5    0.08180145335011997
#>     Attrib V50    -0.3546147360525558
#>     Attrib V51    -0.09640759761180978
#>     Attrib V52    0.076246816871013
#>     Attrib V53    0.19843590148175608
#>     Attrib V54    0.5899143720713421
#>     Attrib V55    -0.02498577209597892
#>     Attrib V56    0.1591080875828587
#>     Attrib V57    0.2250989378117774
#>     Attrib V58    0.5415093510826664
#>     Attrib V59    0.6892787159677761
#>     Attrib V6    -0.18586897666671964
#>     Attrib V60    0.4696995751952415
#>     Attrib V7    -0.15843653911991643
#>     Attrib V8    0.030842438022151256
#>     Attrib V9    0.27181334817228164
#> Sigmoid Node 4
#>     Inputs    Weights
#>     Threshold    0.0073156117901900805
#>     Attrib V1    0.12892910008879202
#>     Attrib V10    0.14628434785457806
#>     Attrib V11    0.0881630811311274
#>     Attrib V12    0.053645889483389046
#>     Attrib V13    -0.16840327447882994
#>     Attrib V14    -0.024560304137110228
#>     Attrib V15    -0.03797097803420218
#>     Attrib V16    -0.08175527576789995
#>     Attrib V17    -0.051558209952454644
#>     Attrib V18    -0.20086792165836737
#>     Attrib V19    -0.3540475666365054
#>     Attrib V2    -0.10282812218693252
#>     Attrib V20    -0.16231303104555173
#>     Attrib V21    -0.17434790120713542
#>     Attrib V22    -0.39375381167893553
#>     Attrib V23    -0.3877894307393941
#>     Attrib V24    -0.19881608334720183
#>     Attrib V25    -0.2163495667591598
#>     Attrib V26    -0.08431600429485077
#>     Attrib V27    0.017113621697567978
#>     Attrib V28    0.16827376511965303
#>     Attrib V29    0.09595475799957287
#>     Attrib V3    0.023167427279795073
#>     Attrib V30    0.16780358061402367
#>     Attrib V31    -0.2393398507009346
#>     Attrib V32    0.1724447481066254
#>     Attrib V33    0.25526099653201884
#>     Attrib V34    0.06424333863556303
#>     Attrib V35    0.043924031777189884
#>     Attrib V36    -0.04012152862034402
#>     Attrib V37    -0.10106049371530801
#>     Attrib V38    -0.022570195692396215
#>     Attrib V39    0.11237319400560622
#>     Attrib V4    0.11689900291681986
#>     Attrib V40    0.020646466113071825
#>     Attrib V41    -0.08521151810645491
#>     Attrib V42    -0.17784924435333366
#>     Attrib V43    -0.11927750094591555
#>     Attrib V44    0.06585099616199828
#>     Attrib V45    0.25022894910742055
#>     Attrib V46    0.08023938111296584
#>     Attrib V47    -0.08828250547851936
#>     Attrib V48    0.42063165356355603
#>     Attrib V49    0.31211916614539875
#>     Attrib V5    0.07304093201533965
#>     Attrib V50    -0.07979010537471577
#>     Attrib V51    0.18896483431440428
#>     Attrib V52    0.2193610175738911
#>     Attrib V53    0.15420398505845437
#>     Attrib V54    0.1309794548694329
#>     Attrib V55    -0.02701137084583249
#>     Attrib V56    -0.0793237098402896
#>     Attrib V57    0.23359135145532492
#>     Attrib V58    0.14936448171630437
#>     Attrib V59    0.2614596887248969
#>     Attrib V6    -0.08301791649541523
#>     Attrib V60    0.22197945282987686
#>     Attrib V7    -0.10414490083542187
#>     Attrib V8    -0.10157715194602011
#>     Attrib V9    0.30780473545138465
#> Sigmoid Node 5
#>     Inputs    Weights
#>     Threshold    -0.4652842394585703
#>     Attrib V1    0.09056603101348419
#>     Attrib V10    -0.3205852322806772
#>     Attrib V11    -0.4763836532479711
#>     Attrib V12    -0.7689510149775632
#>     Attrib V13    0.18842736427753007
#>     Attrib V14    0.3483927804646004
#>     Attrib V15    0.4172619274165015
#>     Attrib V16    0.44482437519627777
#>     Attrib V17    0.48991857175349063
#>     Attrib V18    0.7467894669637409
#>     Attrib V19    0.3528275337031911
#>     Attrib V2    0.47124468258060886
#>     Attrib V20    -0.6978576856665787
#>     Attrib V21    -0.24813160359076006
#>     Attrib V22    -0.07126547274941497
#>     Attrib V23    -0.331523452573815
#>     Attrib V24    -0.6008987106883013
#>     Attrib V25    0.23727008508106015
#>     Attrib V26    0.3037665462454134
#>     Attrib V27    -0.14982231323224202
#>     Attrib V28    -0.5426697881979361
#>     Attrib V29    0.01613029167232434
#>     Attrib V3    0.10259640116992122
#>     Attrib V30    0.14421386241040998
#>     Attrib V31    2.1765175566248884
#>     Attrib V32    0.09788810078628005
#>     Attrib V33    -0.40863390729007776
#>     Attrib V34    0.009243437834504558
#>     Attrib V35    0.20846286018724597
#>     Attrib V36    0.7928703590842008
#>     Attrib V37    0.9825228679292519
#>     Attrib V38    0.01110198105102505
#>     Attrib V39    -0.5664315108376964
#>     Attrib V4    0.07922989843611693
#>     Attrib V40    -0.37079857043840175
#>     Attrib V41    0.06846341229038623
#>     Attrib V42    0.37764424620673903
#>     Attrib V43    0.06084242445687745
#>     Attrib V44    -0.10259171950554365
#>     Attrib V45    -0.5859718500743305
#>     Attrib V46    -0.609431070756079
#>     Attrib V47    0.005558175127463119
#>     Attrib V48    -1.1389285221847247
#>     Attrib V49    -0.8857036173316988
#>     Attrib V5    -0.027142187820027665
#>     Attrib V50    1.3088194466771164
#>     Attrib V51    0.16675393501810074
#>     Attrib V52    -0.5642481240692773
#>     Attrib V53    -0.8451626395138856
#>     Attrib V54    -0.6137176747764561
#>     Attrib V55    0.7281465134312771
#>     Attrib V56    0.22130436797244704
#>     Attrib V57    0.38376333804288665
#>     Attrib V58    -0.5757633505497789
#>     Attrib V59    -0.49152279711638325
#>     Attrib V6    0.4658294277392468
#>     Attrib V60    -0.045173014969698
#>     Attrib V7    0.7020802807693381
#>     Attrib V8    0.3928072359595636
#>     Attrib V9    -1.1140356321367038
#> Sigmoid Node 6
#>     Inputs    Weights
#>     Threshold    0.07600772939299863
#>     Attrib V1    0.4585597060961707
#>     Attrib V10    -0.35168953291612204
#>     Attrib V11    -0.2159520790894584
#>     Attrib V12    -0.1724236922920504
#>     Attrib V13    -0.5087693123364395
#>     Attrib V14    0.10085459969083241
#>     Attrib V15    0.37456228394218505
#>     Attrib V16    0.2505766789193714
#>     Attrib V17    0.25013383551145474
#>     Attrib V18    0.15990757655298984
#>     Attrib V19    -0.09470239373658046
#>     Attrib V2    -0.1920423317696386
#>     Attrib V20    0.5980733229674959
#>     Attrib V21    0.6531279760118461
#>     Attrib V22    0.2997467143748104
#>     Attrib V23    0.3137356226626319
#>     Attrib V24    0.2975126300414629
#>     Attrib V25    -0.380621025517462
#>     Attrib V26    -1.0899932283347493
#>     Attrib V27    -0.9045822954705911
#>     Attrib V28    -0.5831285225973896
#>     Attrib V29    -0.3674460950250697
#>     Attrib V3    0.1975613665202521
#>     Attrib V30    -0.1484575482915727
#>     Attrib V31    -1.6109891545930344
#>     Attrib V32    -0.3573242142613715
#>     Attrib V33    0.48880137586963923
#>     Attrib V34    0.016777995701472107
#>     Attrib V35    -0.03316170987826331
#>     Attrib V36    -0.41845760255663805
#>     Attrib V37    -0.7724342384434321
#>     Attrib V38    -0.23737716774900047
#>     Attrib V39    0.050125181928417584
#>     Attrib V4    0.2731530808543654
#>     Attrib V40    0.08060454192971975
#>     Attrib V41    -0.03051547411261431
#>     Attrib V42    0.17239725745032636
#>     Attrib V43    0.17069057186048922
#>     Attrib V44    0.15549573973943814
#>     Attrib V45    0.26965841222050096
#>     Attrib V46    0.19031672909621583
#>     Attrib V47    -0.21513619844228574
#>     Attrib V48    0.1951535141308377
#>     Attrib V49    0.1998763784873096
#>     Attrib V5    0.07500441625063192
#>     Attrib V50    -0.49445824834890395
#>     Attrib V51    -0.25818941872970175
#>     Attrib V52    -0.058483621445432045
#>     Attrib V53    0.4453787977599193
#>     Attrib V54    0.7880062439940634
#>     Attrib V55    -0.19813543051056784
#>     Attrib V56    0.2948105642625384
#>     Attrib V57    0.2844579119830158
#>     Attrib V58    0.8473029161944945
#>     Attrib V59    1.0445737314956556
#>     Attrib V6    -0.1821929951219493
#>     Attrib V60    0.7627405732217233
#>     Attrib V7    -0.03688865030012167
#>     Attrib V8    0.20442664073881692
#>     Attrib V9    0.4566649187507228
#> Sigmoid Node 7
#>     Inputs    Weights
#>     Threshold    0.029546562320097863
#>     Attrib V1    -0.5279783238745744
#>     Attrib V10    0.9018305947919331
#>     Attrib V11    0.8117255597940339
#>     Attrib V12    1.084694958864212
#>     Attrib V13    0.42849274195226983
#>     Attrib V14    -0.1894282240628729
#>     Attrib V15    -0.8198852003527345
#>     Attrib V16    -0.1235665111171326
#>     Attrib V17    0.040658609675376566
#>     Attrib V18    -0.07871819851452218
#>     Attrib V19    -0.09262381848094392
#>     Attrib V2    -0.11056163358726667
#>     Attrib V20    0.11267294905861681
#>     Attrib V21    0.2971033170643357
#>     Attrib V22    0.4529129768929655
#>     Attrib V23    0.5459534483661366
#>     Attrib V24    0.2760486065755948
#>     Attrib V25    0.021296706557291375
#>     Attrib V26    0.5490319987022163
#>     Attrib V27    0.8698125562604774
#>     Attrib V28    1.8627092599134591
#>     Attrib V29    1.3756960249646453
#>     Attrib V3    -0.04298715146650335
#>     Attrib V30    0.8523299599074277
#>     Attrib V31    -0.7600328050713925
#>     Attrib V32    0.40779525753734736
#>     Attrib V33    0.001465101944999356
#>     Attrib V34    -0.4782395493560237
#>     Attrib V35    -0.39296799417393224
#>     Attrib V36    -0.2436707396013066
#>     Attrib V37    -0.3493029862982963
#>     Attrib V38    -0.32458519370137406
#>     Attrib V39    0.11489664713457978
#>     Attrib V4    0.4390121763090167
#>     Attrib V40    0.192098886099993
#>     Attrib V41    0.6090248239479231
#>     Attrib V42    -0.30591670091639467
#>     Attrib V43    -0.3071633168152489
#>     Attrib V44    0.1713717929761605
#>     Attrib V45    0.406754454541044
#>     Attrib V46    0.4385416132166386
#>     Attrib V47    0.20201131236560294
#>     Attrib V48    1.1518696372119193
#>     Attrib V49    0.900086935754542
#>     Attrib V5    0.2881876837384228
#>     Attrib V50    -0.7686892276373559
#>     Attrib V51    0.7845629074205109
#>     Attrib V52    0.9593058438194917
#>     Attrib V53    0.36359566208595945
#>     Attrib V54    -0.33066719858324756
#>     Attrib V55    -0.557745591593385
#>     Attrib V56    -0.3028848764665962
#>     Attrib V57    -0.277499167075521
#>     Attrib V58    -0.06199688905045084
#>     Attrib V59    0.14874543104758275
#>     Attrib V6    0.3410995001314332
#>     Attrib V60    0.21399192833413283
#>     Attrib V7    -0.2697951031668014
#>     Attrib V8    -0.013050878695862586
#>     Attrib V9    1.2886578788207448
#> Sigmoid Node 8
#>     Inputs    Weights
#>     Threshold    0.29806327665445664
#>     Attrib V1    0.18868964711130942
#>     Attrib V10    0.43104830282366546
#>     Attrib V11    0.3354249753667812
#>     Attrib V12    0.3852490768713912
#>     Attrib V13    -0.09247995112761594
#>     Attrib V14    -0.10515317766319045
#>     Attrib V15    -0.22546571234566623
#>     Attrib V16    -0.12189899270809935
#>     Attrib V17    -0.2750799601344261
#>     Attrib V18    -0.5842743032666136
#>     Attrib V19    -0.7446495369313414
#>     Attrib V2    -0.04088867158486697
#>     Attrib V20    -0.4603265455800766
#>     Attrib V21    -0.4532670637906909
#>     Attrib V22    -0.7413733473415826
#>     Attrib V23    -0.8712407394028124
#>     Attrib V24    -0.38647168285672434
#>     Attrib V25    -0.38844533966259703
#>     Attrib V26    0.09671992167137407
#>     Attrib V27    0.4637680433284927
#>     Attrib V28    0.56903782441397
#>     Attrib V29    0.2955370213385767
#>     Attrib V3    -0.039428280796638314
#>     Attrib V30    0.24717244388881984
#>     Attrib V31    -0.37579979874552566
#>     Attrib V32    0.4338169983755217
#>     Attrib V33    0.37466645065283855
#>     Attrib V34    -0.04119446433602079
#>     Attrib V35    -0.2082349271311864
#>     Attrib V36    -0.24766187253528454
#>     Attrib V37    -0.301890062652347
#>     Attrib V38    -0.12393731650633835
#>     Attrib V39    0.10367266215720689
#>     Attrib V4    0.20900708926781664
#>     Attrib V40    -0.007432873073650164
#>     Attrib V41    -0.09071243678127264
#>     Attrib V42    -0.6447187828034058
#>     Attrib V43    -0.45839776976830676
#>     Attrib V44    -0.21921456494074618
#>     Attrib V45    0.12158910230548495
#>     Attrib V46    0.16785407468088145
#>     Attrib V47    -0.02069311072224872
#>     Attrib V48    1.0097443422023324
#>     Attrib V49    0.6346376934396828
#>     Attrib V5    0.013108827438725403
#>     Attrib V50    -0.2558654220968494
#>     Attrib V51    0.449121779970653
#>     Attrib V52    0.5234940521932244
#>     Attrib V53    0.2544760228279696
#>     Attrib V54    0.1344037562539228
#>     Attrib V55    -0.10197008054274852
#>     Attrib V56    -0.27328063409322034
#>     Attrib V57    0.40170188446451005
#>     Attrib V58    0.11701591895100895
#>     Attrib V59    0.39806250790537795
#>     Attrib V6    0.024109157114115404
#>     Attrib V60    0.46115511817262594
#>     Attrib V7    -0.18443790583094505
#>     Attrib V8    -0.35290247430238403
#>     Attrib V9    0.4923535852197669
#> Sigmoid Node 9
#>     Inputs    Weights
#>     Threshold    -0.14448237002624476
#>     Attrib V1    -0.34972358253337543
#>     Attrib V10    0.728467690683401
#>     Attrib V11    0.7385026933303387
#>     Attrib V12    1.182189491903514
#>     Attrib V13    0.3719175543849164
#>     Attrib V14    -0.32090032597845464
#>     Attrib V15    -0.9468449960957321
#>     Attrib V16    -0.30274646699372915
#>     Attrib V17    -0.09577189668450048
#>     Attrib V18    -0.27216855030671017
#>     Attrib V19    -0.42188762108815697
#>     Attrib V2    0.06452738152338659
#>     Attrib V20    -0.22581212213285462
#>     Attrib V21    -0.012977618097286252
#>     Attrib V22    0.2221619982550887
#>     Attrib V23    0.3742707096999971
#>     Attrib V24    0.45242059409095686
#>     Attrib V25    0.3659541319174177
#>     Attrib V26    1.0371344373809432
#>     Attrib V27    1.097838862312351
#>     Attrib V28    1.4498936581787965
#>     Attrib V29    0.8384996926877539
#>     Attrib V3    -0.026739458074647414
#>     Attrib V30    0.46834269792559363
#>     Attrib V31    -0.6641529459201454
#>     Attrib V32    0.5460638504729883
#>     Attrib V33    0.1935743481005981
#>     Attrib V34    -0.18186114446727578
#>     Attrib V35    -0.24498344988085421
#>     Attrib V36    -0.09119816957431713
#>     Attrib V37    -0.2953405506935185
#>     Attrib V38    -0.24726424812149553
#>     Attrib V39    0.2865282962237559
#>     Attrib V4    0.4056803777419115
#>     Attrib V40    0.23352326917833585
#>     Attrib V41    0.4696585280264721
#>     Attrib V42    -0.49665600195454235
#>     Attrib V43    -0.18463050470071443
#>     Attrib V44    0.05013152874672841
#>     Attrib V45    0.24328322656045295
#>     Attrib V46    0.43462592248781035
#>     Attrib V47    0.205169897924346
#>     Attrib V48    1.2869469678228955
#>     Attrib V49    1.0454503705270193
#>     Attrib V5    0.3114943221055526
#>     Attrib V50    -0.6119286624960463
#>     Attrib V51    1.01213758554156
#>     Attrib V52    0.9625943639310943
#>     Attrib V53    0.5777391570927557
#>     Attrib V54    -0.0835206732796112
#>     Attrib V55    -0.35389619597821054
#>     Attrib V56    -0.2610346763648229
#>     Attrib V57    -0.38215342873661484
#>     Attrib V58    -0.09767460276686615
#>     Attrib V59    0.3096519038454001
#>     Attrib V6    0.30139522823436354
#>     Attrib V60    0.3125244940151255
#>     Attrib V7    -0.450797462602917
#>     Attrib V8    -0.42238135433273055
#>     Attrib V9    0.9320411612075618
#> Sigmoid Node 10
#>     Inputs    Weights
#>     Threshold    -0.06260815051650698
#>     Attrib V1    0.8832470617745206
#>     Attrib V10    -0.9506283930588134
#>     Attrib V11    -0.7888959458935367
#>     Attrib V12    -1.0155862978764774
#>     Attrib V13    -0.06861632550218448
#>     Attrib V14    0.5353092700289053
#>     Attrib V15    0.8147245347190856
#>     Attrib V16    0.23578555114345556
#>     Attrib V17    -0.26669681923428534
#>     Attrib V18    0.12483583449283854
#>     Attrib V19    0.4245519625645869
#>     Attrib V2    0.5851198255249216
#>     Attrib V20    -0.029059690397280482
#>     Attrib V21    0.03372093994825391
#>     Attrib V22    -0.38358710804300156
#>     Attrib V23    -0.898293185298061
#>     Attrib V24    -0.6983427757205611
#>     Attrib V25    -0.01393342605299999
#>     Attrib V26    -0.16805328714514856
#>     Attrib V27    -0.4115008329433088
#>     Attrib V28    -0.9241111451362175
#>     Attrib V29    -0.2887045622049516
#>     Attrib V3    0.28442416762707357
#>     Attrib V30    -0.7447305774326859
#>     Attrib V31    1.5238628616693002
#>     Attrib V32    -0.5446895692203227
#>     Attrib V33    -0.8892574699846202
#>     Attrib V34    -0.07479892508742562
#>     Attrib V35    0.1843171481208983
#>     Attrib V36    0.4423731960030857
#>     Attrib V37    1.0508651619302174
#>     Attrib V38    0.6620523167778137
#>     Attrib V39    0.04441248262077383
#>     Attrib V4    -0.20112202951788216
#>     Attrib V40    -0.12010166704534368
#>     Attrib V41    -0.23071626211281662
#>     Attrib V42    -0.02423699765012612
#>     Attrib V43    -0.19224753258061872
#>     Attrib V44    -0.47538652085942606
#>     Attrib V45    -0.6186376828597286
#>     Attrib V46    -0.5296503476911459
#>     Attrib V47    -0.1609883675468455
#>     Attrib V48    -1.575829161192123
#>     Attrib V49    -1.1722496645533929
#>     Attrib V5    -0.13030230460455344
#>     Attrib V50    1.237055665085967
#>     Attrib V51    -0.7241458695378911
#>     Attrib V52    -1.0009670739099132
#>     Attrib V53    -0.4471319466609718
#>     Attrib V54    -0.3977670382307768
#>     Attrib V55    0.8378552598369476
#>     Attrib V56    0.4280218111206184
#>     Attrib V57    0.7135581439752268
#>     Attrib V58    -0.20291231975399368
#>     Attrib V59    -0.1219466598561624
#>     Attrib V6    0.18642655380358622
#>     Attrib V60    -0.1257408451188829
#>     Attrib V7    0.5669677146370565
#>     Attrib V8    0.025372387235341097
#>     Attrib V9    -1.739278502295002
#> Sigmoid Node 11
#>     Inputs    Weights
#>     Threshold    0.12213843301335506
#>     Attrib V1    0.2522553929729811
#>     Attrib V10    -0.06977845160083083
#>     Attrib V11    -0.001376585451697033
#>     Attrib V12    0.043836180654174085
#>     Attrib V13    -0.3935620063705778
#>     Attrib V14    -0.06330029742743726
#>     Attrib V15    0.047118602702274616
#>     Attrib V16    0.028766750657198987
#>     Attrib V17    0.1695749756617068
#>     Attrib V18    0.05752768177160636
#>     Attrib V19    -0.13671534505567334
#>     Attrib V2    -0.2265614488558002
#>     Attrib V20    0.27423855488414206
#>     Attrib V21    0.2105463933712882
#>     Attrib V22    -0.04716808295741705
#>     Attrib V23    -0.03450475979798889
#>     Attrib V24    0.08813116150100045
#>     Attrib V25    -0.201388493449085
#>     Attrib V26    -0.479237382444876
#>     Attrib V27    -0.3867607900456567
#>     Attrib V28    -0.27793683261877195
#>     Attrib V29    -0.27285902661256567
#>     Attrib V3    -0.04113465384681903
#>     Attrib V30    -0.03862061956224617
#>     Attrib V31    -0.9018083845425057
#>     Attrib V32    -0.06788076562978371
#>     Attrib V33    0.3210972068245319
#>     Attrib V34    0.09572748906119925
#>     Attrib V35    0.03988597569313967
#>     Attrib V36    -0.1824743995468976
#>     Attrib V37    -0.4690970877159461
#>     Attrib V38    -0.1018772302384165
#>     Attrib V39    0.04053066789553076
#>     Attrib V4    0.1567958122035124
#>     Attrib V40    -0.03451133318569008
#>     Attrib V41    -0.16581571822771998
#>     Attrib V42    -0.11301715842859617
#>     Attrib V43    0.014044808002321125
#>     Attrib V44    0.09412147075376744
#>     Attrib V45    0.20588767573652347
#>     Attrib V46    0.0271399036737843
#>     Attrib V47    -0.15687091290231645
#>     Attrib V48    0.3329238227490689
#>     Attrib V49    0.20237052341144368
#>     Attrib V5    0.09152484728809872
#>     Attrib V50    -0.28747586952502213
#>     Attrib V51    0.07352936204279883
#>     Attrib V52    0.083827398693874
#>     Attrib V53    0.14521225013348243
#>     Attrib V54    0.5497848518083855
#>     Attrib V55    -0.010568513527196791
#>     Attrib V56    0.07164780151083636
#>     Attrib V57    0.2782945533858212
#>     Attrib V58    0.41618634387300785
#>     Attrib V59    0.5690516627397455
#>     Attrib V6    -0.1378914804626096
#>     Attrib V60    0.45407471637017394
#>     Attrib V7    -0.20409807360314294
#>     Attrib V8    -0.046116761147445846
#>     Attrib V9    0.298347725524085
#> Sigmoid Node 12
#>     Inputs    Weights
#>     Threshold    0.15397252562859737
#>     Attrib V1    0.1207820110556565
#>     Attrib V10    -0.0211159528415293
#>     Attrib V11    0.13039805980577526
#>     Attrib V12    0.06191206031507618
#>     Attrib V13    -0.4520329256744253
#>     Attrib V14    -0.1261324705295487
#>     Attrib V15    0.030364262238033356
#>     Attrib V16    0.05717531667708589
#>     Attrib V17    0.2391731998215866
#>     Attrib V18    0.08983442369495558
#>     Attrib V19    -0.03435727480284345
#>     Attrib V2    -0.4476408188848179
#>     Attrib V20    0.5335332458546941
#>     Attrib V21    0.5653318993143928
#>     Attrib V22    0.4064954641735302
#>     Attrib V23    0.6162898810229016
#>     Attrib V24    0.5662608151572234
#>     Attrib V25    -0.19662147760226142
#>     Attrib V26    -0.9345931823203595
#>     Attrib V27    -0.9213923790953529
#>     Attrib V28    -0.6866768370527792
#>     Attrib V29    -0.6634375454589589
#>     Attrib V3    -0.03825513387684141
#>     Attrib V30    -0.09536330808440799
#>     Attrib V31    -1.6072866060259616
#>     Attrib V32    -0.062413851059600206
#>     Attrib V33    0.8675023983909455
#>     Attrib V34    0.3273760110649357
#>     Attrib V35    0.11167766973364811
#>     Attrib V36    -0.4205411588094245
#>     Attrib V37    -1.175554870500929
#>     Attrib V38    -0.4951439954979335
#>     Attrib V39    -0.13074381735263527
#>     Attrib V4    0.23523622811873812
#>     Attrib V40    0.12984549872355258
#>     Attrib V41    -0.03640356940940063
#>     Attrib V42    0.13907237384999507
#>     Attrib V43    0.28354495265338214
#>     Attrib V44    0.1818522031823531
#>     Attrib V45    0.3476469427994862
#>     Attrib V46    0.2652907832774378
#>     Attrib V47    -0.10608199516998804
#>     Attrib V48    0.5636524585567385
#>     Attrib V49    0.3758551888494234
#>     Attrib V5    0.04159530288054681
#>     Attrib V50    -0.7407655147662263
#>     Attrib V51    -0.1318264896315961
#>     Attrib V52    0.08792482879696437
#>     Attrib V53    0.2644856018901168
#>     Attrib V54    0.6454298299570033
#>     Attrib V55    -0.3230585609700498
#>     Attrib V56    0.15067361889614975
#>     Attrib V57    0.11120380172027884
#>     Attrib V58    0.8267820640696472
#>     Attrib V59    0.9435268169631287
#>     Attrib V6    -0.3160219546830465
#>     Attrib V60    0.623059344911885
#>     Attrib V7    -0.04575136356018037
#>     Attrib V8    0.3634662251992423
#>     Attrib V9    0.859862292787708
#> Sigmoid Node 13
#>     Inputs    Weights
#>     Threshold    -0.006574085235779121
#>     Attrib V1    0.24515898404277703
#>     Attrib V10    -0.11922800449840841
#>     Attrib V11    -0.031089608042503474
#>     Attrib V12    0.008252067984304435
#>     Attrib V13    -0.20646454923178206
#>     Attrib V14    -0.015303707188475
#>     Attrib V15    0.03565214796341065
#>     Attrib V16    -0.002124119429272524
#>     Attrib V17    0.14116694512246883
#>     Attrib V18    0.06623167184828545
#>     Attrib V19    -0.07222854039504918
#>     Attrib V2    -0.12483701879872859
#>     Attrib V20    0.24993264701833118
#>     Attrib V21    0.2157400667922972
#>     Attrib V22    0.0011643197466416997
#>     Attrib V23    0.059434278050969826
#>     Attrib V24    0.13561116146467916
#>     Attrib V25    -0.09713419032701819
#>     Attrib V26    -0.40108987139446867
#>     Attrib V27    -0.3085325938766551
#>     Attrib V28    -0.25260314075382956
#>     Attrib V29    -0.17443266490067758
#>     Attrib V3    0.09356763775418751
#>     Attrib V30    -0.05662189347859883
#>     Attrib V31    -0.7611625492241322
#>     Attrib V32    -0.061807078207724166
#>     Attrib V33    0.22553704282421919
#>     Attrib V34    0.07650463513975017
#>     Attrib V35    0.007212388242696505
#>     Attrib V36    -0.14672622396653667
#>     Attrib V37    -0.32116421753387125
#>     Attrib V38    -0.08245188229973233
#>     Attrib V39    0.12829660640013005
#>     Attrib V4    0.17255654637846674
#>     Attrib V40    0.034829272011350665
#>     Attrib V41    -0.0684083671492204
#>     Attrib V42    -0.06940494551623046
#>     Attrib V43    -0.024708387196800796
#>     Attrib V44    0.04832218814330177
#>     Attrib V45    0.090849030281461
#>     Attrib V46    0.08436753279988454
#>     Attrib V47    -0.09663132919286721
#>     Attrib V48    0.20628898503353493
#>     Attrib V49    0.2024389376434474
#>     Attrib V5    0.10697654121652128
#>     Attrib V50    -0.2668390016707531
#>     Attrib V51    -0.02376684132105945
#>     Attrib V52    0.04974936458505334
#>     Attrib V53    0.18620174715122706
#>     Attrib V54    0.3861799362196362
#>     Attrib V55    -0.021079064173015215
#>     Attrib V56    0.07790203455022991
#>     Attrib V57    0.2248982854852627
#>     Attrib V58    0.319433758204566
#>     Attrib V59    0.5629000909989867
#>     Attrib V6    -0.08185213270528445
#>     Attrib V60    0.4516022275583616
#>     Attrib V7    -0.07637181072611482
#>     Attrib V8    -0.1089510860238802
#>     Attrib V9    0.2088385537175719
#> Sigmoid Node 14
#>     Inputs    Weights
#>     Threshold    0.07288246634922049
#>     Attrib V1    0.47136828483201265
#>     Attrib V10    -0.27385293519794335
#>     Attrib V11    -0.0580236684582638
#>     Attrib V12    -0.02150785934664087
#>     Attrib V13    -0.5355828851782471
#>     Attrib V14    -0.01856929503944584
#>     Attrib V15    0.3416440678091428
#>     Attrib V16    0.10548719078315064
#>     Attrib V17    0.25262945032320616
#>     Attrib V18    0.11464809166940201
#>     Attrib V19    -0.1511730476920873
#>     Attrib V2    -0.2556505701601317
#>     Attrib V20    0.5006942781640262
#>     Attrib V21    0.4869599797782097
#>     Attrib V22    0.2361339105523426
#>     Attrib V23    0.35961139024831046
#>     Attrib V24    0.3682280588622739
#>     Attrib V25    -0.21816243540941277
#>     Attrib V26    -0.9591607895943605
#>     Attrib V27    -0.9669553497080356
#>     Attrib V28    -0.9012208928583174
#>     Attrib V29    -0.7956675041704447
#>     Attrib V3    0.10634082773105409
#>     Attrib V30    -0.26012410656529683
#>     Attrib V31    -1.4492450389488816
#>     Attrib V32    -0.27286587896179165
#>     Attrib V33    0.599233309294593
#>     Attrib V34    0.1949061915880444
#>     Attrib V35    0.11947727635182145
#>     Attrib V36    -0.4126421950868579
#>     Attrib V37    -0.8147032078044071
#>     Attrib V38    -0.25405598924923106
#>     Attrib V39    0.09675124566172508
#>     Attrib V4    0.16080919085696832
#>     Attrib V40    0.16113344073307495
#>     Attrib V41    -0.16971885334447095
#>     Attrib V42    -0.014260256525394074
#>     Attrib V43    0.19881188866429958
#>     Attrib V44    0.1875253787105033
#>     Attrib V45    0.1652232774852966
#>     Attrib V46    0.1059941030456975
#>     Attrib V47    -0.216617996645063
#>     Attrib V48    0.3355013717354327
#>     Attrib V49    0.2031973466285151
#>     Attrib V5    0.010241875234736417
#>     Attrib V50    -0.5657312236777693
#>     Attrib V51    -0.2815690564580921
#>     Attrib V52    -0.01568085854968808
#>     Attrib V53    0.3693936309482006
#>     Attrib V54    0.931646986223296
#>     Attrib V55    -0.12127129723243006
#>     Attrib V56    0.34772317796275787
#>     Attrib V57    0.3026241085276536
#>     Attrib V58    0.8435442276827324
#>     Attrib V59    0.9718501187709745
#>     Attrib V6    -0.21923456946452882
#>     Attrib V60    0.7657571968427738
#>     Attrib V7    -0.06293431690340082
#>     Attrib V8    0.0737253670746942
#>     Attrib V9    0.46701324012861994
#> Sigmoid Node 15
#>     Inputs    Weights
#>     Threshold    -0.06440586852906799
#>     Attrib V1    0.6705238872119954
#>     Attrib V10    -0.6469935330633969
#>     Attrib V11    -0.7123749692435335
#>     Attrib V12    -0.9647118874164401
#>     Attrib V13    -0.1005571234001836
#>     Attrib V14    0.4063748152737524
#>     Attrib V15    0.8070245625432877
#>     Attrib V16    0.2666708193052311
#>     Attrib V17    -0.24194399500772165
#>     Attrib V18    0.027605786301863635
#>     Attrib V19    0.4409299205001807
#>     Attrib V2    0.49250464508928515
#>     Attrib V20    -0.11699549853813879
#>     Attrib V21    -0.06265419455568048
#>     Attrib V22    -0.35596180112783593
#>     Attrib V23    -0.9486623362226868
#>     Attrib V24    -0.7272283387404662
#>     Attrib V25    -0.06351079493744853
#>     Attrib V26    0.012705078297491389
#>     Attrib V27    -0.28857405839982403
#>     Attrib V28    -0.8100056020324053
#>     Attrib V29    -0.3093051863243281
#>     Attrib V3    0.22319354514064665
#>     Attrib V30    -0.7639979168619593
#>     Attrib V31    1.5575674548654665
#>     Attrib V32    -0.3588608126986256
#>     Attrib V33    -0.8710467282663595
#>     Attrib V34    0.020588940445307794
#>     Attrib V35    0.20929743809208012
#>     Attrib V36    0.4375126875149331
#>     Attrib V37    0.9827025278481736
#>     Attrib V38    0.45883868897339886
#>     Attrib V39    -0.08138647668164076
#>     Attrib V4    -0.12783969411410614
#>     Attrib V40    -0.24847186841907756
#>     Attrib V41    -0.26532999715171596
#>     Attrib V42    -0.15278327358817614
#>     Attrib V43    -0.3130444792949437
#>     Attrib V44    -0.4897854615675334
#>     Attrib V45    -0.5243602506581593
#>     Attrib V46    -0.4114474549321343
#>     Attrib V47    -0.05312476817790843
#>     Attrib V48    -1.3653907596514947
#>     Attrib V49    -1.029946618019958
#>     Attrib V5    -0.11106834379097126
#>     Attrib V50    1.29418103778346
#>     Attrib V51    -0.455131994536942
#>     Attrib V52    -0.9101723034988656
#>     Attrib V53    -0.5495633866386133
#>     Attrib V54    -0.5276973368129578
#>     Attrib V55    0.8364891800127849
#>     Attrib V56    0.36943546504950225
#>     Attrib V57    0.6634208525481347
#>     Attrib V58    -0.2263778950465314
#>     Attrib V59    -0.23774805297303453
#>     Attrib V6    0.21156975605196396
#>     Attrib V60    -0.13355309292817413
#>     Attrib V7    0.6046842150010073
#>     Attrib V8    0.1277972616186609
#>     Attrib V9    -1.5385955655567691
#> Sigmoid Node 16
#>     Inputs    Weights
#>     Threshold    -0.20378485471975602
#>     Attrib V1    0.06966009112015502
#>     Attrib V10    0.04516049103669449
#>     Attrib V11    -0.008095274392200832
#>     Attrib V12    -0.0028083249491837876
#>     Attrib V13    0.02195980391403604
#>     Attrib V14    0.01817367729443052
#>     Attrib V15    0.014516249244567504
#>     Attrib V16    0.06948243222891021
#>     Attrib V17    0.061755832366943444
#>     Attrib V18    0.04178095666997594
#>     Attrib V19    -0.025266153554563204
#>     Attrib V2    0.02573246926028212
#>     Attrib V20    -0.09938378189829074
#>     Attrib V21    -0.12439856529823576
#>     Attrib V22    -0.11432578681678816
#>     Attrib V23    -0.11099415951062719
#>     Attrib V24    -0.0453606542580012
#>     Attrib V25    -0.03194739979087458
#>     Attrib V26    -0.07891961088913134
#>     Attrib V27    -0.06808895300634807
#>     Attrib V28    -0.0047119133123970595
#>     Attrib V29    -0.055385063424752294
#>     Attrib V3    0.11891335090050054
#>     Attrib V30    -0.03268768717279332
#>     Attrib V31    0.004467307669495564
#>     Attrib V32    0.06581963751787002
#>     Attrib V33    0.025377091214491703
#>     Attrib V34    0.07318178597342395
#>     Attrib V35    0.0733697157485467
#>     Attrib V36    0.06147118819708896
#>     Attrib V37    0.08469730072469853
#>     Attrib V38    0.06015391973670343
#>     Attrib V39    0.05978860930861881
#>     Attrib V4    0.12599524347901012
#>     Attrib V40    0.037060873476149475
#>     Attrib V41    0.06706836765502194
#>     Attrib V42    0.035249429699865
#>     Attrib V43    0.01226783126599977
#>     Attrib V44    0.022036824719269463
#>     Attrib V45    0.05258619190187467
#>     Attrib V46    0.05383567809619735
#>     Attrib V47    0.025634521526471915
#>     Attrib V48    0.007305163349221092
#>     Attrib V49    0.01871612084602437
#>     Attrib V5    0.07997315221869225
#>     Attrib V50    0.10456363038993279
#>     Attrib V51    0.09735669108484843
#>     Attrib V52    0.07974402544654725
#>     Attrib V53    0.08953062404096043
#>     Attrib V54    0.011877745711821947
#>     Attrib V55    0.10086735494651992
#>     Attrib V56    0.09163427450147146
#>     Attrib V57    0.11777873016521508
#>     Attrib V58    0.15229899125798027
#>     Attrib V59    0.04780188322937705
#>     Attrib V6    0.08256007880632481
#>     Attrib V60    0.14649924569438724
#>     Attrib V7    0.0381825884479648
#>     Attrib V8    0.029195443359637224
#>     Attrib V9    0.11079716145875171
#> Sigmoid Node 17
#>     Inputs    Weights
#>     Threshold    -0.1370406699764214
#>     Attrib V1    0.12582533457783748
#>     Attrib V10    0.09523819660716736
#>     Attrib V11    0.045592291865833225
#>     Attrib V12    -0.007615985507236261
#>     Attrib V13    -0.06634268962371342
#>     Attrib V14    0.02035214523098225
#>     Attrib V15    0.08323061525677643
#>     Attrib V16    0.013169060605611774
#>     Attrib V17    0.008043293963957419
#>     Attrib V18    -0.03470888463675432
#>     Attrib V19    -0.062136145431305335
#>     Attrib V2    0.1112579252215425
#>     Attrib V20    -0.09230724598789995
#>     Attrib V21    -0.12574883283068317
#>     Attrib V22    -0.08280265746652107
#>     Attrib V23    -0.13644279007810356
#>     Attrib V24    -0.06416572723859448
#>     Attrib V25    -0.09584665550127323
#>     Attrib V26    -0.08001809588568977
#>     Attrib V27    -0.0359055613671979
#>     Attrib V28    -0.010382848486522779
#>     Attrib V29    -0.07497304521847944
#>     Attrib V3    0.08860601001469716
#>     Attrib V30    0.04607908307715085
#>     Attrib V31    0.034048052442527565
#>     Attrib V32    0.031224476341961786
#>     Attrib V33    0.1054836900004524
#>     Attrib V34    0.030061553951300505
#>     Attrib V35    0.12840065186997876
#>     Attrib V36    0.03870906952781442
#>     Attrib V37    0.015244189200842235
#>     Attrib V38    0.10413365608630314
#>     Attrib V39    0.09894240528774795
#>     Attrib V4    0.13332540850899627
#>     Attrib V40    0.03239493155387564
#>     Attrib V41    0.07099165553330924
#>     Attrib V42    -0.03508825363327819
#>     Attrib V43    0.06311561955966784
#>     Attrib V44    0.10048439176884558
#>     Attrib V45    0.11494695454433165
#>     Attrib V46    0.0322434824442859
#>     Attrib V47    -0.019439435761790358
#>     Attrib V48    0.11421569355055788
#>     Attrib V49    0.05209564302084331
#>     Attrib V5    0.08975747157340824
#>     Attrib V50    0.053668166216285736
#>     Attrib V51    0.0706118188828953
#>     Attrib V52    0.042097237336570933
#>     Attrib V53    0.03450626273654462
#>     Attrib V54    0.04339145142711843
#>     Attrib V55    0.10822666664603528
#>     Attrib V56    0.08409490859652712
#>     Attrib V57    0.16404077094954966
#>     Attrib V58    0.08830500443493647
#>     Attrib V59    0.083624779924815
#>     Attrib V6    0.06619227179769638
#>     Attrib V60    0.17732696079127708
#>     Attrib V7    -0.018206358426940263
#>     Attrib V8    0.07191079844645473
#>     Attrib V9    0.1252645462890105
#> Sigmoid Node 18
#>     Inputs    Weights
#>     Threshold    -0.21334875656127883
#>     Attrib V1    0.10660643211849838
#>     Attrib V10    0.06281606809528266
#>     Attrib V11    0.020915239473646464
#>     Attrib V12    0.001301376378900388
#>     Attrib V13    -0.04660922024728474
#>     Attrib V14    0.03469129514981142
#>     Attrib V15    -0.007190568305103226
#>     Attrib V16    0.010003975531899823
#>     Attrib V17    -0.018920263328075122
#>     Attrib V18    0.02145923866127097
#>     Attrib V19    -0.1262414696743222
#>     Attrib V2    0.060210535901825825
#>     Attrib V20    -0.052487258586754126
#>     Attrib V21    -0.07159196195979281
#>     Attrib V22    -0.1336977945012893
#>     Attrib V23    -0.10545905965766218
#>     Attrib V24    -0.0953046175562848
#>     Attrib V25    -0.048261431532936196
#>     Attrib V26    -0.036403491647199034
#>     Attrib V27    -0.02950053293677045
#>     Attrib V28    -0.02066723009715774
#>     Attrib V29    -0.06536987141177161
#>     Attrib V3    0.14552721443389266
#>     Attrib V30    -0.02296269637196736
#>     Attrib V31    -0.05249194751184948
#>     Attrib V32    0.05538118673980038
#>     Attrib V33    0.07423446645048536
#>     Attrib V34    0.0842748748742494
#>     Attrib V35    0.06552579672455228
#>     Attrib V36    0.11429185323263505
#>     Attrib V37    0.009906212397205173
#>     Attrib V38    0.03108721484999608
#>     Attrib V39    0.09977521034804496
#>     Attrib V4    0.10304707335753194
#>     Attrib V40    0.033380677483853136
#>     Attrib V41    -0.009078339959040966
#>     Attrib V42    -0.04135342148171523
#>     Attrib V43    0.006683530967508204
#>     Attrib V44    0.10226169400170845
#>     Attrib V45    0.030776317967194915
#>     Attrib V46    0.03784476598476207
#>     Attrib V47    0.052715997679365384
#>     Attrib V48    0.09101455333950399
#>     Attrib V49    0.11641801109690776
#>     Attrib V5    0.0903946353710428
#>     Attrib V50    -0.0029133454959427646
#>     Attrib V51    0.11838318494221915
#>     Attrib V52    0.06198303146627258
#>     Attrib V53    0.0709342640148814
#>     Attrib V54    0.03659431021691159
#>     Attrib V55    0.09899515953699006
#>     Attrib V56    0.08915069521438874
#>     Attrib V57    0.07458314998699064
#>     Attrib V58    0.13280448915183335
#>     Attrib V59    0.15558700456196167
#>     Attrib V6    0.021119980945366598
#>     Attrib V60    0.21364977357082016
#>     Attrib V7    0.046260469239053796
#>     Attrib V8    0.06583461931103271
#>     Attrib V9    0.13075326985784896
#> Sigmoid Node 19
#>     Inputs    Weights
#>     Threshold    0.08796552897541067
#>     Attrib V1    0.06947982588719416
#>     Attrib V10    -4.8684064259056875E-4
#>     Attrib V11    0.13177062703080422
#>     Attrib V12    0.31249323570277354
#>     Attrib V13    -0.34113776937219475
#>     Attrib V14    -0.1507888932238518
#>     Attrib V15    0.0038461958903824203
#>     Attrib V16    -0.016103398894787985
#>     Attrib V17    0.2625642495683964
#>     Attrib V18    0.1367417635201993
#>     Attrib V19    -0.008128092226401252
#>     Attrib V2    -0.4302309049899463
#>     Attrib V20    0.4651524713532955
#>     Attrib V21    0.4392571699792234
#>     Attrib V22    0.38319604604717633
#>     Attrib V23    0.5973259084687831
#>     Attrib V24    0.6267790737245108
#>     Attrib V25    -0.019608186272225044
#>     Attrib V26    -0.7622251841827791
#>     Attrib V27    -0.8374733844845718
#>     Attrib V28    -0.6299422308216378
#>     Attrib V29    -0.7067195219507022
#>     Attrib V3    -0.04719108951973955
#>     Attrib V30    -0.09878245608604687
#>     Attrib V31    -1.3853525755322933
#>     Attrib V32    -0.02879330471583566
#>     Attrib V33    0.7694023467196258
#>     Attrib V34    0.27682238937499787
#>     Attrib V35    0.15956616500406814
#>     Attrib V36    -0.3531356471878914
#>     Attrib V37    -1.094926430526581
#>     Attrib V38    -0.4739935811329827
#>     Attrib V39    -0.05734888022403974
#>     Attrib V4    0.22318720563861724
#>     Attrib V40    0.1415524012287954
#>     Attrib V41    -0.05007353478640038
#>     Attrib V42    0.13052000528065977
#>     Attrib V43    0.22333099641831727
#>     Attrib V44    0.17380157142604974
#>     Attrib V45    0.32677386604196695
#>     Attrib V46    0.22143863796145263
#>     Attrib V47    -0.09725901730861895
#>     Attrib V48    0.5502984256932159
#>     Attrib V49    0.46945391732857006
#>     Attrib V5    0.07508411180298061
#>     Attrib V50    -0.71390849926763
#>     Attrib V51    -0.10696791362980462
#>     Attrib V52    0.1573765588546085
#>     Attrib V53    0.29371208486218364
#>     Attrib V54    0.6731890542129721
#>     Attrib V55    -0.21112776263020902
#>     Attrib V56    0.0824497883023887
#>     Attrib V57    -0.004784478623115452
#>     Attrib V58    0.7517194907699564
#>     Attrib V59    0.824213346791627
#>     Attrib V6    -0.2612511820039791
#>     Attrib V60    0.5920998859574703
#>     Attrib V7    -0.06418377355229607
#>     Attrib V8    0.2104629034113749
#>     Attrib V9    0.7926020681332981
#> Sigmoid Node 20
#>     Inputs    Weights
#>     Threshold    0.15500664281824095
#>     Attrib V1    -0.009420824147515978
#>     Attrib V10    0.14639307593248446
#>     Attrib V11    0.2234505899477643
#>     Attrib V12    0.42704737162827144
#>     Attrib V13    -0.24091466764947891
#>     Attrib V14    -0.22017152294285697
#>     Attrib V15    -0.29083587370366215
#>     Attrib V16    -0.12502346482374407
#>     Attrib V17    0.262877635746917
#>     Attrib V18    0.14580969420915627
#>     Attrib V19    -0.08328397317262896
#>     Attrib V2    -0.4425881289448298
#>     Attrib V20    0.4078100445047532
#>     Attrib V21    0.4200594758038263
#>     Attrib V22    0.35526430355928007
#>     Attrib V23    0.5790813709970739
#>     Attrib V24    0.5285434086808495
#>     Attrib V25    0.006511558817240886
#>     Attrib V26    -0.2663342319317884
#>     Attrib V27    -0.235415963156201
#>     Attrib V28    -0.006551933753894851
#>     Attrib V29    -0.07033698133024
#>     Attrib V3    -0.15476409605659813
#>     Attrib V30    0.306288730254295
#>     Attrib V31    -1.2710913881280406
#>     Attrib V32    0.03772090163158733
#>     Attrib V33    0.5927195360809749
#>     Attrib V34    0.1252790935792668
#>     Attrib V35    0.18772121275519915
#>     Attrib V36    0.046294137594088146
#>     Attrib V37    -0.5243766496683554
#>     Attrib V38    -0.14293321738313042
#>     Attrib V39    0.12401563308696585
#>     Attrib V4    0.12250675811531384
#>     Attrib V40    0.10025639921260854
#>     Attrib V41    -0.007488964091652662
#>     Attrib V42    -0.10828273187741058
#>     Attrib V43    0.19871678068303067
#>     Attrib V44    0.33654845410945533
#>     Attrib V45    0.36857926585827927
#>     Attrib V46    0.211845305667445
#>     Attrib V47    -0.13595928250682543
#>     Attrib V48    0.6573264539290815
#>     Attrib V49    0.4764849569711235
#>     Attrib V5    0.12170716284386532
#>     Attrib V50    -0.7067663959999354
#>     Attrib V51    0.07871660995547057
#>     Attrib V52    0.2550559318009538
#>     Attrib V53    0.13169348523987548
#>     Attrib V54    0.5165373611162555
#>     Attrib V55    -0.31129401279490676
#>     Attrib V56    -0.08570862820967115
#>     Attrib V57    -0.18323587030861702
#>     Attrib V58    0.3576661985607917
#>     Attrib V59    0.5611743381293613
#>     Attrib V6    -0.20632426391913639
#>     Attrib V60    0.39886243923269515
#>     Attrib V7    -0.193518269093292
#>     Attrib V8    -0.09922979663895069
#>     Attrib V9    0.8321109011784505
#> Sigmoid Node 21
#>     Inputs    Weights
#>     Threshold    -0.06984210204237598
#>     Attrib V1    0.4000052647052291
#>     Attrib V10    -0.2609146519858456
#>     Attrib V11    -0.4277855674827474
#>     Attrib V12    -0.7532773170884797
#>     Attrib V13    -0.07944018968395236
#>     Attrib V14    0.2484841265270407
#>     Attrib V15    0.4681477082862317
#>     Attrib V16    0.17134215343857973
#>     Attrib V17    -0.20225077591718776
#>     Attrib V18    -0.003573536272550766
#>     Attrib V19    0.24834963319935563
#>     Attrib V2    0.3657513607272455
#>     Attrib V20    -0.21861520509716362
#>     Attrib V21    -0.07327434207619245
#>     Attrib V22    -0.35745783411291887
#>     Attrib V23    -0.7959631890122634
#>     Attrib V24    -0.6935302247611411
#>     Attrib V25    -0.10790593869280198
#>     Attrib V26    0.12876328332526107
#>     Attrib V27    -0.05091542621084352
#>     Attrib V28    -0.5168230825113103
#>     Attrib V29    -0.2215408069277504
#>     Attrib V3    0.08274504623928222
#>     Attrib V30    -0.47865893673671017
#>     Attrib V31    1.2772932437468514
#>     Attrib V32    -0.2787439385069099
#>     Attrib V33    -0.6866754674001367
#>     Attrib V34    -0.03105554685359355
#>     Attrib V35    0.10454516863430537
#>     Attrib V36    0.3042183614968788
#>     Attrib V37    0.7410761634362003
#>     Attrib V38    0.20474609875851732
#>     Attrib V39    -0.20359809800611833
#>     Attrib V4    -0.02936789658967745
#>     Attrib V40    -0.2511299709218759
#>     Attrib V41    -0.1413718581538707
#>     Attrib V42    -0.1387561214289954
#>     Attrib V43    -0.2553635476689784
#>     Attrib V44    -0.3662428192688532
#>     Attrib V45    -0.4421010761266353
#>     Attrib V46    -0.36119519312592924
#>     Attrib V47    -0.016663177109520366
#>     Attrib V48    -0.9050465913835286
#>     Attrib V49    -0.7075458667584332
#>     Attrib V5    -0.1052230108673295
#>     Attrib V50    1.059560726438137
#>     Attrib V51    -0.14574241844318375
#>     Attrib V52    -0.5327087038404288
#>     Attrib V53    -0.5010339973644222
#>     Attrib V54    -0.4385288491622852
#>     Attrib V55    0.5808486240685756
#>     Attrib V56    0.0997232839396299
#>     Attrib V57    0.5596572396066586
#>     Attrib V58    -0.22090910763611882
#>     Attrib V59    -0.28802825757968575
#>     Attrib V6    0.1446480127581952
#>     Attrib V60    -0.10644070399312655
#>     Attrib V7    0.4420607680579771
#>     Attrib V8    0.14181175883067926
#>     Attrib V9    -0.998019393402706
#> Sigmoid Node 22
#>     Inputs    Weights
#>     Threshold    0.0038463421798441044
#>     Attrib V1    0.35227698350836845
#>     Attrib V10    -5.377274704383845E-4
#>     Attrib V11    0.01946181940020047
#>     Attrib V12    -0.003175019935543432
#>     Attrib V13    -0.2854360953725188
#>     Attrib V14    0.022578183799705536
#>     Attrib V15    0.049447612290762354
#>     Attrib V16    0.06407801554075321
#>     Attrib V17    0.04457763379408194
#>     Attrib V18    -0.06106285420818374
#>     Attrib V19    -0.21581829444460157
#>     Attrib V2    -0.025658952978779653
#>     Attrib V20    0.049774983232828286
#>     Attrib V21    0.0036891233516907337
#>     Attrib V22    -0.23886737822562149
#>     Attrib V23    -0.31337736341934086
#>     Attrib V24    -0.07755241549389223
#>     Attrib V25    -0.26264921689553167
#>     Attrib V26    -0.3578833591717912
#>     Attrib V27    -0.2924946887785386
#>     Attrib V28    -0.2847910148847555
#>     Attrib V29    -0.1976875456167484
#>     Attrib V3    0.04584629616470183
#>     Attrib V30    -0.1185071739794932
#>     Attrib V31    -0.5325327416743526
#>     Attrib V32    -0.05961322349138281
#>     Attrib V33    0.15361767655328934
#>     Attrib V34    0.04512981048979898
#>     Attrib V35    0.05097674406397306
#>     Attrib V36    -0.09311776939967352
#>     Attrib V37    -0.2302012805713572
#>     Attrib V38    -0.0638327722362153
#>     Attrib V39    0.05726693151129418
#>     Attrib V4    0.20580669330940315
#>     Attrib V40    -0.009791451233969227
#>     Attrib V41    -0.16775650985684118
#>     Attrib V42    -0.1881719333933442
#>     Attrib V43    -0.008425328871531707
#>     Attrib V44    -0.003299487083851076
#>     Attrib V45    0.0654840327163286
#>     Attrib V46    0.0764202236699139
#>     Attrib V47    -0.15946684841265502
#>     Attrib V48    0.2685699212398635
#>     Attrib V49    0.17696466136034822
#>     Attrib V5    0.0975959483452708
#>     Attrib V50    -0.1085803762312173
#>     Attrib V51    0.0575405503097708
#>     Attrib V52    0.11952288215468249
#>     Attrib V53    0.155749075310127
#>     Attrib V54    0.3901360087782117
#>     Attrib V55    0.122744593139475
#>     Attrib V56    0.11101313128585888
#>     Attrib V57    0.358624709335927
#>     Attrib V58    0.4128555466866542
#>     Attrib V59    0.5111176797651846
#>     Attrib V6    -0.042728353382136944
#>     Attrib V60    0.48943867238694877
#>     Attrib V7    -0.05843245193684696
#>     Attrib V8    -0.13105624470754818
#>     Attrib V9    0.183749408752566
#> Sigmoid Node 23
#>     Inputs    Weights
#>     Threshold    0.0403054070754879
#>     Attrib V1    0.45919101921626865
#>     Attrib V10    -0.351397292895327
#>     Attrib V11    -0.09156935072606667
#>     Attrib V12    -0.014710430754623584
#>     Attrib V13    -0.4308489121877196
#>     Attrib V14    0.05129337531897725
#>     Attrib V15    0.2825430583880649
#>     Attrib V16    0.08945807340847876
#>     Attrib V17    0.27705921714366666
#>     Attrib V18    0.14720545010189293
#>     Attrib V19    -0.07289844109910813
#>     Attrib V2    -0.19586704060152071
#>     Attrib V20    0.4486886683992849
#>     Attrib V21    0.42834639498522065
#>     Attrib V22    0.21490774165859208
#>     Attrib V23    0.2888855048431388
#>     Attrib V24    0.29437597366394985
#>     Attrib V25    -0.2044903709694175
#>     Attrib V26    -0.825143150814418
#>     Attrib V27    -0.8781280154424435
#>     Attrib V28    -0.772926322888833
#>     Attrib V29    -0.6230816965892023
#>     Attrib V3    0.19553559176961535
#>     Attrib V30    -0.2652637854054865
#>     Attrib V31    -1.3242378471865464
#>     Attrib V32    -0.31982016870522023
#>     Attrib V33    0.4167064339565294
#>     Attrib V34    0.11563899700054214
#>     Attrib V35    0.12049119511277363
#>     Attrib V36    -0.280228555708455
#>     Attrib V37    -0.6008144679597093
#>     Attrib V38    -0.14402071034622982
#>     Attrib V39    0.13219089901895337
#>     Attrib V4    0.22577175401884803
#>     Attrib V40    0.11674256477659145
#>     Attrib V41    -0.14557167853252004
#>     Attrib V42    -0.022754041983408996
#>     Attrib V43    0.20756001645225441
#>     Attrib V44    0.1087727715921539
#>     Attrib V45    0.18802011971862087
#>     Attrib V46    0.07740289051610194
#>     Attrib V47    -0.1639651416264935
#>     Attrib V48    0.1784761966116979
#>     Attrib V49    0.14412065051561876
#>     Attrib V5    0.0683578453686103
#>     Attrib V50    -0.45939367010327464
#>     Attrib V51    -0.23961322746573802
#>     Attrib V52    0.038576721881238424
#>     Attrib V53    0.4274227601445517
#>     Attrib V54    0.8143877068283659
#>     Attrib V55    -0.04192432369486444
#>     Attrib V56    0.3493532169753521
#>     Attrib V57    0.25110559129200427
#>     Attrib V58    0.7241716599532559
#>     Attrib V59    0.9271226255461575
#>     Attrib V6    -0.1722613344809164
#>     Attrib V60    0.6536217371490799
#>     Attrib V7    -0.06416056862978022
#>     Attrib V8    0.024859510257057026
#>     Attrib V9    0.3238885925231484
#> Sigmoid Node 24
#>     Inputs    Weights
#>     Threshold    -0.30663801367948396
#>     Attrib V1    0.22193107951804136
#>     Attrib V10    -0.10329439549688452
#>     Attrib V11    -0.1358627815634087
#>     Attrib V12    -0.364796092413431
#>     Attrib V13    0.15625156381181804
#>     Attrib V14    0.3755253186747169
#>     Attrib V15    0.4885236520952072
#>     Attrib V16    0.24652461071215923
#>     Attrib V17    0.10099238433274399
#>     Attrib V18    0.17056048124371592
#>     Attrib V19    0.38356517837917753
#>     Attrib V2    0.37317749909047804
#>     Attrib V20    -0.015381043376283323
#>     Attrib V21    -0.033791232987826825
#>     Attrib V22    -0.20590326056883285
#>     Attrib V23    -0.4341804691182898
#>     Attrib V24    -0.5532734645912993
#>     Attrib V25    -0.04225223711815854
#>     Attrib V26    0.2485212684784885
#>     Attrib V27    0.075580217985675
#>     Attrib V28    -0.2807271347555995
#>     Attrib V29    -0.30632515055805126
#>     Attrib V3    0.1761394840921366
#>     Attrib V30    -0.5385548462680246
#>     Attrib V31    0.8697794809584308
#>     Attrib V32    -0.22899652920114877
#>     Attrib V33    -0.698286025462805
#>     Attrib V34    -0.21565868495456306
#>     Attrib V35    -0.08051213117441328
#>     Attrib V36    0.18955986624306162
#>     Attrib V37    0.4823728523290823
#>     Attrib V38    0.10543820409380451
#>     Attrib V39    -0.29223978988242116
#>     Attrib V4    0.16390345013441124
#>     Attrib V40    -0.3925482584245867
#>     Attrib V41    -0.28490909166816175
#>     Attrib V42    -0.19387637407556618
#>     Attrib V43    -0.2503198663231054
#>     Attrib V44    -0.44331475262477665
#>     Attrib V45    -0.5543754485327753
#>     Attrib V46    -0.41219580355183777
#>     Attrib V47    -0.02876009579373311
#>     Attrib V48    -0.7861689688976204
#>     Attrib V49    -0.5276931897037915
#>     Attrib V5    0.01136870713972832
#>     Attrib V50    0.9380803673476172
#>     Attrib V51    0.048024757502275424
#>     Attrib V52    -0.18421679777990907
#>     Attrib V53    -0.3473833541106426
#>     Attrib V54    -0.2855106157735467
#>     Attrib V55    0.6391851600537953
#>     Attrib V56    0.19194739833078403
#>     Attrib V57    0.4849969696138554
#>     Attrib V58    -0.11785404747644634
#>     Attrib V59    -0.3065395647065874
#>     Attrib V6    0.17405106224243838
#>     Attrib V60    -0.1547555301319895
#>     Attrib V7    0.23156335628123564
#>     Attrib V8    0.1417388549013368
#>     Attrib V9    -0.6350045407465483
#> Sigmoid Node 25
#>     Inputs    Weights
#>     Threshold    0.24263305297375626
#>     Attrib V1    -0.6289641452612507
#>     Attrib V10    0.815959283801552
#>     Attrib V11    0.7965516032900615
#>     Attrib V12    1.3214570352993291
#>     Attrib V13    0.5059479512613742
#>     Attrib V14    -0.164667441561205
#>     Attrib V15    -0.7512826988262187
#>     Attrib V16    -0.042499645584729656
#>     Attrib V17    0.062381171015329126
#>     Attrib V18    -0.11243799085024564
#>     Attrib V19    -0.13491221381686333
#>     Attrib V2    0.024942016776663908
#>     Attrib V20    -0.04289514770513411
#>     Attrib V21    0.10935711577330078
#>     Attrib V22    0.375023917692098
#>     Attrib V23    0.31073657067335103
#>     Attrib V24    0.16417168793370404
#>     Attrib V25    -0.051616688886906265
#>     Attrib V26    0.5262553573822389
#>     Attrib V27    1.1981936536038278
#>     Attrib V28    2.139160371234006
#>     Attrib V29    1.4399834977522288
#>     Attrib V3    0.017616171078822226
#>     Attrib V30    0.7305072126859566
#>     Attrib V31    -0.6359011420063103
#>     Attrib V32    0.4420530734179771
#>     Attrib V33    -0.28052726038053283
#>     Attrib V34    -0.6720968266076573
#>     Attrib V35    -0.6245533312153582
#>     Attrib V36    -0.4041845685209189
#>     Attrib V37    -0.21232695408855085
#>     Attrib V38    -0.17037780796880037
#>     Attrib V39    0.2063770879576106
#>     Attrib V4    0.4007624694385321
#>     Attrib V40    0.18141436791519785
#>     Attrib V41    0.5742949279891927
#>     Attrib V42    -0.41450785660162937
#>     Attrib V43    -0.3269359800670085
#>     Attrib V44    0.2895685655307241
#>     Attrib V45    0.4798624437967545
#>     Attrib V46    0.3484883855400305
#>     Attrib V47    0.04750260798039383
#>     Attrib V48    1.0792044546100157
#>     Attrib V49    0.8196683707682083
#>     Attrib V5    0.35961692650395183
#>     Attrib V50    -0.9555792813862876
#>     Attrib V51    0.6869846913457128
#>     Attrib V52    1.1315125953750345
#>     Attrib V53    0.766881133372569
#>     Attrib V54    -0.25948768755587315
#>     Attrib V55    -0.5276120522105824
#>     Attrib V56    -0.19455081736587865
#>     Attrib V57    -0.028654653240473518
#>     Attrib V58    -0.06670960651330624
#>     Attrib V59    0.1844947657540121
#>     Attrib V6    0.5610742721798337
#>     Attrib V60    0.09656502406769733
#>     Attrib V7    -0.27633901308158826
#>     Attrib V8    -0.16163997123654034
#>     Attrib V9    1.0852296785162543
#> Sigmoid Node 26
#>     Inputs    Weights
#>     Threshold    -0.20428196641068713
#>     Attrib V1    0.03692310716907378
#>     Attrib V10    -0.03382171474452124
#>     Attrib V11    -0.10923615389130782
#>     Attrib V12    -0.08296632162591414
#>     Attrib V13    0.03958790129731687
#>     Attrib V14    0.12833010892144195
#>     Attrib V15    0.06753752169299676
#>     Attrib V16    0.038398877639281175
#>     Attrib V17    0.02250315451090328
#>     Attrib V18    0.005119256674296053
#>     Attrib V19    0.11319826392690852
#>     Attrib V2    0.12965205002321478
#>     Attrib V20    -0.06612615413759015
#>     Attrib V21    -0.03151765722953117
#>     Attrib V22    -0.027824932330513735
#>     Attrib V23    -0.05768222896759983
#>     Attrib V24    -0.14144970833977683
#>     Attrib V25    -0.028028723634163904
#>     Attrib V26    -0.06383123624952584
#>     Attrib V27    -0.0262184786874057
#>     Attrib V28    -0.03188708776857038
#>     Attrib V29    -0.040359896941802496
#>     Attrib V3    0.04892969259331474
#>     Attrib V30    -0.07844653834443592
#>     Attrib V31    0.2500008550837215
#>     Attrib V32    -0.04409638297935531
#>     Attrib V33    -0.09354960009193375
#>     Attrib V34    -0.023566528243915436
#>     Attrib V35    0.09800488488182493
#>     Attrib V36    0.14495758895122787
#>     Attrib V37    0.20351198518828612
#>     Attrib V38    0.008134076268619011
#>     Attrib V39    -0.0460249322772746
#>     Attrib V4    0.0881119101030992
#>     Attrib V40    -0.02349842054738251
#>     Attrib V41    0.04089941827162722
#>     Attrib V42    0.08248154460978124
#>     Attrib V43    0.02046207480615659
#>     Attrib V44    -0.02876962439585089
#>     Attrib V45    -0.1161818962903832
#>     Attrib V46    -0.12911539402718583
#>     Attrib V47    -0.02722049578520273
#>     Attrib V48    -0.20093155551730457
#>     Attrib V49    -0.1621937825070214
#>     Attrib V5    -0.024671675598904753
#>     Attrib V50    0.21686199089270838
#>     Attrib V51    -0.0474904610245974
#>     Attrib V52    -0.09479706151928817
#>     Attrib V53    -0.09882488753700658
#>     Attrib V54    -0.10893253426379809
#>     Attrib V55    0.13350069325875805
#>     Attrib V56    0.11319984415645103
#>     Attrib V57    0.13920816214201093
#>     Attrib V58    0.016323565277417927
#>     Attrib V59    -0.045732740216171006
#>     Attrib V6    0.12658779905266737
#>     Attrib V60    0.061799474604659094
#>     Attrib V7    0.08064788656058379
#>     Attrib V8    0.13658874357027004
#>     Attrib V9    -0.13490532134615923
#> Sigmoid Node 27
#>     Inputs    Weights
#>     Threshold    0.1580643324950925
#>     Attrib V1    0.33114003388772434
#>     Attrib V10    -0.05252030459875637
#>     Attrib V11    0.05470385042253267
#>     Attrib V12    0.05549055564149586
#>     Attrib V13    -0.5026063938507694
#>     Attrib V14    -0.14537897732705393
#>     Attrib V15    0.16536174490673017
#>     Attrib V16    0.059493521567081806
#>     Attrib V17    0.21713219653811425
#>     Attrib V18    0.14765313738729852
#>     Attrib V19    -0.1509462792829892
#>     Attrib V2    -0.4841628609517324
#>     Attrib V20    0.521183522139466
#>     Attrib V21    0.625802613043666
#>     Attrib V22    0.38815310203210224
#>     Attrib V23    0.555637777869962
#>     Attrib V24    0.6184984270461452
#>     Attrib V25    -0.1646714195428158
#>     Attrib V26    -0.9894882660508888
#>     Attrib V27    -1.0792055188667489
#>     Attrib V28    -0.9158232114669361
#>     Attrib V29    -0.854899916297287
#>     Attrib V3    0.032288753192629444
#>     Attrib V30    -0.17988869832881
#>     Attrib V31    -1.663741992312163
#>     Attrib V32    -0.1430930848086629
#>     Attrib V33    0.8474436216911926
#>     Attrib V34    0.37175742535727657
#>     Attrib V35    0.16141429954510533
#>     Attrib V36    -0.470868729824442
#>     Attrib V37    -1.1900167490265063
#>     Attrib V38    -0.48236896490891107
#>     Attrib V39    -0.03635032592890345
#>     Attrib V4    0.17391585704730134
#>     Attrib V40    0.09917384106141224
#>     Attrib V41    -0.10618215648041973
#>     Attrib V42    0.11126249045737166
#>     Attrib V43    0.24673371380742481
#>     Attrib V44    0.24110240639444105
#>     Attrib V45    0.3599278862727556
#>     Attrib V46    0.16427590411260315
#>     Attrib V47    -0.1684882692215444
#>     Attrib V48    0.5386093516505173
#>     Attrib V49    0.29397324068941794
#>     Attrib V5    -0.01796365248898229
#>     Attrib V50    -0.69885163589261
#>     Attrib V51    -0.23100236615488517
#>     Attrib V52    0.014467920370131863
#>     Attrib V53    0.3218053473368226
#>     Attrib V54    0.837459973438254
#>     Attrib V55    -0.28162799062164046
#>     Attrib V56    0.18130022522438938
#>     Attrib V57    0.15072458611306824
#>     Attrib V58    0.9297905410997248
#>     Attrib V59    1.026847261808965
#>     Attrib V6    -0.2520502118555954
#>     Attrib V60    0.7353145123549963
#>     Attrib V7    -0.04364003440073502
#>     Attrib V8    0.34020456312199066
#>     Attrib V9    0.843163888012256
#> Sigmoid Node 28
#>     Inputs    Weights
#>     Threshold    -0.1115395290308258
#>     Attrib V1    0.220513400761934
#>     Attrib V10    -0.035070680801144324
#>     Attrib V11    -0.7828589680834013
#>     Attrib V12    -1.1581080137974786
#>     Attrib V13    -0.16463467289482597
#>     Attrib V14    0.21284670571757994
#>     Attrib V15    0.14684466536476262
#>     Attrib V16    -0.34456735580839365
#>     Attrib V17    -1.0389665939264783
#>     Attrib V18    -0.5310720577098732
#>     Attrib V19    -0.28317997901843034
#>     Attrib V2    0.38139742684691486
#>     Attrib V20    -0.6590158650252069
#>     Attrib V21    -0.45505735205851144
#>     Attrib V22    -0.7766338125450526
#>     Attrib V23    -0.8034028485924739
#>     Attrib V24    -0.6642265879077627
#>     Attrib V25    -0.45479782558525256
#>     Attrib V26    -0.5727676804045847
#>     Attrib V27    -0.4580566995703937
#>     Attrib V28    -0.4273892749783741
#>     Attrib V29    -0.2853559029867663
#>     Attrib V3    0.06958912340185981
#>     Attrib V30    -0.601738654532935
#>     Attrib V31    1.2155062746813934
#>     Attrib V32    -0.3438444283185194
#>     Attrib V33    -0.8056613590926863
#>     Attrib V34    -0.16336887739143877
#>     Attrib V35    0.3540706895716942
#>     Attrib V36    1.0917001526525592
#>     Attrib V37    1.180820321758569
#>     Attrib V38    0.48006110718552497
#>     Attrib V39    -0.39045964926047333
#>     Attrib V4    0.2580307857082312
#>     Attrib V40    -0.4208517428741101
#>     Attrib V41    0.246459565066836
#>     Attrib V42    0.2842893503929955
#>     Attrib V43    -0.2262104822769276
#>     Attrib V44    -0.30252031894267084
#>     Attrib V45    -0.48333702723522143
#>     Attrib V46    -0.6658858413690129
#>     Attrib V47    -0.5977146183796027
#>     Attrib V48    -1.4715777812363058
#>     Attrib V49    -0.8725879030483322
#>     Attrib V5    -0.5715800544297169
#>     Attrib V50    1.509238766307777
#>     Attrib V51    -0.4621851995292623
#>     Attrib V52    -0.6162105153738764
#>     Attrib V53    -0.6489482516304188
#>     Attrib V54    -0.7242328615613884
#>     Attrib V55    0.5655591585288103
#>     Attrib V56    -0.05197206874333214
#>     Attrib V57    0.9078661278757859
#>     Attrib V58    -0.32415030062679956
#>     Attrib V59    -0.43767224486189954
#>     Attrib V6    0.12197466544418316
#>     Attrib V60    -0.01757091911009587
#>     Attrib V7    1.0682263013404294
#>     Attrib V8    1.1631069428819116
#>     Attrib V9    -0.8669351179341296
#> Sigmoid Node 29
#>     Inputs    Weights
#>     Threshold    0.13014487590055532
#>     Attrib V1    0.193823924399203
#>     Attrib V10    -0.07459925009661662
#>     Attrib V11    0.07983951522224762
#>     Attrib V12    0.09524181555598166
#>     Attrib V13    -0.34142742938455406
#>     Attrib V14    -0.04992592739299199
#>     Attrib V15    0.006210750335643406
#>     Attrib V16    -0.01244469692014504
#>     Attrib V17    0.14893772267733602
#>     Attrib V18    0.06990121387125159
#>     Attrib V19    -0.12458789240834806
#>     Attrib V2    -0.2432712366009579
#>     Attrib V20    0.32078218606410447
#>     Attrib V21    0.31575738635193246
#>     Attrib V22    0.13498048132373258
#>     Attrib V23    0.10586360035774495
#>     Attrib V24    0.2675019458066875
#>     Attrib V25    -0.08274529178310548
#>     Attrib V26    -0.4606217838125558
#>     Attrib V27    -0.432786845090803
#>     Attrib V28    -0.3353313198096293
#>     Attrib V29    -0.24884986837368167
#>     Attrib V3    0.010855759875018718
#>     Attrib V30    -0.08182420942554398
#>     Attrib V31    -0.9379911658503853
#>     Attrib V32    -0.018683573256864948
#>     Attrib V33    0.3998335621375587
#>     Attrib V34    0.10333118446324334
#>     Attrib V35    0.04838496279339766
#>     Attrib V36    -0.2222928087862
#>     Attrib V37    -0.5140077015148419
#>     Attrib V38    -0.19603148745628107
#>     Attrib V39    0.06624188035861575
#>     Attrib V4    0.12031623303283472
#>     Attrib V40    0.019055978376093987
#>     Attrib V41    -0.07884986187754144
#>     Attrib V42    -0.09489015438966814
#>     Attrib V43    0.10930944188813466
#>     Attrib V44    0.05515172324310369
#>     Attrib V45    0.22799169630564498
#>     Attrib V46    0.093560196403503
#>     Attrib V47    -0.11293985307624413
#>     Attrib V48    0.35363134374237576
#>     Attrib V49    0.22932308922875505
#>     Attrib V5    0.03750950154311611
#>     Attrib V50    -0.36321731710289185
#>     Attrib V51    0.03276854583764526
#>     Attrib V52    0.14663074909844007
#>     Attrib V53    0.1540186524294693
#>     Attrib V54    0.4859088211628216
#>     Attrib V55    -0.043031706533061286
#>     Attrib V56    0.07522281179216093
#>     Attrib V57    0.16815488807410534
#>     Attrib V58    0.3799290701854933
#>     Attrib V59    0.5666310577827587
#>     Attrib V6    -0.131645330692399
#>     Attrib V60    0.45099679492344896
#>     Attrib V7    -0.16971133518855075
#>     Attrib V8    -0.035323700410307635
#>     Attrib V9    0.38091867814150915
#> Sigmoid Node 30
#>     Inputs    Weights
#>     Threshold    -0.17399491807788683
#>     Attrib V1    0.07045712279234351
#>     Attrib V10    0.05875530353702497
#>     Attrib V11    -0.02479206065499701
#>     Attrib V12    -0.026684355118657625
#>     Attrib V13    0.10045400038513426
#>     Attrib V14    0.0955251493083087
#>     Attrib V15    0.1097157128363579
#>     Attrib V16    0.08442827859455804
#>     Attrib V17    0.09516626104323045
#>     Attrib V18    0.06578758886990432
#>     Attrib V19    0.039735798348944945
#>     Attrib V2    0.13598209849521087
#>     Attrib V20    -0.08436902786245573
#>     Attrib V21    -0.010518033872590425
#>     Attrib V22    -0.014334148789225256
#>     Attrib V23    -0.048641053282032894
#>     Attrib V24    -0.14634350822719275
#>     Attrib V25    -0.011756479668032838
#>     Attrib V26    -0.01444924531111092
#>     Attrib V27    -0.0653591622387616
#>     Attrib V28    -0.04872250458040382
#>     Attrib V29    -0.10221601363312321
#>     Attrib V3    0.07646667096943194
#>     Attrib V30    -0.02907023462846401
#>     Attrib V31    0.2778673554675095
#>     Attrib V32    -0.0382014935886444
#>     Attrib V33    -0.1346862631704708
#>     Attrib V34    -0.03521524131740314
#>     Attrib V35    0.07506449313907275
#>     Attrib V36    0.08854901390743623
#>     Attrib V37    0.1889728572146963
#>     Attrib V38    0.008328188251437163
#>     Attrib V39    0.0234619869540928
#>     Attrib V4    0.10276362171140345
#>     Attrib V40    0.030471274754136177
#>     Attrib V41    0.07411548948005299
#>     Attrib V42    0.09289603357629582
#>     Attrib V43    -0.00364873488854514
#>     Attrib V44    -0.054169460525823804
#>     Attrib V45    -0.07319856844907661
#>     Attrib V46    -0.06925737441410144
#>     Attrib V47    -0.007106830585908957
#>     Attrib V48    -0.14971794816186948
#>     Attrib V49    -0.12492120342951624
#>     Attrib V5    0.005194724558835078
#>     Attrib V50    0.14571798445903045
#>     Attrib V51    -0.026283367588074293
#>     Attrib V52    -0.04496484745677149
#>     Attrib V53    -0.058458298296165966
#>     Attrib V54    -0.07717064439923693
#>     Attrib V55    0.10556115260982421
#>     Attrib V56    0.13948479746650838
#>     Attrib V57    0.08503218208943836
#>     Attrib V58    0.06463172181020384
#>     Attrib V59    0.011154512617595706
#>     Attrib V6    0.11608113768815954
#>     Attrib V60    0.058342602819350074
#>     Attrib V7    0.057618899763786174
#>     Attrib V8    0.10556271396001321
#>     Attrib V9    -0.06690633943787458
#> Sigmoid Node 31
#>     Inputs    Weights
#>     Threshold    0.0016041993654999477
#>     Attrib V1    0.343189237635012
#>     Attrib V10    -0.18751359581035226
#>     Attrib V11    -0.03643646651170615
#>     Attrib V12    -0.05726238533630857
#>     Attrib V13    -0.27342599960044944
#>     Attrib V14    0.039829106063600725
#>     Attrib V15    0.16241321527169497
#>     Attrib V16    0.060613809100069506
#>     Attrib V17    0.17165536242012605
#>     Attrib V18    0.10878803544662137
#>     Attrib V19    -0.04120411608079739
#>     Attrib V2    -0.041424849869025844
#>     Attrib V20    0.3094478200682516
#>     Attrib V21    0.19696703458911816
#>     Attrib V22    0.0657109116388167
#>     Attrib V23    0.058727421443010054
#>     Attrib V24    0.1436020065964585
#>     Attrib V25    -0.19886895956152986
#>     Attrib V26    -0.4484627027227586
#>     Attrib V27    -0.5014094390243415
#>     Attrib V28    -0.4823927807930325
#>     Attrib V29    -0.3804111018165591
#>     Attrib V3    0.04642442376176318
#>     Attrib V30    -0.20014740943548945
#>     Attrib V31    -0.787784483943406
#>     Attrib V32    -0.18079676486947746
#>     Attrib V33    0.2473759417139671
#>     Attrib V34    0.09595992284640438
#>     Attrib V35    0.10398462134538035
#>     Attrib V36    -0.15954401855774467
#>     Attrib V37    -0.3406239479833273
#>     Attrib V38    -0.019166922657471813
#>     Attrib V39    0.09306726885880937
#>     Attrib V4    0.18013519686569554
#>     Attrib V40    0.04623255503713771
#>     Attrib V41    -0.14295583474698545
#>     Attrib V42    -0.09670008028628688
#>     Attrib V43    0.0915237342424862
#>     Attrib V44    0.1008733963501676
#>     Attrib V45    0.08631384985487447
#>     Attrib V46    0.03916817305326472
#>     Attrib V47    -0.15677840427262765
#>     Attrib V48    0.1609681602836814
#>     Attrib V49    0.11095678869127634
#>     Attrib V5    0.06851106203178269
#>     Attrib V50    -0.24688694378981293
#>     Attrib V51    -0.09423742272213786
#>     Attrib V52    0.01693493564935282
#>     Attrib V53    0.24308463248626744
#>     Attrib V54    0.5679741186974697
#>     Attrib V55    0.07288183411445992
#>     Attrib V56    0.1344616903959997
#>     Attrib V57    0.23570093573065973
#>     Attrib V58    0.3858816471811474
#>     Attrib V59    0.5822448711694619
#>     Attrib V6    -0.12324111477515995
#>     Attrib V60    0.4809006345597577
#>     Attrib V7    -0.10306526808781191
#>     Attrib V8    -0.07156467683782174
#>     Attrib V9    0.2009441544952393
#> Sigmoid Node 32
#>     Inputs    Weights
#>     Threshold    -0.0688509572008636
#>     Attrib V1    0.2464007320077523
#>     Attrib V10    -0.004179634876560275
#>     Attrib V11    0.042130984634027376
#>     Attrib V12    0.009014867229556146
#>     Attrib V13    -0.21019617988991085
#>     Attrib V14    0.05498211684294817
#>     Attrib V15    0.04894773721160548
#>     Attrib V16    0.02895362094134455
#>     Attrib V17    -0.01303245008644772
#>     Attrib V18    -0.015995037187217204
#>     Attrib V19    -0.21652542019754234
#>     Attrib V2    -0.03134276340110511
#>     Attrib V20    -8.537586036304111E-4
#>     Attrib V21    -0.02324662396272863
#>     Attrib V22    -0.20405603062711766
#>     Attrib V23    -0.19400880790339126
#>     Attrib V24    -0.11458528520802776
#>     Attrib V25    -0.2227273340976598
#>     Attrib V26    -0.20371138662709593
#>     Attrib V27    -0.13527031395057956
#>     Attrib V28    -0.039276337982483436
#>     Attrib V29    -0.07980404710646682
#>     Attrib V3    0.09681988070153388
#>     Attrib V30    0.030542237310664043
#>     Attrib V31    -0.39924560932995984
#>     Attrib V32    -0.007602928505238533
#>     Attrib V33    0.16921430091765466
#>     Attrib V34    0.056601674615520965
#>     Attrib V35    0.06877523992105701
#>     Attrib V36    0.01630086679299274
#>     Attrib V37    -0.12531302165958313
#>     Attrib V38    -0.03704060807062367
#>     Attrib V39    0.08967713812667742
#>     Attrib V4    0.15700147526056107
#>     Attrib V40    -0.029172689758623235
#>     Attrib V41    -0.09891922826589412
#>     Attrib V42    -0.10391773438697496
#>     Attrib V43    -0.07912197634528582
#>     Attrib V44    0.07338514414768536
#>     Attrib V45    0.1809263981900064
#>     Attrib V46    0.09294831144201217
#>     Attrib V47    -0.06380522243375593
#>     Attrib V48    0.1920300736572854
#>     Attrib V49    0.21452828759020867
#>     Attrib V5    0.09154644677257333
#>     Attrib V50    -0.08284392981917646
#>     Attrib V51    0.10391806390455985
#>     Attrib V52    0.15810560507802207
#>     Attrib V53    0.13798300166212105
#>     Attrib V54    0.1925004954272205
#>     Attrib V55    0.04556852261901153
#>     Attrib V56    0.026798321133705786
#>     Attrib V57    0.21858192351515024
#>     Attrib V58    0.31215927508589913
#>     Attrib V59    0.32674994459418477
#>     Attrib V6    -0.005012711692840537
#>     Attrib V60    0.3217170452597559
#>     Attrib V7    -0.048836439590634426
#>     Attrib V8    -0.005673898616389641
#>     Attrib V9    0.21259602055058563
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
#>  0.1884058 
```
