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
#>     Threshold    -0.17276681860938478
#>     Node 2    2.568071218806889
#>     Node 3    1.3536624304602496
#>     Node 4    0.5497088592816224
#>     Node 5    -1.5059304895094356
#>     Node 6    1.2954717199207224
#>     Node 7    1.7327548020903263
#>     Node 8    1.0747497353541187
#>     Node 9    1.7067724712973253
#>     Node 10    -1.5978990577252021
#>     Node 11    1.4972568918371678
#>     Node 12    1.8786944150894351
#>     Node 13    0.8689088023993394
#>     Node 14    1.4747933007184284
#>     Node 15    -3.299001421693286
#>     Node 16    -0.3533046288996829
#>     Node 17    0.49687309152108716
#>     Node 18    -0.020712197014251223
#>     Node 19    1.6622748786192805
#>     Node 20    2.0932886973644655
#>     Node 21    -1.8755455544144828
#>     Node 22    1.1880746560808009
#>     Node 23    2.011796801773115
#>     Node 24    -1.4923977967959914
#>     Node 25    3.796583998868405
#>     Node 26    0.35562285026490875
#>     Node 27    1.8046123374914222
#>     Node 28    -3.5084942068188156
#>     Node 29    0.599038628174986
#>     Node 30    -0.9729059176909791
#>     Node 31    1.9627438025807031
#>     Node 32    0.43412631925600675
#> Sigmoid Node 1
#>     Inputs    Weights
#>     Threshold    0.19242612125132294
#>     Node 2    -2.6065722851213478
#>     Node 3    -1.3345427748155643
#>     Node 4    -0.5091162878024386
#>     Node 5    1.5054567199714464
#>     Node 6    -1.2705883963445297
#>     Node 7    -1.7169721373150286
#>     Node 8    -1.104125665010266
#>     Node 9    -1.69837308924771
#>     Node 10    1.5238021976545941
#>     Node 11    -1.4575614084030772
#>     Node 12    -1.9482710200110942
#>     Node 13    -0.8135664708172431
#>     Node 14    -1.4047865666402584
#>     Node 15    3.304553478847614
#>     Node 16    0.3313053216431828
#>     Node 17    -0.4647286430447617
#>     Node 18    0.05793918857248911
#>     Node 19    -1.6540747083950722
#>     Node 20    -2.07653210948298
#>     Node 21    1.9220143423536655
#>     Node 22    -1.2382708821794137
#>     Node 23    -2.0470568589427174
#>     Node 24    1.4669422675639214
#>     Node 25    -3.8164239603550865
#>     Node 26    -0.44036841171772617
#>     Node 27    -1.8413489341523224
#>     Node 28    3.479761066994886
#>     Node 29    -0.6309906877300384
#>     Node 30    1.0422017668388692
#>     Node 31    -1.898758906842591
#>     Node 32    -0.4531820487322763
#> Sigmoid Node 2
#>     Inputs    Weights
#>     Threshold    -0.49747657246632004
#>     Attrib V1    0.1043911051259638
#>     Attrib V10    0.3471355211301629
#>     Attrib V11    0.6700304448711191
#>     Attrib V12    0.39142975936566976
#>     Attrib V13    -0.03516474174400598
#>     Attrib V14    -0.6895993309329933
#>     Attrib V15    -0.6930486619407821
#>     Attrib V16    -0.409590632784343
#>     Attrib V17    0.10603382086222518
#>     Attrib V18    0.41426422027746307
#>     Attrib V19    0.10064454600241453
#>     Attrib V2    -0.3929093795911141
#>     Attrib V20    0.7713564780373151
#>     Attrib V21    1.0344941195521415
#>     Attrib V22    0.644774183721012
#>     Attrib V23    0.2860223478522408
#>     Attrib V24    0.02632260959570654
#>     Attrib V25    -0.7576476980008071
#>     Attrib V26    -0.7596883277306635
#>     Attrib V27    -0.4158098774861098
#>     Attrib V28    -0.8390166385032515
#>     Attrib V29    -0.6057853420955573
#>     Attrib V3    -0.68870807516309
#>     Attrib V30    0.1729923049011559
#>     Attrib V31    -1.189908399439419
#>     Attrib V32    -0.49656983743923555
#>     Attrib V33    0.08115125492113491
#>     Attrib V34    0.05079935725409373
#>     Attrib V35    0.4291541459091517
#>     Attrib V36    -0.20558611099316
#>     Attrib V37    -0.321934454032424
#>     Attrib V38    0.13924959523590916
#>     Attrib V39    0.4777696643615857
#>     Attrib V4    0.581229448649461
#>     Attrib V40    -0.24651022215474153
#>     Attrib V41    0.024575960711452544
#>     Attrib V42    -0.25809124156698615
#>     Attrib V43    0.9447596661428475
#>     Attrib V44    1.1608880006576299
#>     Attrib V45    0.6350088472370778
#>     Attrib V46    0.35199021450012297
#>     Attrib V47    0.3799347538791781
#>     Attrib V48    0.454068243283931
#>     Attrib V49    0.0020242196009679354
#>     Attrib V5    0.20039274195885454
#>     Attrib V50    -1.0801542543591656
#>     Attrib V51    0.21484294438667065
#>     Attrib V52    -0.18737568391823772
#>     Attrib V53    -0.7588727315379895
#>     Attrib V54    0.38545164994739506
#>     Attrib V55    0.3620111193231053
#>     Attrib V56    -0.06264776980554967
#>     Attrib V57    -1.0228544473525427
#>     Attrib V58    0.12396205946082028
#>     Attrib V59    0.5684274102927898
#>     Attrib V6    0.13483949067648357
#>     Attrib V60    0.21360164220577063
#>     Attrib V7    -0.34145256655700484
#>     Attrib V8    -0.047386757612000424
#>     Attrib V9    0.5037680193652626
#> Sigmoid Node 3
#>     Inputs    Weights
#>     Threshold    -0.18402564613896832
#>     Attrib V1    0.19807246665357103
#>     Attrib V10    0.17750558585491732
#>     Attrib V11    0.3035996058397047
#>     Attrib V12    0.18814790092991332
#>     Attrib V13    0.047842065473189546
#>     Attrib V14    -0.34784544903374504
#>     Attrib V15    -0.20668790005464172
#>     Attrib V16    -0.19369261293009238
#>     Attrib V17    0.0502204654274434
#>     Attrib V18    0.225382182091532
#>     Attrib V19    0.10108361337050227
#>     Attrib V2    -0.10030602351110222
#>     Attrib V20    0.4654037513813875
#>     Attrib V21    0.609614904166456
#>     Attrib V22    0.33863635910340906
#>     Attrib V23    0.10152429955861249
#>     Attrib V24    0.014253912656238706
#>     Attrib V25    -0.4420875924188044
#>     Attrib V26    -0.5363784987206726
#>     Attrib V27    -0.33500000686618014
#>     Attrib V28    -0.4620536730613599
#>     Attrib V29    -0.35489677139287235
#>     Attrib V3    -0.37716891265501395
#>     Attrib V30    0.07751460491208362
#>     Attrib V31    -0.6637956563451128
#>     Attrib V32    -0.21484806559288788
#>     Attrib V33    0.08228056115273168
#>     Attrib V34    -0.11677021733838878
#>     Attrib V35    0.15252510956290188
#>     Attrib V36    -0.25781506948344085
#>     Attrib V37    -0.2470120687793551
#>     Attrib V38    0.014572035614380224
#>     Attrib V39    0.24737710960954234
#>     Attrib V4    0.4142226776657039
#>     Attrib V40    -0.20576808490762646
#>     Attrib V41    -4.2301874627596944E-5
#>     Attrib V42    -0.16200292646551281
#>     Attrib V43    0.4659665760557813
#>     Attrib V44    0.594102061867695
#>     Attrib V45    0.2640628787177074
#>     Attrib V46    0.12434498066233055
#>     Attrib V47    0.26132807126797164
#>     Attrib V48    0.2685469491346246
#>     Attrib V49    -0.01625257841534355
#>     Attrib V5    0.17179500508502168
#>     Attrib V50    -0.5002895346418965
#>     Attrib V51    0.15629472617281082
#>     Attrib V52    -0.07313229697049799
#>     Attrib V53    -0.3319857278297932
#>     Attrib V54    0.36806604158518824
#>     Attrib V55    0.21012545817056247
#>     Attrib V56    -0.00901705778720017
#>     Attrib V57    -0.4363599451048692
#>     Attrib V58    0.15120179888960122
#>     Attrib V59    0.4146691585126748
#>     Attrib V6    0.06993037711390042
#>     Attrib V60    0.10271611487504548
#>     Attrib V7    -0.21126486166611505
#>     Attrib V8    0.04336130983192618
#>     Attrib V9    0.2463596273574605
#> Sigmoid Node 4
#>     Inputs    Weights
#>     Threshold    -0.12625440789150527
#>     Attrib V1    0.0785394145667726
#>     Attrib V10    0.05609433488270604
#>     Attrib V11    0.13031717368590615
#>     Attrib V12    0.08351624467785798
#>     Attrib V13    0.05570164820635334
#>     Attrib V14    -0.06787269445184343
#>     Attrib V15    0.00892278029927439
#>     Attrib V16    -0.04062926387119063
#>     Attrib V17    0.055833077222891075
#>     Attrib V18    0.1265097358852707
#>     Attrib V19    0.06244600378312491
#>     Attrib V2    -0.05966469549261944
#>     Attrib V20    0.23065199784918933
#>     Attrib V21    0.3325115711403455
#>     Attrib V22    0.09429610085701023
#>     Attrib V23    0.031342393009903255
#>     Attrib V24    0.007788018388061046
#>     Attrib V25    -0.22924367154295566
#>     Attrib V26    -0.25252405468123573
#>     Attrib V27    -0.20161354399366727
#>     Attrib V28    -0.1580309173924489
#>     Attrib V29    -0.07298206732758347
#>     Attrib V3    -0.10919466203614002
#>     Attrib V30    0.021671012097586786
#>     Attrib V31    -0.25444162932487
#>     Attrib V32    -0.0937873834066015
#>     Attrib V33    0.027420782924779497
#>     Attrib V34    -0.02787496063806382
#>     Attrib V35    0.06521436336848067
#>     Attrib V36    -0.1470484204615841
#>     Attrib V37    -0.1217850958303205
#>     Attrib V38    -0.0172584262025058
#>     Attrib V39    0.10728805058485956
#>     Attrib V4    0.1646728221397032
#>     Attrib V40    -0.09050126245638912
#>     Attrib V41    -0.0345472928938886
#>     Attrib V42    -0.06702614935096614
#>     Attrib V43    0.13961398929701394
#>     Attrib V44    0.20651420741904195
#>     Attrib V45    0.14246045305565455
#>     Attrib V46    0.02405103949588234
#>     Attrib V47    0.08099217184336698
#>     Attrib V48    0.12954776868159176
#>     Attrib V49    0.02479318368589013
#>     Attrib V5    0.14578085682008088
#>     Attrib V50    -0.16226723188975717
#>     Attrib V51    0.12263299472271338
#>     Attrib V52    -0.01884638637467766
#>     Attrib V53    -0.04981705900176448
#>     Attrib V54    0.10632713387373356
#>     Attrib V55    0.08390941460865248
#>     Attrib V56    0.012846597818318097
#>     Attrib V57    -0.13428476823917987
#>     Attrib V58    0.045773031640127713
#>     Attrib V59    0.16237525498491476
#>     Attrib V6    0.01636499745056073
#>     Attrib V60    0.030885164518281563
#>     Attrib V7    -0.06622104682261797
#>     Attrib V8    -0.008864934476898826
#>     Attrib V9    0.13404126417458617
#> Sigmoid Node 5
#>     Inputs    Weights
#>     Threshold    -0.2624812442525836
#>     Attrib V1    -0.19103327115390697
#>     Attrib V10    -0.3313451748929818
#>     Attrib V11    -0.5591044787061129
#>     Attrib V12    -0.5945102545351695
#>     Attrib V13    -0.07578163986729888
#>     Attrib V14    0.8263594778479401
#>     Attrib V15    0.453359388792749
#>     Attrib V16    0.3572252544165051
#>     Attrib V17    0.14526809461077875
#>     Attrib V18    -0.2522099695766183
#>     Attrib V19    0.19770709308676027
#>     Attrib V2    0.29356710763408145
#>     Attrib V20    -0.15043659308128918
#>     Attrib V21    -0.4839872470840961
#>     Attrib V22    -0.07824152679471633
#>     Attrib V23    -0.09924741318421947
#>     Attrib V24    -0.3952500619667463
#>     Attrib V25    0.32914084193729837
#>     Attrib V26    0.3068845651832558
#>     Attrib V27    -0.06343610294657415
#>     Attrib V28    -0.05565053774397474
#>     Attrib V29    -0.05802973458098474
#>     Attrib V3    0.6530236045106789
#>     Attrib V30    -0.14436130174024067
#>     Attrib V31    0.6557370301376371
#>     Attrib V32    0.06239238493083892
#>     Attrib V33    -0.09558270769799207
#>     Attrib V34    0.2432914053648411
#>     Attrib V35    0.062387372486567526
#>     Attrib V36    0.8804995170377049
#>     Attrib V37    0.45138859330040426
#>     Attrib V38    0.1777800838702981
#>     Attrib V39    -0.04357911934605271
#>     Attrib V4    -0.5870637839463596
#>     Attrib V40    0.37423725881211184
#>     Attrib V41    -0.46685307566505435
#>     Attrib V42    0.06699555721158902
#>     Attrib V43    -0.5826801256138463
#>     Attrib V44    -0.606789591800931
#>     Attrib V45    -0.18927790662921842
#>     Attrib V46    -0.323781861158982
#>     Attrib V47    -0.5995507785210039
#>     Attrib V48    -0.6734889804738112
#>     Attrib V49    -0.053664228715170674
#>     Attrib V5    -0.4600473780294605
#>     Attrib V50    0.7051404695795279
#>     Attrib V51    -0.41033013989753125
#>     Attrib V52    -0.06790467316861504
#>     Attrib V53    0.18040825556894047
#>     Attrib V54    0.031209304718955267
#>     Attrib V55    0.19301625107925485
#>     Attrib V56    0.3304533924302948
#>     Attrib V57    0.5911844034479672
#>     Attrib V58    -0.014850041005036629
#>     Attrib V59    -0.42043538594218666
#>     Attrib V6    -0.3405894689419766
#>     Attrib V60    0.10691384790835169
#>     Attrib V7    0.280234256961646
#>     Attrib V8    0.19562994139829068
#>     Attrib V9    -0.37754657180328577
#> Sigmoid Node 6
#>     Inputs    Weights
#>     Threshold    -0.09427964520988413
#>     Attrib V1    0.21001481665142796
#>     Attrib V10    0.1671632656581447
#>     Attrib V11    0.3428147322824642
#>     Attrib V12    0.24474925464299258
#>     Attrib V13    -0.015163880073716475
#>     Attrib V14    -0.4209171406757178
#>     Attrib V15    -0.2672992591828705
#>     Attrib V16    -0.11262465310666682
#>     Attrib V17    0.07696440030901076
#>     Attrib V18    0.3197618854058646
#>     Attrib V19    0.028792378013393582
#>     Attrib V2    -0.1584000408939938
#>     Attrib V20    0.4259662516409162
#>     Attrib V21    0.6658862632129364
#>     Attrib V22    0.31609069885738295
#>     Attrib V23    0.14377936107406317
#>     Attrib V24    0.16542173867610152
#>     Attrib V25    -0.30038947825392676
#>     Attrib V26    -0.42158560208733004
#>     Attrib V27    -0.217299919982225
#>     Attrib V28    -0.43193526460281
#>     Attrib V29    -0.3046792555472635
#>     Attrib V3    -0.42528191842700136
#>     Attrib V30    0.06917980866068922
#>     Attrib V31    -0.6394240333464791
#>     Attrib V32    -0.18178585446969156
#>     Attrib V33    0.0671138084427418
#>     Attrib V34    -0.11179412499947163
#>     Attrib V35    0.16743618688202333
#>     Attrib V36    -0.28601025018011805
#>     Attrib V37    -0.20719567976796008
#>     Attrib V38    0.046858609896532614
#>     Attrib V39    0.19891696454279112
#>     Attrib V4    0.32311057227448364
#>     Attrib V40    -0.2556968085125583
#>     Attrib V41    0.06174713341423811
#>     Attrib V42    -0.14907645438126746
#>     Attrib V43    0.4805775775601612
#>     Attrib V44    0.5741847473711307
#>     Attrib V45    0.2879935156263227
#>     Attrib V46    0.14896870635241144
#>     Attrib V47    0.2182744923325825
#>     Attrib V48    0.246352639076235
#>     Attrib V49    -0.017361988521991674
#>     Attrib V5    0.1497671748170437
#>     Attrib V50    -0.44928456854202187
#>     Attrib V51    0.18045785823650123
#>     Attrib V52    -0.09881318836747408
#>     Attrib V53    -0.19405777677897867
#>     Attrib V54    0.2486399115623031
#>     Attrib V55    0.08908702081639193
#>     Attrib V56    -0.029719231822250985
#>     Attrib V57    -0.40308393837522044
#>     Attrib V58    0.11696089294053655
#>     Attrib V59    0.39495666409430824
#>     Attrib V6    0.1692663708953688
#>     Attrib V60    0.13358119258148105
#>     Attrib V7    -0.16024892845535685
#>     Attrib V8    0.050562996997684025
#>     Attrib V9    0.35094586857092275
#> Sigmoid Node 7
#>     Inputs    Weights
#>     Threshold    0.292124226132511
#>     Attrib V1    0.3012400080998784
#>     Attrib V10    0.43095677964151313
#>     Attrib V11    0.6216541960916755
#>     Attrib V12    0.3398479053205132
#>     Attrib V13    -0.09461030358961695
#>     Attrib V14    -0.7654505770163398
#>     Attrib V15    -0.4991769531438093
#>     Attrib V16    -0.3847618561681674
#>     Attrib V17    -0.23718376044573558
#>     Attrib V18    0.12375829548281259
#>     Attrib V19    -0.2989821523938952
#>     Attrib V2    -0.11384712941327921
#>     Attrib V20    -0.022023745413756343
#>     Attrib V21    0.4526010684158804
#>     Attrib V22    0.07565223332446162
#>     Attrib V23    0.28438310071284345
#>     Attrib V24    0.5024153774581177
#>     Attrib V25    -0.07696979228608883
#>     Attrib V26    0.22572820500003948
#>     Attrib V27    0.5838105319556123
#>     Attrib V28    0.5028238903970192
#>     Attrib V29    0.36004353290141056
#>     Attrib V3    -0.45597494687050566
#>     Attrib V30    0.33807713488447344
#>     Attrib V31    -0.4106644665504931
#>     Attrib V32    -0.06971082837451294
#>     Attrib V33    0.06726179729031237
#>     Attrib V34    -0.3076645093332042
#>     Attrib V35    0.02903984494766649
#>     Attrib V36    -0.6810659693995733
#>     Attrib V37    -0.23611324992952082
#>     Attrib V38    -0.21727431678493112
#>     Attrib V39    -0.13310432754411392
#>     Attrib V4    0.5279768613770552
#>     Attrib V40    -0.2032145157069635
#>     Attrib V41    0.6927218378341855
#>     Attrib V42    0.12840135200526626
#>     Attrib V43    0.5660809992788991
#>     Attrib V44    0.764145244983012
#>     Attrib V45    0.3129273455467453
#>     Attrib V46    0.43133960054392184
#>     Attrib V47    0.7161198795935461
#>     Attrib V48    0.7250426092645462
#>     Attrib V49    0.20405490569373314
#>     Attrib V5    0.5389541373008699
#>     Attrib V50    -0.36807273723095824
#>     Attrib V51    0.4776638287362088
#>     Attrib V52    0.24057062272585292
#>     Attrib V53    0.003814127777107941
#>     Attrib V54    -0.24639913631333227
#>     Attrib V55    -0.3264518682837939
#>     Attrib V56    -0.45860226188021463
#>     Attrib V57    -0.5397575065102296
#>     Attrib V58    -0.031468223500893705
#>     Attrib V59    0.38829866095786875
#>     Attrib V6    0.4852646821552207
#>     Attrib V60    0.0594185309054702
#>     Attrib V7    -0.0943364766282486
#>     Attrib V8    -0.23829118071802183
#>     Attrib V9    0.5135014483958268
#> Sigmoid Node 8
#>     Inputs    Weights
#>     Threshold    0.12289809604168912
#>     Attrib V1    0.18240226062327836
#>     Attrib V10    0.28019472348116575
#>     Attrib V11    0.39934734599337174
#>     Attrib V12    0.2202769149382138
#>     Attrib V13    -0.04034437984572931
#>     Attrib V14    -0.5854339444819224
#>     Attrib V15    -0.31314767151054
#>     Attrib V16    -0.20804435464037252
#>     Attrib V17    -0.09205014981368412
#>     Attrib V18    0.09461642165345986
#>     Attrib V19    -0.12440395431757828
#>     Attrib V2    -0.12818037569607182
#>     Attrib V20    0.14675761422798947
#>     Attrib V21    0.46932965403282184
#>     Attrib V22    0.1274843764789192
#>     Attrib V23    0.12872219101784702
#>     Attrib V24    0.28905667957105524
#>     Attrib V25    -0.18930553537743844
#>     Attrib V26    -0.10458325378495571
#>     Attrib V27    0.09307707581406792
#>     Attrib V28    0.016177946389473136
#>     Attrib V29    0.05100738723434112
#>     Attrib V3    -0.389015162217984
#>     Attrib V30    0.24074476645616902
#>     Attrib V31    -0.4437863837506013
#>     Attrib V32    -0.09707466370179513
#>     Attrib V33    0.08213822863962231
#>     Attrib V34    -0.1548501788076738
#>     Attrib V35    0.06688684596031924
#>     Attrib V36    -0.383579031186003
#>     Attrib V37    -0.20766611674083404
#>     Attrib V38    -0.028241856733188818
#>     Attrib V39    0.03260259761918628
#>     Attrib V4    0.40802037242581324
#>     Attrib V40    -0.24664259113697098
#>     Attrib V41    0.24305941408118073
#>     Attrib V42    -0.14267977830891068
#>     Attrib V43    0.38691088745975966
#>     Attrib V44    0.5709797078931048
#>     Attrib V45    0.240618691051222
#>     Attrib V46    0.22600495521400746
#>     Attrib V47    0.36937695637707607
#>     Attrib V48    0.42339612829779727
#>     Attrib V49    0.045630874083500625
#>     Attrib V5    0.2739607763273119
#>     Attrib V50    -0.4779970716980171
#>     Attrib V51    0.22341246812268264
#>     Attrib V52    -0.00221339291635035
#>     Attrib V53    -0.10837570751149558
#>     Attrib V54    -0.02322300469674149
#>     Attrib V55    -0.12424778488213285
#>     Attrib V56    -0.24573102963167745
#>     Attrib V57    -0.40365630474911895
#>     Attrib V58    -0.044743958797049864
#>     Attrib V59    0.30114838601377986
#>     Attrib V6    0.20078149612493093
#>     Attrib V60    0.03366166915999474
#>     Attrib V7    -0.1316346819384446
#>     Attrib V8    -0.10076141926733398
#>     Attrib V9    0.32729500035171477
#> Sigmoid Node 9
#>     Inputs    Weights
#>     Threshold    0.16526206642774205
#>     Attrib V1    0.1909760893474952
#>     Attrib V10    0.5615820890291814
#>     Attrib V11    0.6098717066202217
#>     Attrib V12    0.47412163166812316
#>     Attrib V13    0.03197105911593816
#>     Attrib V14    -0.7403415296509236
#>     Attrib V15    -0.4572685001695325
#>     Attrib V16    -0.35554784871653144
#>     Attrib V17    -0.19297001551021456
#>     Attrib V18    0.10741517227717245
#>     Attrib V19    -0.39719871395218065
#>     Attrib V2    -0.17461785488098416
#>     Attrib V20    -0.23191353774255027
#>     Attrib V21    0.2920052461962141
#>     Attrib V22    0.05420223774367762
#>     Attrib V23    0.3030968842594025
#>     Attrib V24    0.6675881021624323
#>     Attrib V25    0.22213092749692406
#>     Attrib V26    0.4015606388637865
#>     Attrib V27    0.6679005777254374
#>     Attrib V28    0.48602016194243863
#>     Attrib V29    0.1511133142899018
#>     Attrib V3    -0.4460681774438294
#>     Attrib V30    0.2369886466432718
#>     Attrib V31    -0.3000100320374123
#>     Attrib V32    0.06550013872922957
#>     Attrib V33    0.10478729434475371
#>     Attrib V34    -0.2167298311524221
#>     Attrib V35    0.014325561666925682
#>     Attrib V36    -0.6243492448520418
#>     Attrib V37    -0.2900580886776772
#>     Attrib V38    -0.25642989273044253
#>     Attrib V39    -0.11304730971070391
#>     Attrib V4    0.3254972694393776
#>     Attrib V40    -0.22019567604188459
#>     Attrib V41    0.6519007731608779
#>     Attrib V42    0.09627586890032021
#>     Attrib V43    0.5681019594236703
#>     Attrib V44    0.6751779752754464
#>     Attrib V45    0.28905288355587605
#>     Attrib V46    0.43495321869809506
#>     Attrib V47    0.6880667945797555
#>     Attrib V48    0.6661697221251773
#>     Attrib V49    0.2468978628018673
#>     Attrib V5    0.508129095654049
#>     Attrib V50    -0.2923573157861667
#>     Attrib V51    0.5231076868459646
#>     Attrib V52    0.29231441109546696
#>     Attrib V53    0.1473360287738952
#>     Attrib V54    -0.27839531033476506
#>     Attrib V55    -0.28347948124734923
#>     Attrib V56    -0.39784705054863684
#>     Attrib V57    -0.4644621212821888
#>     Attrib V58    0.01496371646810164
#>     Attrib V59    0.31637194871981966
#>     Attrib V6    0.5114608297570563
#>     Attrib V60    0.03996713372651237
#>     Attrib V7    -0.01467455534675979
#>     Attrib V8    -0.1646187374839123
#>     Attrib V9    0.5034207041246155
#> Sigmoid Node 10
#>     Inputs    Weights
#>     Threshold    -0.26950194938267447
#>     Attrib V1    -0.1367643884974645
#>     Attrib V10    -0.3908923508199686
#>     Attrib V11    -0.5577884867139961
#>     Attrib V12    -0.49981379553059646
#>     Attrib V13    0.04065714537926882
#>     Attrib V14    0.8904319561916901
#>     Attrib V15    0.4823654522387794
#>     Attrib V16    0.4504854298902536
#>     Attrib V17    0.13577792538341485
#>     Attrib V18    -0.17748222359250124
#>     Attrib V19    0.2522205087377871
#>     Attrib V2    0.2190553143930676
#>     Attrib V20    0.030120506138368714
#>     Attrib V21    -0.38892302376250537
#>     Attrib V22    -0.13121210739133587
#>     Attrib V23    -0.23400757947890036
#>     Attrib V24    -0.521033030920844
#>     Attrib V25    0.10160745383816912
#>     Attrib V26    0.05501186339205896
#>     Attrib V27    -0.33595378201839954
#>     Attrib V28    -0.2612725799011816
#>     Attrib V29    -0.20207770395401442
#>     Attrib V3    0.5458064120188992
#>     Attrib V30    -0.18033778049270113
#>     Attrib V31    0.5474198186902024
#>     Attrib V32    -0.05399880929026819
#>     Attrib V33    -0.07255613380433704
#>     Attrib V34    0.33530581653970354
#>     Attrib V35    0.10165830015603053
#>     Attrib V36    0.8480616494208373
#>     Attrib V37    0.4198878611081391
#>     Attrib V38    0.2722089934814258
#>     Attrib V39    0.04241727535229353
#>     Attrib V4    -0.602946965911991
#>     Attrib V40    0.30905228864634804
#>     Attrib V41    -0.5803431967213037
#>     Attrib V42    -0.12306693212881506
#>     Attrib V43    -0.6894722864695244
#>     Attrib V44    -0.752818387923676
#>     Attrib V45    -0.1653950506298226
#>     Attrib V46    -0.3571976126019984
#>     Attrib V47    -0.6874270631594652
#>     Attrib V48    -0.7633698473364704
#>     Attrib V49    -0.15695534527734412
#>     Attrib V5    -0.5806675296385193
#>     Attrib V50    0.551628050674577
#>     Attrib V51    -0.4815197252013627
#>     Attrib V52    -0.1894165911030939
#>     Attrib V53    0.12018629349473327
#>     Attrib V54    0.21079812161225195
#>     Attrib V55    0.2709214293929551
#>     Attrib V56    0.2538875771515292
#>     Attrib V57    0.5168221113064042
#>     Attrib V58    -0.0025021867119393165
#>     Attrib V59    -0.4776704527601274
#>     Attrib V6    -0.42628002474683213
#>     Attrib V60    -0.0019447810403293237
#>     Attrib V7    0.23307026885733081
#>     Attrib V8    0.24675332151742513
#>     Attrib V9    -0.4248814911757006
#> Sigmoid Node 11
#>     Inputs    Weights
#>     Threshold    -0.28383739456000595
#>     Attrib V1    0.14547472314014262
#>     Attrib V10    0.16768542163531283
#>     Attrib V11    0.34325837558226546
#>     Attrib V12    0.21617532986148427
#>     Attrib V13    -0.06558281873488224
#>     Attrib V14    -0.3997012071049822
#>     Attrib V15    -0.30362271059385587
#>     Attrib V16    -0.16611549434441072
#>     Attrib V17    0.13292506625878964
#>     Attrib V18    0.2886767672641101
#>     Attrib V19    0.06415361139400154
#>     Attrib V2    -0.2032118805396414
#>     Attrib V20    0.5293400210028311
#>     Attrib V21    0.6430066643563244
#>     Attrib V22    0.3302507292469675
#>     Attrib V23    0.12958166970284454
#>     Attrib V24    0.04152461147246382
#>     Attrib V25    -0.41309103960346444
#>     Attrib V26    -0.5752576973946697
#>     Attrib V27    -0.40417215542405016
#>     Attrib V28    -0.6089401713977973
#>     Attrib V29    -0.4656504233791776
#>     Attrib V3    -0.4354356923640485
#>     Attrib V30    0.008593428424537352
#>     Attrib V31    -0.7138808566771332
#>     Attrib V32    -0.26936140341380116
#>     Attrib V33    0.0809671616812784
#>     Attrib V34    0.02849118698323747
#>     Attrib V35    0.23920028700878504
#>     Attrib V36    -0.18612070230888636
#>     Attrib V37    -0.24802486680928393
#>     Attrib V38    0.09656002863250318
#>     Attrib V39    0.25786919168840616
#>     Attrib V4    0.32821920178699765
#>     Attrib V40    -0.1866297577481581
#>     Attrib V41    -0.055769215487307025
#>     Attrib V42    -0.19178447112011437
#>     Attrib V43    0.4922078662447317
#>     Attrib V44    0.6128319453712935
#>     Attrib V45    0.34312262344479494
#>     Attrib V46    0.15726302778123324
#>     Attrib V47    0.25732154709453586
#>     Attrib V48    0.2983683249522928
#>     Attrib V49    -0.016010625161577186
#>     Attrib V5    0.15742618087756566
#>     Attrib V50    -0.5205558398192637
#>     Attrib V51    0.22709743774722208
#>     Attrib V52    -0.12931916667829213
#>     Attrib V53    -0.33893489336067223
#>     Attrib V54    0.3844936832645242
#>     Attrib V55    0.22977670438785847
#>     Attrib V56    0.023982328150760505
#>     Attrib V57    -0.45044964445855307
#>     Attrib V58    0.14558783829706365
#>     Attrib V59    0.31634622359236925
#>     Attrib V6    0.14156694968299674
#>     Attrib V60    0.145415769455324
#>     Attrib V7    -0.21951985677809202
#>     Attrib V8    0.042705791117341095
#>     Attrib V9    0.3142613948138262
#> Sigmoid Node 12
#>     Inputs    Weights
#>     Threshold    -0.22968423164548854
#>     Attrib V1    0.15263661118853897
#>     Attrib V10    0.2084522423086157
#>     Attrib V11    0.5593929816172867
#>     Attrib V12    0.276607432790189
#>     Attrib V13    0.007673827533777152
#>     Attrib V14    -0.560043580034167
#>     Attrib V15    -0.5199266043529278
#>     Attrib V16    -0.2998200422424013
#>     Attrib V17    0.0630423274217869
#>     Attrib V18    0.3284492014300286
#>     Attrib V19    0.1308738189348599
#>     Attrib V2    -0.20244237417733307
#>     Attrib V20    0.5834365719083793
#>     Attrib V21    0.8340338002960658
#>     Attrib V22    0.5182476106778686
#>     Attrib V23    0.2181007439497311
#>     Attrib V24    0.036909313904913
#>     Attrib V25    -0.6262485705158111
#>     Attrib V26    -0.6532480419656373
#>     Attrib V27    -0.3152358898153006
#>     Attrib V28    -0.6579240380321737
#>     Attrib V29    -0.42608806143520517
#>     Attrib V3    -0.6072205450498094
#>     Attrib V30    0.07855628598262662
#>     Attrib V31    -0.9560546524202008
#>     Attrib V32    -0.38482545480972186
#>     Attrib V33    0.11428527635601712
#>     Attrib V34    -0.022334361344576628
#>     Attrib V35    0.3070226237898596
#>     Attrib V36    -0.23672781306145324
#>     Attrib V37    -0.2836940149181194
#>     Attrib V38    0.11752875238866847
#>     Attrib V39    0.32779020803753584
#>     Attrib V4    0.5541191532823628
#>     Attrib V40    -0.2328420361400365
#>     Attrib V41    0.014814728736578433
#>     Attrib V42    -0.2537234711954779
#>     Attrib V43    0.7546035619039708
#>     Attrib V44    0.830593145761482
#>     Attrib V45    0.4772979466700565
#>     Attrib V46    0.29233721422848474
#>     Attrib V47    0.31852700648612714
#>     Attrib V48    0.4177471884278604
#>     Attrib V49    -0.01765948491186195
#>     Attrib V5    0.20168634718931922
#>     Attrib V50    -0.8093514458021639
#>     Attrib V51    0.22338969662229316
#>     Attrib V52    -0.11655707829784018
#>     Attrib V53    -0.48439295569736973
#>     Attrib V54    0.3599730311583648
#>     Attrib V55    0.22465659903907934
#>     Attrib V56    -0.04966632026207395
#>     Attrib V57    -0.6946846419857244
#>     Attrib V58    0.14293786942107622
#>     Attrib V59    0.511381140302275
#>     Attrib V6    0.11509755600053263
#>     Attrib V60    0.15080401263579524
#>     Attrib V7    -0.26281298376347795
#>     Attrib V8    -0.020732026274920597
#>     Attrib V9    0.40697387629714143
#> Sigmoid Node 13
#>     Inputs    Weights
#>     Threshold    -0.19792516564461715
#>     Attrib V1    0.13689034246410756
#>     Attrib V10    0.06457522662545681
#>     Attrib V11    0.1831343168822376
#>     Attrib V12    0.09835000930525628
#>     Attrib V13    0.07499283117105714
#>     Attrib V14    -0.1811858940451615
#>     Attrib V15    -0.10701758727637095
#>     Attrib V16    -0.0751049827656925
#>     Attrib V17    0.11866655477753318
#>     Attrib V18    0.22116908707350744
#>     Attrib V19    0.0584001945828668
#>     Attrib V2    -0.09411045930090862
#>     Attrib V20    0.343175676123638
#>     Attrib V21    0.4472021134061148
#>     Attrib V22    0.17820329843284555
#>     Attrib V23    0.09163627364459001
#>     Attrib V24    0.04763910243987811
#>     Attrib V25    -0.23758214364959016
#>     Attrib V26    -0.3888337785655213
#>     Attrib V27    -0.22488482779425376
#>     Attrib V28    -0.3679287725541764
#>     Attrib V29    -0.1990403235555355
#>     Attrib V3    -0.18138647829151303
#>     Attrib V30    0.012302775461845357
#>     Attrib V31    -0.45172475369179604
#>     Attrib V32    -0.13568195072487732
#>     Attrib V33    0.021374441209958236
#>     Attrib V34    -0.0015495583413496375
#>     Attrib V35    0.08923301269465382
#>     Attrib V36    -0.16994865818584765
#>     Attrib V37    -0.13055986593875166
#>     Attrib V38    0.03227734744134822
#>     Attrib V39    0.19191732029951436
#>     Attrib V4    0.2208393491241322
#>     Attrib V40    -0.11417455068578855
#>     Attrib V41    -0.01932988318995309
#>     Attrib V42    -0.131606449013959
#>     Attrib V43    0.22493016355127313
#>     Attrib V44    0.30292172169699677
#>     Attrib V45    0.10890119402961962
#>     Attrib V46    0.09886404726473189
#>     Attrib V47    0.1608812420382266
#>     Attrib V48    0.13790384229628386
#>     Attrib V49    0.020805369676222655
#>     Attrib V5    0.1263727775471713
#>     Attrib V50    -0.2938083453776266
#>     Attrib V51    0.10042740270221927
#>     Attrib V52    -0.07411475694277425
#>     Attrib V53    -0.12591529706229607
#>     Attrib V54    0.21734443547841628
#>     Attrib V55    0.12046893666073234
#>     Attrib V56    0.004524726817608281
#>     Attrib V57    -0.21459119348986339
#>     Attrib V58    0.08186906024888524
#>     Attrib V59    0.26741418374480935
#>     Attrib V6    0.10717590628957381
#>     Attrib V60    0.13944739881658838
#>     Attrib V7    -0.04337211177882405
#>     Attrib V8    0.00533299049073713
#>     Attrib V9    0.16784988175446075
#> Sigmoid Node 14
#>     Inputs    Weights
#>     Threshold    -0.15320456766363783
#>     Attrib V1    0.24062682454890574
#>     Attrib V10    0.22896633165324703
#>     Attrib V11    0.44081878908113836
#>     Attrib V12    0.2632311397725737
#>     Attrib V13    -8.537740951736246E-4
#>     Attrib V14    -0.48668502629266186
#>     Attrib V15    -0.2899815847832367
#>     Attrib V16    -0.2361391898052755
#>     Attrib V17    0.0710205294306247
#>     Attrib V18    0.28304829374387225
#>     Attrib V19    0.019208577963381684
#>     Attrib V2    -0.1393319844769272
#>     Attrib V20    0.4349585702252121
#>     Attrib V21    0.6317710249334142
#>     Attrib V22    0.3104032827137735
#>     Attrib V23    0.1649879975693113
#>     Attrib V24    0.0677379363825226
#>     Attrib V25    -0.41389572067116526
#>     Attrib V26    -0.4591125559241479
#>     Attrib V27    -0.3118179214174438
#>     Attrib V28    -0.5363513688594577
#>     Attrib V29    -0.4124837061568773
#>     Attrib V3    -0.4955823571068543
#>     Attrib V30    0.048608994057510395
#>     Attrib V31    -0.6619324739200938
#>     Attrib V32    -0.2233101549688055
#>     Attrib V33    0.11191974029938644
#>     Attrib V34    -0.08169105406725992
#>     Attrib V35    0.22385218379977148
#>     Attrib V36    -0.28519831623187514
#>     Attrib V37    -0.2265981463868454
#>     Attrib V38    -6.147910231540101E-4
#>     Attrib V39    0.2227123819888098
#>     Attrib V4    0.400222487433796
#>     Attrib V40    -0.2512583651456655
#>     Attrib V41    -0.009334999710584532
#>     Attrib V42    -0.2304055058952106
#>     Attrib V43    0.48310013082323683
#>     Attrib V44    0.6470584381702076
#>     Attrib V45    0.2442906405573133
#>     Attrib V46    0.18347758571517983
#>     Attrib V47    0.2582636681731751
#>     Attrib V48    0.3673554598142928
#>     Attrib V49    0.04552908271776528
#>     Attrib V5    0.1508028481925234
#>     Attrib V50    -0.5449274616135895
#>     Attrib V51    0.1763123951053559
#>     Attrib V52    -0.10230206814933195
#>     Attrib V53    -0.34040588913523157
#>     Attrib V54    0.34328136385868296
#>     Attrib V55    0.17896121441943894
#>     Attrib V56    -0.04564848815500786
#>     Attrib V57    -0.4888130700138149
#>     Attrib V58    0.12515019474746436
#>     Attrib V59    0.38844091109422946
#>     Attrib V6    0.12139671616515207
#>     Attrib V60    0.14782147714142743
#>     Attrib V7    -0.1940815504401106
#>     Attrib V8    -0.040419907019586095
#>     Attrib V9    0.3238011731232855
#> Sigmoid Node 15
#>     Inputs    Weights
#>     Threshold    -0.6587674121851909
#>     Attrib V1    -0.3583105317277548
#>     Attrib V10    -0.6184816556262659
#>     Attrib V11    -0.8214648132351516
#>     Attrib V12    -0.7973551252882918
#>     Attrib V13    -0.2719912232789675
#>     Attrib V14    0.8390577556291844
#>     Attrib V15    0.507633175640724
#>     Attrib V16    0.493068677513023
#>     Attrib V17    0.27259498246621866
#>     Attrib V18    -0.3839030750993181
#>     Attrib V19    0.285429953066845
#>     Attrib V2    0.04285508137064083
#>     Attrib V20    0.3200394631227714
#>     Attrib V21    -0.46104780311153415
#>     Attrib V22    -0.12801450746310727
#>     Attrib V23    -0.6434552391934487
#>     Attrib V24    -1.044038889957851
#>     Attrib V25    -0.08516413413856608
#>     Attrib V26    -0.48212473986351667
#>     Attrib V27    -1.3238136994814398
#>     Attrib V28    -1.4132857210945815
#>     Attrib V29    -0.9415411392446822
#>     Attrib V3    0.5132994755936556
#>     Attrib V30    -0.32629167429273204
#>     Attrib V31    0.6493852605399243
#>     Attrib V32    0.07218456642162215
#>     Attrib V33    0.1213664088424046
#>     Attrib V34    0.6243162582972168
#>     Attrib V35    0.05938023650947196
#>     Attrib V36    1.1192184939215162
#>     Attrib V37    0.5329635089124101
#>     Attrib V38    0.39191991498921674
#>     Attrib V39    0.2639923377910099
#>     Attrib V4    -1.0044611055788957
#>     Attrib V40    0.351266319235702
#>     Attrib V41    -1.2567721855809055
#>     Attrib V42    -0.41610007657331355
#>     Attrib V43    -0.8960787442999604
#>     Attrib V44    -1.1856908324107964
#>     Attrib V45    -0.23440292483612987
#>     Attrib V46    -0.5558415973856765
#>     Attrib V47    -1.0462272712423482
#>     Attrib V48    -1.0489192491451207
#>     Attrib V49    -0.4891133681232039
#>     Attrib V5    -1.346981880968821
#>     Attrib V50    0.19331133277348084
#>     Attrib V51    -0.9495503940825024
#>     Attrib V52    -0.5818754159377898
#>     Attrib V53    -0.49892690024744624
#>     Attrib V54    0.5683410746295934
#>     Attrib V55    0.6077165139735018
#>     Attrib V56    0.6974571873748092
#>     Attrib V57    0.5822811388612913
#>     Attrib V58    -0.07420353980189254
#>     Attrib V59    -0.7154322582794401
#>     Attrib V6    -0.9712984738118591
#>     Attrib V60    -0.08936405984800051
#>     Attrib V7    0.028525715192288394
#>     Attrib V8    0.5367953237596388
#>     Attrib V9    -0.4816982903173023
#> Sigmoid Node 16
#>     Inputs    Weights
#>     Threshold    -0.16367134239724446
#>     Attrib V1    -0.03552372146438598
#>     Attrib V10    -0.007378899910805537
#>     Attrib V11    -0.10072835281237627
#>     Attrib V12    -0.09597004960962159
#>     Attrib V13    0.0038918913942034995
#>     Attrib V14    0.09890928613351287
#>     Attrib V15    0.020466456889679643
#>     Attrib V16    0.11941351820406496
#>     Attrib V17    0.10622165741650572
#>     Attrib V18    0.06712401718858908
#>     Attrib V19    0.059775989812778325
#>     Attrib V2    0.044843061187449934
#>     Attrib V20    -0.10948365268036897
#>     Attrib V21    -0.1506447162594612
#>     Attrib V22    -0.017896593721143963
#>     Attrib V23    -0.03432188677655324
#>     Attrib V24    -0.033365160824978486
#>     Attrib V25    0.06357503983804454
#>     Attrib V26    -0.005548803402445461
#>     Attrib V27    -0.07419544576931779
#>     Attrib V28    -0.021469586710197542
#>     Attrib V29    -0.06347333997587042
#>     Attrib V3    0.186966713053897
#>     Attrib V30    -0.08053910823418288
#>     Attrib V31    0.12167712144146396
#>     Attrib V32    0.11316098783446588
#>     Attrib V33    0.03093673799682213
#>     Attrib V34    0.10068003361788863
#>     Attrib V35    0.07237442818472271
#>     Attrib V36    0.2316676578995268
#>     Attrib V37    0.21885871003051832
#>     Attrib V38    0.08063437359245192
#>     Attrib V39    0.010866892026259475
#>     Attrib V4    -0.03679013532041186
#>     Attrib V40    0.1242801464514808
#>     Attrib V41    0.09307364361504356
#>     Attrib V42    0.15806209594517365
#>     Attrib V43    -0.04468193184328803
#>     Attrib V44    -0.07086834129298056
#>     Attrib V45    0.00573223031151332
#>     Attrib V46    0.010590674389095247
#>     Attrib V47    -0.023042241393438502
#>     Attrib V48    -0.0700020447196927
#>     Attrib V49    0.011003475372522586
#>     Attrib V5    -8.844694350289813E-4
#>     Attrib V50    0.2359096157694127
#>     Attrib V51    0.06626264285999241
#>     Attrib V52    0.11611971639778257
#>     Attrib V53    0.16087861887375748
#>     Attrib V54    -0.03156595914708148
#>     Attrib V55    0.039632588377265604
#>     Attrib V56    0.11667219289877488
#>     Attrib V57    0.22959463375584913
#>     Attrib V58    0.09534342371661243
#>     Attrib V59    -0.08725176192033164
#>     Attrib V6    0.05566451350771007
#>     Attrib V60    0.07584868158022506
#>     Attrib V7    0.07542778458878323
#>     Attrib V8    0.03483277398927141
#>     Attrib V9    0.029080654082719003
#> Sigmoid Node 17
#>     Inputs    Weights
#>     Threshold    -0.07070982545033895
#>     Attrib V1    0.11388317164249533
#>     Attrib V10    0.10771979030311482
#>     Attrib V11    0.15851923455551556
#>     Attrib V12    0.060744629276305896
#>     Attrib V13    -0.018990528664243226
#>     Attrib V14    -0.12856793364495162
#>     Attrib V15    0.020226659109998133
#>     Attrib V16    -0.010705522825523454
#>     Attrib V17    0.06921561813085983
#>     Attrib V18    0.1307349671468658
#>     Attrib V19    0.06531400118003017
#>     Attrib V2    0.009282553135475153
#>     Attrib V20    0.15592866276774286
#>     Attrib V21    0.21937202726492433
#>     Attrib V22    0.13756877540113638
#>     Attrib V23    0.006752118888499442
#>     Attrib V24    0.07031066372438467
#>     Attrib V25    -0.17246455190732948
#>     Attrib V26    -0.23495984564387112
#>     Attrib V27    -0.15986374771889056
#>     Attrib V28    -0.2238716439645357
#>     Attrib V29    -0.17607806059989287
#>     Attrib V3    -0.13751687056592382
#>     Attrib V30    0.029473803380568056
#>     Attrib V31    -0.16153182488649215
#>     Attrib V32    -0.09084521244087976
#>     Attrib V33    0.05783948517801524
#>     Attrib V34    -0.0365017466051227
#>     Attrib V35    0.11444335499058543
#>     Attrib V36    -0.12607198759483726
#>     Attrib V37    -0.11772174248149245
#>     Attrib V38    0.05861623782322173
#>     Attrib V39    0.10680107925144634
#>     Attrib V4    0.10934181945524349
#>     Attrib V40    -0.11900860605839411
#>     Attrib V41    0.010948941212213079
#>     Attrib V42    -0.10366018538948221
#>     Attrib V43    0.1814471340766126
#>     Attrib V44    0.19516679296184145
#>     Attrib V45    0.11459672509355168
#>     Attrib V46    0.02111691406821305
#>     Attrib V47    0.042503094676138
#>     Attrib V48    0.1302103993966337
#>     Attrib V49    -0.04363080181465687
#>     Attrib V5    0.07696894206861106
#>     Attrib V50    -0.1670494276853777
#>     Attrib V51    0.08457862604317345
#>     Attrib V52    -0.04314766825203935
#>     Attrib V53    -0.0921509960387355
#>     Attrib V54    0.09582475958390455
#>     Attrib V55    0.11366749539818843
#>     Attrib V56    0.02058410071797752
#>     Attrib V57    -0.07945771443142798
#>     Attrib V58    0.019259692836461766
#>     Attrib V59    0.07964785007103524
#>     Attrib V6    0.07504238017905905
#>     Attrib V60    0.05768174368774688
#>     Attrib V7    -0.08049106215662934
#>     Attrib V8    0.062489577409799414
#>     Attrib V9    0.12339984246625621
#> Sigmoid Node 18
#>     Inputs    Weights
#>     Threshold    -0.19878208933014904
#>     Attrib V1    0.03503704526130018
#>     Attrib V10    0.04794334355868356
#>     Attrib V11    0.014867088927688968
#>     Attrib V12    -0.021356212972038605
#>     Attrib V13    -0.015133984511237911
#>     Attrib V14    0.04156965500330779
#>     Attrib V15    -0.016202340086555897
#>     Attrib V16    0.028834507314402215
#>     Attrib V17    0.009703496810153955
#>     Attrib V18    0.07949347944116995
#>     Attrib V19    -0.022611302661961145
#>     Attrib V2    0.05828764726093886
#>     Attrib V20    0.009324194510149045
#>     Attrib V21    0.02036441309975535
#>     Attrib V22    -0.010171039191311076
#>     Attrib V23    -0.01262139160132548
#>     Attrib V24    -0.033691872864812795
#>     Attrib V25    0.0073297232104262595
#>     Attrib V26    -0.007065639703645093
#>     Attrib V27    -0.034082106989345336
#>     Attrib V28    -0.06904758469556349
#>     Attrib V29    -0.07512496941089337
#>     Attrib V3    0.12378794305406646
#>     Attrib V30    -0.04864893063295801
#>     Attrib V31    0.015614055444406387
#>     Attrib V32    0.032433830841968124
#>     Attrib V33    0.026639058644357463
#>     Attrib V34    0.0681139632756127
#>     Attrib V35    0.056931461483148094
#>     Attrib V36    0.1464286465101844
#>     Attrib V37    0.04973130652369521
#>     Attrib V38    0.02613141984502555
#>     Attrib V39    0.07587210415009252
#>     Attrib V4    -0.015471532059039984
#>     Attrib V40    0.04600924536163014
#>     Attrib V41    0.012509328224819139
#>     Attrib V42    0.04463923700620806
#>     Attrib V43    0.029005208692205835
#>     Attrib V44    0.07765377252520442
#>     Attrib V45    0.0013677569075112035
#>     Attrib V46    0.027708808044843495
#>     Attrib V47    0.09435295928715193
#>     Attrib V48    0.03890223950435247
#>     Attrib V49    0.06823513191801533
#>     Attrib V5    0.0513367275155938
#>     Attrib V50    0.0344460504869021
#>     Attrib V51    0.1164263744065005
#>     Attrib V52    0.060672947660553575
#>     Attrib V53    0.07180067618319094
#>     Attrib V54    -0.008270858710035064
#>     Attrib V55    0.0755605325149905
#>     Attrib V56    0.09944402112473658
#>     Attrib V57    0.05302909277246264
#>     Attrib V58    0.0642954757714801
#>     Attrib V59    0.0419011214428855
#>     Attrib V6    0.04165733408723856
#>     Attrib V60    0.1082917634392871
#>     Attrib V7    0.07679156736879565
#>     Attrib V8    0.08949293617652869
#>     Attrib V9    0.06403149591422273
#> Sigmoid Node 19
#>     Inputs    Weights
#>     Threshold    0.24814598760151904
#>     Attrib V1    0.23769062232735277
#>     Attrib V10    0.42007020858145583
#>     Attrib V11    0.5306773669649668
#>     Attrib V12    0.4280069247178778
#>     Attrib V13    -0.06478957350258294
#>     Attrib V14    -0.7513737799704308
#>     Attrib V15    -0.4318060438469588
#>     Attrib V16    -0.4431521202433223
#>     Attrib V17    -0.22758541033441232
#>     Attrib V18    0.10752772383564609
#>     Attrib V19    -0.2722041341359362
#>     Attrib V2    -0.11564286286387977
#>     Attrib V20    -0.051632430239022885
#>     Attrib V21    0.3847360330561898
#>     Attrib V22    0.10118162099822411
#>     Attrib V23    0.21160251634643767
#>     Attrib V24    0.46983260227472695
#>     Attrib V25    -0.054659724714285415
#>     Attrib V26    0.15028191577359712
#>     Attrib V27    0.5357980225134674
#>     Attrib V28    0.4635399540318774
#>     Attrib V29    0.25703387677212225
#>     Attrib V3    -0.5117602232073045
#>     Attrib V30    0.3529535906135347
#>     Attrib V31    -0.43132647772956884
#>     Attrib V32    -0.07404256265117146
#>     Attrib V33    0.12238528387143667
#>     Attrib V34    -0.2598975517414357
#>     Attrib V35    0.12349778074068377
#>     Attrib V36    -0.6399901459771289
#>     Attrib V37    -0.3360603777980409
#>     Attrib V38    -0.24107364711750023
#>     Attrib V39    -0.10258814450863638
#>     Attrib V4    0.6218108045877255
#>     Attrib V40    -0.2261662460602475
#>     Attrib V41    0.5896328925715936
#>     Attrib V42    0.11959162023642614
#>     Attrib V43    0.5717370049735274
#>     Attrib V44    0.7453098162726727
#>     Attrib V45    0.3740260656245108
#>     Attrib V46    0.3895334654962698
#>     Attrib V47    0.6192935703689361
#>     Attrib V48    0.6986196337659887
#>     Attrib V49    0.23898252971590053
#>     Attrib V5    0.5765833188971584
#>     Attrib V50    -0.4850495836276022
#>     Attrib V51    0.43030716804154423
#>     Attrib V52    0.217370055095698
#>     Attrib V53    -0.0038245421417007364
#>     Attrib V54    -0.20558346949616155
#>     Attrib V55    -0.2682367252329666
#>     Attrib V56    -0.45071426788304414
#>     Attrib V57    -0.6339407180301266
#>     Attrib V58    0.0019837559240012187
#>     Attrib V59    0.3800529478517084
#>     Attrib V6    0.45661779181092965
#>     Attrib V60    0.04523002845676601
#>     Attrib V7    -0.10806622032066211
#>     Attrib V8    -0.2365905376891965
#>     Attrib V9    0.44626132825402043
#> Sigmoid Node 20
#>     Inputs    Weights
#>     Threshold    -0.10850979435829325
#>     Attrib V1    0.2717422773672968
#>     Attrib V10    0.35251325531141053
#>     Attrib V11    0.6346206325664026
#>     Attrib V12    0.4597631286279343
#>     Attrib V13    0.03045389571254728
#>     Attrib V14    -0.7469016309288131
#>     Attrib V15    -0.6022004606874574
#>     Attrib V16    -0.420659588306558
#>     Attrib V17    0.06666985344206455
#>     Attrib V18    0.4214201716568756
#>     Attrib V19    0.05841522635950799
#>     Attrib V2    -0.2610590612168608
#>     Attrib V20    0.6273752807655422
#>     Attrib V21    1.0068761926682657
#>     Attrib V22    0.5640366067065196
#>     Attrib V23    0.30672362380091933
#>     Attrib V24    0.21928789063731943
#>     Attrib V25    -0.5915108391779292
#>     Attrib V26    -0.5537556594510318
#>     Attrib V27    -0.15779214795245877
#>     Attrib V28    -0.530388374549333
#>     Attrib V29    -0.3306092158292259
#>     Attrib V3    -0.7492844961435471
#>     Attrib V30    0.20740967296095594
#>     Attrib V31    -1.0076944967708035
#>     Attrib V32    -0.4104078982079128
#>     Attrib V33    0.03421949680607522
#>     Attrib V34    -0.20383266528355015
#>     Attrib V35    0.2955880074334331
#>     Attrib V36    -0.2933233223752318
#>     Attrib V37    -0.24112373532509662
#>     Attrib V38    0.1415668990548089
#>     Attrib V39    0.33732177486662734
#>     Attrib V4    0.5999441561937594
#>     Attrib V40    -0.32834696597724483
#>     Attrib V41    0.1502985240780624
#>     Attrib V42    -0.29301048561362153
#>     Attrib V43    0.8693426766207616
#>     Attrib V44    1.1088537146143966
#>     Attrib V45    0.542712309611433
#>     Attrib V46    0.23134972567525355
#>     Attrib V47    0.3629559274594693
#>     Attrib V48    0.5178799418277518
#>     Attrib V49    0.03147098112227875
#>     Attrib V5    0.3115130768172893
#>     Attrib V50    -0.8913831612083694
#>     Attrib V51    0.33485292078158857
#>     Attrib V52    -0.11570614629378863
#>     Attrib V53    -0.47505967805977184
#>     Attrib V54    0.30483065168601375
#>     Attrib V55    0.17063708319012977
#>     Attrib V56    -0.16227001025611876
#>     Attrib V57    -0.9023729775461663
#>     Attrib V58    0.09014158961270256
#>     Attrib V59    0.5931717838711547
#>     Attrib V6    0.2518414248125922
#>     Attrib V60    0.12142762040237155
#>     Attrib V7    -0.2697698011200271
#>     Attrib V8    -0.10082190926154173
#>     Attrib V9    0.5041864376916227
#> Sigmoid Node 21
#>     Inputs    Weights
#>     Threshold    -0.2675116739993444
#>     Attrib V1    -0.15864655461339872
#>     Attrib V10    -0.48017077030266053
#>     Attrib V11    -0.6909432015099245
#>     Attrib V12    -0.6264632101809973
#>     Attrib V13    4.1546282194905205E-5
#>     Attrib V14    1.0163255565453644
#>     Attrib V15    0.6319166878850399
#>     Attrib V16    0.5187658384384848
#>     Attrib V17    0.18269072703870187
#>     Attrib V18    -0.2728245591389056
#>     Attrib V19    0.24330873317456905
#>     Attrib V2    0.2598181484537595
#>     Attrib V20    0.03744590823424561
#>     Attrib V21    -0.4422030506239475
#>     Attrib V22    -0.18324354305794016
#>     Attrib V23    -0.35408172666654986
#>     Attrib V24    -0.6052033327692253
#>     Attrib V25    0.15222762057424874
#>     Attrib V26    0.10004854028872363
#>     Attrib V27    -0.4127305035418506
#>     Attrib V28    -0.32954894780941446
#>     Attrib V29    -0.17224340716189188
#>     Attrib V3    0.6377424636211927
#>     Attrib V30    -0.22590169106690253
#>     Attrib V31    0.676325416431682
#>     Attrib V32    -0.017871763051311166
#>     Attrib V33    -0.11657240669317401
#>     Attrib V34    0.3812289811206915
#>     Attrib V35    0.07610066217153243
#>     Attrib V36    0.9879567231328449
#>     Attrib V37    0.523835729500224
#>     Attrib V38    0.26891941547130843
#>     Attrib V39    0.07655148045231175
#>     Attrib V4    -0.6754136180096625
#>     Attrib V40    0.36545607958081006
#>     Attrib V41    -0.705223415825994
#>     Attrib V42    -0.18684760456592686
#>     Attrib V43    -0.8095328161218445
#>     Attrib V44    -0.927235650354197
#>     Attrib V45    -0.25773297916174026
#>     Attrib V46    -0.3928668536456991
#>     Attrib V47    -0.821754428046685
#>     Attrib V48    -0.8754112611464951
#>     Attrib V49    -0.19156689918660202
#>     Attrib V5    -0.7066406691405436
#>     Attrib V50    0.6615575751781475
#>     Attrib V51    -0.5286770987222493
#>     Attrib V52    -0.1731725248160732
#>     Attrib V53    0.11415560589422181
#>     Attrib V54    0.25568319802442135
#>     Attrib V55    0.3539268742003502
#>     Attrib V56    0.3264551502349595
#>     Attrib V57    0.6989683579168497
#>     Attrib V58    0.012717425049511281
#>     Attrib V59    -0.5261133645927913
#>     Attrib V6    -0.5846025351336734
#>     Attrib V60    0.07639812420115809
#>     Attrib V7    0.3005049157251511
#>     Attrib V8    0.2621615254641237
#>     Attrib V9    -0.4528208730227755
#> Sigmoid Node 22
#>     Inputs    Weights
#>     Threshold    -0.2232645847307322
#>     Attrib V1    0.25190480725220954
#>     Attrib V10    0.11723164023356127
#>     Attrib V11    0.24116923260586773
#>     Attrib V12    0.1043595850923701
#>     Attrib V13    -0.023523381000914424
#>     Attrib V14    -0.23173907385702072
#>     Attrib V15    -0.18224085085252778
#>     Attrib V16    -0.042172225202247976
#>     Attrib V17    0.08893002909465106
#>     Attrib V18    0.20555711421197534
#>     Attrib V19    0.05200060388491075
#>     Attrib V2    -0.05767941827218889
#>     Attrib V20    0.4367137981286689
#>     Attrib V21    0.5298038295919645
#>     Attrib V22    0.22337679478804234
#>     Attrib V23    -0.00107945675653465
#>     Attrib V24    0.00526541960137144
#>     Attrib V25    -0.43606138228737984
#>     Attrib V26    -0.5512652173686529
#>     Attrib V27    -0.44442085943835974
#>     Attrib V28    -0.6330128060914125
#>     Attrib V29    -0.3471629449304015
#>     Attrib V3    -0.3163602263912458
#>     Attrib V30    -0.04614581667735229
#>     Attrib V31    -0.5178895514118794
#>     Attrib V32    -0.21950064077155282
#>     Attrib V33    0.04030640684548028
#>     Attrib V34    -0.027158834075191384
#>     Attrib V35    0.11865347998749513
#>     Attrib V36    -0.2004622466194337
#>     Attrib V37    -0.21323122986419296
#>     Attrib V38    0.0036007419382824138
#>     Attrib V39    0.18125009150738836
#>     Attrib V4    0.33604471158860516
#>     Attrib V40    -0.15004564401788525
#>     Attrib V41    -0.11603072386551226
#>     Attrib V42    -0.1906128381635584
#>     Attrib V43    0.400755399933115
#>     Attrib V44    0.3912760237217433
#>     Attrib V45    0.13949179742284998
#>     Attrib V46    0.13340908043554403
#>     Attrib V47    0.13352319499952484
#>     Attrib V48    0.26158218180111287
#>     Attrib V49    0.008057136646613373
#>     Attrib V5    0.14692679642779613
#>     Attrib V50    -0.3897991575758616
#>     Attrib V51    0.13492733130883883
#>     Attrib V52    -0.09007127100817416
#>     Attrib V53    -0.26957604144151737
#>     Attrib V54    0.374261511880822
#>     Attrib V55    0.2451231448165201
#>     Attrib V56    0.08783588665556476
#>     Attrib V57    -0.30285698075761514
#>     Attrib V58    0.17674062867379536
#>     Attrib V59    0.34114925180979633
#>     Attrib V6    0.10443703465336865
#>     Attrib V60    0.18376318074056802
#>     Attrib V7    -0.11289794383526539
#>     Attrib V8    -0.00398679270066874
#>     Attrib V9    0.2319042314577807
#> Sigmoid Node 23
#>     Inputs    Weights
#>     Threshold    -0.3487303428809322
#>     Attrib V1    0.16384103054506732
#>     Attrib V10    0.2257280560008739
#>     Attrib V11    0.5235057554268665
#>     Attrib V12    0.30842565634571906
#>     Attrib V13    -0.03407722028848555
#>     Attrib V14    -0.5506066403694989
#>     Attrib V15    -0.48337488222820985
#>     Attrib V16    -0.30037256137657686
#>     Attrib V17    0.14362494133481346
#>     Attrib V18    0.3163179082479434
#>     Attrib V19    0.1100368013999638
#>     Attrib V2    -0.29502050861312645
#>     Attrib V20    0.613224891487551
#>     Attrib V21    0.8093898874303972
#>     Attrib V22    0.500592987415867
#>     Attrib V23    0.21142540368946325
#>     Attrib V24    0.005347468422093015
#>     Attrib V25    -0.5711965384014103
#>     Attrib V26    -0.6189543592416435
#>     Attrib V27    -0.5082192393494208
#>     Attrib V28    -0.9101912623075471
#>     Attrib V29    -0.6685648204276625
#>     Attrib V3    -0.5480780979962674
#>     Attrib V30    0.015123845625933548
#>     Attrib V31    -0.9017017178312678
#>     Attrib V32    -0.3858420414632514
#>     Attrib V33    0.10997709718061495
#>     Attrib V34    0.044828606045986694
#>     Attrib V35    0.3777437351419121
#>     Attrib V36    -0.18485002815815657
#>     Attrib V37    -0.24011150106876403
#>     Attrib V38    0.056333177719297634
#>     Attrib V39    0.3561577398377674
#>     Attrib V4    0.4630508682756295
#>     Attrib V40    -0.2518354713295788
#>     Attrib V41    -0.06504875407257034
#>     Attrib V42    -0.27879973729475654
#>     Attrib V43    0.7343122824507521
#>     Attrib V44    0.8406109115350158
#>     Attrib V45    0.49343429214612444
#>     Attrib V46    0.2680353786425468
#>     Attrib V47    0.34984454602351134
#>     Attrib V48    0.3378178213805097
#>     Attrib V49    0.019108532686559484
#>     Attrib V5    0.12851253570490107
#>     Attrib V50    -0.7802721708703977
#>     Attrib V51    0.16136868396224135
#>     Attrib V52    -0.11342943505677167
#>     Attrib V53    -0.5166919226355242
#>     Attrib V54    0.3961647710544515
#>     Attrib V55    0.32447656030802785
#>     Attrib V56    0.0674066988768011
#>     Attrib V57    -0.7032527884887377
#>     Attrib V58    0.15273560876310163
#>     Attrib V59    0.49127037591828626
#>     Attrib V6    0.15026203339926458
#>     Attrib V60    0.16236888710544436
#>     Attrib V7    -0.24238082467140928
#>     Attrib V8    -0.0189541860261
#>     Attrib V9    0.42641435710480413
#> Sigmoid Node 24
#>     Inputs    Weights
#>     Threshold    -0.26629415248441624
#>     Attrib V1    -0.2283390041693947
#>     Attrib V10    -0.3925174232512255
#>     Attrib V11    -0.621805970420707
#>     Attrib V12    -0.5529080020505223
#>     Attrib V13    -0.08090980470254408
#>     Attrib V14    0.8287861408641487
#>     Attrib V15    0.4604934886323646
#>     Attrib V16    0.35735183879520527
#>     Attrib V17    0.17642764828109445
#>     Attrib V18    -0.2490017331533614
#>     Attrib V19    0.21188897133528967
#>     Attrib V2    0.20620751778630994
#>     Attrib V20    -0.11144186274679271
#>     Attrib V21    -0.49457808046637397
#>     Attrib V22    -0.09241099812755796
#>     Attrib V23    -0.09245050805338786
#>     Attrib V24    -0.35611504808883143
#>     Attrib V25    0.3393330793298588
#>     Attrib V26    0.3652867830864304
#>     Attrib V27    -0.06504433046221991
#>     Attrib V28    -0.004286843224974213
#>     Attrib V29    -0.07703905683316542
#>     Attrib V3    0.6101648578796944
#>     Attrib V30    -0.18537458954918168
#>     Attrib V31    0.595174285237447
#>     Attrib V32    0.06443818397378527
#>     Attrib V33    -0.16007115019245252
#>     Attrib V34    0.21575661725453357
#>     Attrib V35    -0.017331532312059618
#>     Attrib V36    0.8373982770722315
#>     Attrib V37    0.4008020832250114
#>     Attrib V38    0.18007647799776935
#>     Attrib V39    -0.0452725885970672
#>     Attrib V4    -0.5296306417515295
#>     Attrib V40    0.3890456946842687
#>     Attrib V41    -0.4017878621260462
#>     Attrib V42    0.017956024956110837
#>     Attrib V43    -0.5280220561686175
#>     Attrib V44    -0.6371858743724523
#>     Attrib V45    -0.21688889821102228
#>     Attrib V46    -0.2761469407185332
#>     Attrib V47    -0.5499992354904238
#>     Attrib V48    -0.665369549418474
#>     Attrib V49    -0.06321227565106691
#>     Attrib V5    -0.5011094524206503
#>     Attrib V50    0.7204576696780246
#>     Attrib V51    -0.37763479477865186
#>     Attrib V52    0.01574659461489278
#>     Attrib V53    0.20622409453158036
#>     Attrib V54    0.007151547536197289
#>     Attrib V55    0.1596351255291171
#>     Attrib V56    0.3583225427051182
#>     Attrib V57    0.7076667587370671
#>     Attrib V58    0.03621875138775312
#>     Attrib V59    -0.40127082646697176
#>     Attrib V6    -0.3263816096147831
#>     Attrib V60    0.07855243451256615
#>     Attrib V7    0.19931319542385
#>     Attrib V8    0.17625617174111755
#>     Attrib V9    -0.30479135342187225
#> Sigmoid Node 25
#>     Inputs    Weights
#>     Threshold    0.6744908429338159
#>     Attrib V1    0.3512890302971825
#>     Attrib V10    0.5753309005018465
#>     Attrib V11    0.7843205035826077
#>     Attrib V12    0.8849421421757611
#>     Attrib V13    0.40518600609465993
#>     Attrib V14    -0.45748264228246444
#>     Attrib V15    -0.2188674502215125
#>     Attrib V16    -0.36835200613942093
#>     Attrib V17    -0.27824270066438433
#>     Attrib V18    0.2654428832433168
#>     Attrib V19    -0.3955348048356869
#>     Attrib V2    0.07545276969434438
#>     Attrib V20    -0.5038469838909021
#>     Attrib V21    0.17284201429684962
#>     Attrib V22    0.0223614309466728
#>     Attrib V23    0.6903437190783178
#>     Attrib V24    1.1503875154766128
#>     Attrib V25    0.3182520142596163
#>     Attrib V26    0.9575950458368356
#>     Attrib V27    1.5717321291381756
#>     Attrib V28    1.7920895709661129
#>     Attrib V29    1.2961133066003954
#>     Attrib V3    -0.15657081094539557
#>     Attrib V30    0.2943107061954469
#>     Attrib V31    -0.4634158386574559
#>     Attrib V32    -0.09825981601493718
#>     Attrib V33    -0.38209701418754144
#>     Attrib V34    -0.5692885622194335
#>     Attrib V35    0.030995977661011066
#>     Attrib V36    -0.9134746092117874
#>     Attrib V37    -0.4198275518542932
#>     Attrib V38    -0.5405179364853818
#>     Attrib V39    -0.35799640293473534
#>     Attrib V4    0.8489062947136478
#>     Attrib V40    -0.3276595000320461
#>     Attrib V41    1.247506069255322
#>     Attrib V42    0.4075230535886535
#>     Attrib V43    0.624610410681038
#>     Attrib V44    0.9760391630075577
#>     Attrib V45    0.2797265571928869
#>     Attrib V46    0.634095324752516
#>     Attrib V47    0.9423651680720192
#>     Attrib V48    0.884936090873318
#>     Attrib V49    0.6192541467940302
#>     Attrib V5    1.363605261477686
#>     Attrib V50    0.12428183555691269
#>     Attrib V51    1.0383543384629197
#>     Attrib V52    0.692146551445781
#>     Attrib V53    0.9218192555009813
#>     Attrib V54    -0.5239339911481157
#>     Attrib V55    -0.5088187495192614
#>     Attrib V56    -0.7102476739746753
#>     Attrib V57    -0.35725052975567156
#>     Attrib V58    0.16825158885486421
#>     Attrib V59    0.6099160898184224
#>     Attrib V6    0.9598996189718003
#>     Attrib V60    0.12017934096354238
#>     Attrib V7    0.09317806335516253
#>     Attrib V8    -0.3949778583840374
#>     Attrib V9    0.4006177990943627
#> Sigmoid Node 26
#>     Inputs    Weights
#>     Threshold    -0.1539754705785447
#>     Attrib V1    0.10796463357125725
#>     Attrib V10    0.036648864575926525
#>     Attrib V11    0.07781457878542085
#>     Attrib V12    0.09138270861525306
#>     Attrib V13    0.008884745316719836
#>     Attrib V14    -0.010147806695161228
#>     Attrib V15    -0.012285771903631004
#>     Attrib V16    0.01292999302451763
#>     Attrib V17    0.11208395074149291
#>     Attrib V18    0.10354198046098449
#>     Attrib V19    0.1255344520498168
#>     Attrib V2    0.0027463568219073644
#>     Attrib V20    0.1951147652737023
#>     Attrib V21    0.23919562253610124
#>     Attrib V22    0.08283147627050333
#>     Attrib V23    0.015193016218470305
#>     Attrib V24    0.008855147917168965
#>     Attrib V25    -0.14065498599445178
#>     Attrib V26    -0.21529575683023264
#>     Attrib V27    -0.12237366893774551
#>     Attrib V28    -0.15560626103710812
#>     Attrib V29    -0.09331813900252353
#>     Attrib V3    -0.11555042276393966
#>     Attrib V30    -0.0036487318530623873
#>     Attrib V31    -0.22879971383634087
#>     Attrib V32    -0.10719508594329735
#>     Attrib V33    0.021781069936658713
#>     Attrib V34    -0.03525893977207161
#>     Attrib V35    0.11315758844783726
#>     Attrib V36    -0.029951703491392926
#>     Attrib V37    -0.02250633570412457
#>     Attrib V38    0.01681889608753624
#>     Attrib V39    0.10458282064775083
#>     Attrib V4    0.16275669572785412
#>     Attrib V40    -0.07402972838837418
#>     Attrib V41    -0.033010842827906575
#>     Attrib V42    -0.06507957704708311
#>     Attrib V43    0.12580470655120135
#>     Attrib V44    0.15373803152069773
#>     Attrib V45    0.07773944779338696
#>     Attrib V46    0.022715587261447196
#>     Attrib V47    0.05114375203185003
#>     Attrib V48    0.11956455529458969
#>     Attrib V49    -0.006644837579315926
#>     Attrib V5    0.051224971528247315
#>     Attrib V50    -0.10644326465861856
#>     Attrib V51    0.05318542485814107
#>     Attrib V52    -0.01998819203294555
#>     Attrib V53    -0.04408066630446909
#>     Attrib V54    0.11963675620643073
#>     Attrib V55    0.09551719130051652
#>     Attrib V56    0.039575286517138104
#>     Attrib V57    -0.06171437838326128
#>     Attrib V58    0.06809622705226699
#>     Attrib V59    0.14544991095791684
#>     Attrib V6    0.08565311334544265
#>     Attrib V60    0.11851821310400647
#>     Attrib V7    -0.06303027677256708
#>     Attrib V8    0.047976526043210795
#>     Attrib V9    0.07638630790981848
#> Sigmoid Node 27
#>     Inputs    Weights
#>     Threshold    0.3236922941567417
#>     Attrib V1    0.3675650447563833
#>     Attrib V10    0.561110795778248
#>     Attrib V11    0.6410227062409856
#>     Attrib V12    0.3647364205977517
#>     Attrib V13    -0.15253999297500367
#>     Attrib V14    -1.0162147928559238
#>     Attrib V15    -0.5808928488031938
#>     Attrib V16    -0.4807388449647402
#>     Attrib V17    -0.2677903714640298
#>     Attrib V18    0.15704906981079272
#>     Attrib V19    -0.3528461829137123
#>     Attrib V2    -0.16435240968893108
#>     Attrib V20    0.01773519185318878
#>     Attrib V21    0.6054142905625951
#>     Attrib V22    0.15695003092402215
#>     Attrib V23    0.2051715145764852
#>     Attrib V24    0.4732501071014638
#>     Attrib V25    -0.2163694158747818
#>     Attrib V26    0.06550109598916252
#>     Attrib V27    0.35939765911959154
#>     Attrib V28    0.17201273608680342
#>     Attrib V29    0.13628056085722612
#>     Attrib V3    -0.6079048394007751
#>     Attrib V30    0.3764875098517058
#>     Attrib V31    -0.5522770908265925
#>     Attrib V32    -0.0691197795416605
#>     Attrib V33    0.12572180470286104
#>     Attrib V34    -0.2714399593382314
#>     Attrib V35    0.04319825247868706
#>     Attrib V36    -0.7188091289939378
#>     Attrib V37    -0.26959078757143395
#>     Attrib V38    -0.1927225744580726
#>     Attrib V39    -0.025624488767700602
#>     Attrib V4    0.5860914226088961
#>     Attrib V40    -0.34035974087563414
#>     Attrib V41    0.6365615301959191
#>     Attrib V42    0.01966839552549224
#>     Attrib V43    0.5787576272994681
#>     Attrib V44    0.8800372634956062
#>     Attrib V45    0.4022737168902209
#>     Attrib V46    0.34808546360160486
#>     Attrib V47    0.6561096169441167
#>     Attrib V48    0.8007137496059265
#>     Attrib V49    0.12192866342820935
#>     Attrib V5    0.5241272619873106
#>     Attrib V50    -0.5502874308439744
#>     Attrib V51    0.47726729056992667
#>     Attrib V52    0.1360875100906611
#>     Attrib V53    -0.14293472838307467
#>     Attrib V54    -0.27572355933262194
#>     Attrib V55    -0.32222063583997623
#>     Attrib V56    -0.5179165572319169
#>     Attrib V57    -0.663701595510907
#>     Attrib V58    -0.06351787692318671
#>     Attrib V59    0.42383612917210783
#>     Attrib V6    0.5523462188654457
#>     Attrib V60    -0.020966856346194135
#>     Attrib V7    -0.15566604570501713
#>     Attrib V8    -0.17120907297430743
#>     Attrib V9    0.6071477264234391
#> Sigmoid Node 28
#>     Inputs    Weights
#>     Threshold    -0.6559149215041374
#>     Attrib V1    -0.3428470306415439
#>     Attrib V10    -0.5820080981732597
#>     Attrib V11    -0.7390579304439159
#>     Attrib V12    -0.912911073673242
#>     Attrib V13    -0.37890904678680726
#>     Attrib V14    0.6128933501798816
#>     Attrib V15    0.33123134380587604
#>     Attrib V16    0.45742598979245164
#>     Attrib V17    0.24757578323852938
#>     Attrib V18    -0.27001098366247284
#>     Attrib V19    0.2879395301179016
#>     Attrib V2    -0.06222368847604022
#>     Attrib V20    0.4490832173629674
#>     Attrib V21    -0.20430709017684592
#>     Attrib V22    -0.03112976563502478
#>     Attrib V23    -0.650680612521233
#>     Attrib V24    -1.0751215743860252
#>     Attrib V25    -0.23952936030648775
#>     Attrib V26    -0.7187978650698376
#>     Attrib V27    -1.3992494201554224
#>     Attrib V28    -1.6477217061434477
#>     Attrib V29    -1.159106173535514
#>     Attrib V3    0.320543792128523
#>     Attrib V30    -0.27473280826599206
#>     Attrib V31    0.4988453539083108
#>     Attrib V32    0.10075201068306874
#>     Attrib V33    0.2151939699258142
#>     Attrib V34    0.6078398695891643
#>     Attrib V35    0.07805643115131541
#>     Attrib V36    1.0449661654162121
#>     Attrib V37    0.42260120841295373
#>     Attrib V38    0.4720875145069448
#>     Attrib V39    0.3492383710467646
#>     Attrib V4    -0.9725334780715758
#>     Attrib V40    0.30544946127920714
#>     Attrib V41    -1.2112521238288205
#>     Attrib V42    -0.4060469965925956
#>     Attrib V43    -0.7270469831007157
#>     Attrib V44    -0.9901606155439867
#>     Attrib V45    -0.17335019187629022
#>     Attrib V46    -0.5694657388708403
#>     Attrib V47    -1.0088620340462446
#>     Attrib V48    -0.9611010812621105
#>     Attrib V49    -0.5500532454532164
#>     Attrib V5    -1.4435020154959743
#>     Attrib V50    0.006483602229821323
#>     Attrib V51    -1.0401958723480902
#>     Attrib V52    -0.5728916458018944
#>     Attrib V53    -0.7867890660856776
#>     Attrib V54    0.5540951749979522
#>     Attrib V55    0.5508187501092261
#>     Attrib V56    0.6231490902594192
#>     Attrib V57    0.41560987420919193
#>     Attrib V58    -0.10007817446261719
#>     Attrib V59    -0.7166354460415314
#>     Attrib V6    -0.9329611917846395
#>     Attrib V60    -0.14587162068955287
#>     Attrib V7    0.010142545817789343
#>     Attrib V8    0.4877075056099573
#>     Attrib V9    -0.3194088553370461
#> Sigmoid Node 29
#>     Inputs    Weights
#>     Threshold    -0.08559589299037826
#>     Attrib V1    0.06830412675577016
#>     Attrib V10    0.05983423788037938
#>     Attrib V11    0.2154797629546903
#>     Attrib V12    0.142058170810903
#>     Attrib V13    0.02429102479340026
#>     Attrib V14    -0.09821572023785519
#>     Attrib V15    -0.049359240848331674
#>     Attrib V16    -0.0524954303567408
#>     Attrib V17    0.05311905507766702
#>     Attrib V18    0.1630160088963942
#>     Attrib V19    0.016564771784099538
#>     Attrib V2    -0.07905540953455563
#>     Attrib V20    0.26995578112664853
#>     Attrib V21    0.35060319257332007
#>     Attrib V22    0.16904168619321916
#>     Attrib V23    0.006769186994035224
#>     Attrib V24    0.08070650843167593
#>     Attrib V25    -0.1418176385553376
#>     Attrib V26    -0.27558445551500116
#>     Attrib V27    -0.17932407692840469
#>     Attrib V28    -0.25346261178093527
#>     Attrib V29    -0.11246672451551507
#>     Attrib V3    -0.1550460912272577
#>     Attrib V30    -0.04804693482143892
#>     Attrib V31    -0.28713771114552433
#>     Attrib V32    -0.08009871708194159
#>     Attrib V33    0.02308799030298106
#>     Attrib V34    -0.0307812403369793
#>     Attrib V35    0.09222138129757858
#>     Attrib V36    -0.15844354286870965
#>     Attrib V37    -0.0966710284037614
#>     Attrib V38    -0.0014293376932832545
#>     Attrib V39    0.09498815356314101
#>     Attrib V4    0.12419802586173796
#>     Attrib V40    -0.12152446987173278
#>     Attrib V41    -0.0075263535615206585
#>     Attrib V42    -0.1512278387383777
#>     Attrib V43    0.22265017151647287
#>     Attrib V44    0.16990590928742455
#>     Attrib V45    0.13832823206766276
#>     Attrib V46    0.06987868555693001
#>     Attrib V47    0.13948078134879247
#>     Attrib V48    0.12270278118237846
#>     Attrib V49    -0.031613383407909604
#>     Attrib V5    0.0775809719883426
#>     Attrib V50    -0.1826078609228934
#>     Attrib V51    0.12038775102550657
#>     Attrib V52    0.014070458664323498
#>     Attrib V53    -0.09296772770897072
#>     Attrib V54    0.13780371098301014
#>     Attrib V55    0.12774635228435496
#>     Attrib V56    -0.001207062034975897
#>     Attrib V57    -0.16031235444569975
#>     Attrib V58    0.04247626958347585
#>     Attrib V59    0.1269024433924716
#>     Attrib V6    0.08954269153155911
#>     Attrib V60    0.06804160212236607
#>     Attrib V7    -0.07172109387898741
#>     Attrib V8    0.033418119758340366
#>     Attrib V9    0.14056944381377676
#> Sigmoid Node 30
#>     Inputs    Weights
#>     Threshold    -0.18007586396738676
#>     Attrib V1    -0.12497409600374752
#>     Attrib V10    -0.18951439798693806
#>     Attrib V11    -0.4407193033036367
#>     Attrib V12    -0.43653061893480394
#>     Attrib V13    -0.10566402443859613
#>     Attrib V14    0.4558137581426913
#>     Attrib V15    0.1489814564806188
#>     Attrib V16    0.15579158506729862
#>     Attrib V17    0.04601118544836212
#>     Attrib V18    -0.19687640275284013
#>     Attrib V19    0.08098283769287465
#>     Attrib V2    0.1869064909365166
#>     Attrib V20    -0.16531608099554929
#>     Attrib V21    -0.3165628192290243
#>     Attrib V22    -0.0015218068112377884
#>     Attrib V23    -0.013121532541305667
#>     Attrib V24    -0.19418253524446094
#>     Attrib V25    0.29729405494774064
#>     Attrib V26    0.31190136811876457
#>     Attrib V27    0.04685315386671057
#>     Attrib V28    0.08485259572916123
#>     Attrib V29    -0.043181190765615614
#>     Attrib V3    0.38505976234129746
#>     Attrib V30    -0.06576496962182753
#>     Attrib V31    0.4781461138077039
#>     Attrib V32    0.0433669299664698
#>     Attrib V33    -0.06713335016586718
#>     Attrib V34    0.09490774273452848
#>     Attrib V35    0.04885906667653494
#>     Attrib V36    0.6229618084933279
#>     Attrib V37    0.42091690166924195
#>     Attrib V38    0.11672397905973916
#>     Attrib V39    0.021053091701394473
#>     Attrib V4    -0.2730959453677157
#>     Attrib V40    0.31201251257886103
#>     Attrib V41    -0.16134312300766843
#>     Attrib V42    0.1529804389531351
#>     Attrib V43    -0.3338405947870003
#>     Attrib V44    -0.3236672835583605
#>     Attrib V45    -0.0811541699817953
#>     Attrib V46    -0.1951365402769164
#>     Attrib V47    -0.38753972462870634
#>     Attrib V48    -0.37152166097305306
#>     Attrib V49    -0.010940397389679224
#>     Attrib V5    -0.30362074975654696
#>     Attrib V50    0.4601529913754254
#>     Attrib V51    -0.26870167874217743
#>     Attrib V52    0.006177198372891045
#>     Attrib V53    0.15346636155526566
#>     Attrib V54    -0.09110417498015835
#>     Attrib V55    -0.011840098005904836
#>     Attrib V56    0.24322940808645147
#>     Attrib V57    0.42384281756799635
#>     Attrib V58    0.025728307391777835
#>     Attrib V59    -0.19729406925730683
#>     Attrib V6    -0.17613125943954017
#>     Attrib V60    0.11203860684011678
#>     Attrib V7    0.12256346311213598
#>     Attrib V8    0.06422258100721001
#>     Attrib V9    -0.21777714015780725
#> Sigmoid Node 31
#>     Inputs    Weights
#>     Threshold    -0.4101275781943114
#>     Attrib V1    0.2010324305571807
#>     Attrib V10    0.16688299848351926
#>     Attrib V11    0.4022759394250592
#>     Attrib V12    0.1305602010482591
#>     Attrib V13    -0.0450528412277795
#>     Attrib V14    -0.3891835350502171
#>     Attrib V15    -0.30767971553045603
#>     Attrib V16    -0.18374867165058062
#>     Attrib V17    0.12040993562485403
#>     Attrib V18    0.25696441096221967
#>     Attrib V19    0.08439683458272963
#>     Attrib V2    -0.14990747396547718
#>     Attrib V20    0.6570843332324434
#>     Attrib V21    0.7254459351928048
#>     Attrib V22    0.45469260306246834
#>     Attrib V23    0.15065970699337836
#>     Attrib V24    0.005832787475727412
#>     Attrib V25    -0.5844155026482741
#>     Attrib V26    -0.6738374034872205
#>     Attrib V27    -0.6219481372645971
#>     Attrib V28    -1.0095366861015693
#>     Attrib V29    -0.699691094788717
#>     Attrib V3    -0.4772339099150928
#>     Attrib V30    -0.07877884528628579
#>     Attrib V31    -0.7971916549315667
#>     Attrib V32    -0.40630110672113373
#>     Attrib V33    0.1255379570882568
#>     Attrib V34    0.09125009079216606
#>     Attrib V35    0.2662805195233749
#>     Attrib V36    -0.25002916722586327
#>     Attrib V37    -0.302713897500876
#>     Attrib V38    0.045344962073777306
#>     Attrib V39    0.27066088522130766
#>     Attrib V4    0.42701877307464636
#>     Attrib V40    -0.18944234688570114
#>     Attrib V41    -0.1348218267151567
#>     Attrib V42    -0.2563888791239286
#>     Attrib V43    0.6060166496447822
#>     Attrib V44    0.7103958564432766
#>     Attrib V45    0.341696401095317
#>     Attrib V46    0.20037496620985862
#>     Attrib V47    0.2496730802444118
#>     Attrib V48    0.3421945989086472
#>     Attrib V49    0.007107863245800752
#>     Attrib V5    0.09866293615085175
#>     Attrib V50    -0.6605451911479706
#>     Attrib V51    0.14169775324049538
#>     Attrib V52    -0.16802144775121203
#>     Attrib V53    -0.4438798181371819
#>     Attrib V54    0.5163739153326916
#>     Attrib V55    0.38367422625348885
#>     Attrib V56    0.10306632427130209
#>     Attrib V57    -0.49820955456008836
#>     Attrib V58    0.1470608738898277
#>     Attrib V59    0.45979112065569117
#>     Attrib V6    0.1319329112687236
#>     Attrib V60    0.2263720986203953
#>     Attrib V7    -0.16850908094649217
#>     Attrib V8    0.08776774012804968
#>     Attrib V9    0.3918776471639583
#> Sigmoid Node 32
#>     Inputs    Weights
#>     Threshold    -0.10949552376559016
#>     Attrib V1    0.1324638756946386
#>     Attrib V10    0.015420783565445384
#>     Attrib V11    0.13363199964849798
#>     Attrib V12    0.07934773335610339
#>     Attrib V13    -0.010468386223469786
#>     Attrib V14    -0.028854541906218792
#>     Attrib V15    -5.29364766850158E-4
#>     Attrib V16    0.023798159967356427
#>     Attrib V17    0.04310870227491229
#>     Attrib V18    0.18613457665986188
#>     Attrib V19    0.020517942962912872
#>     Attrib V2    -0.04097621116278966
#>     Attrib V20    0.19701147325178078
#>     Attrib V21    0.2585392224379222
#>     Attrib V22    0.08697806403233477
#>     Attrib V23    0.05702406393079484
#>     Attrib V24    0.02880560089938231
#>     Attrib V25    -0.19004490995074758
#>     Attrib V26    -0.2291797266701792
#>     Attrib V27    -0.1677972850406531
#>     Attrib V28    -0.17755423526939465
#>     Attrib V29    -0.12687679101686816
#>     Attrib V3    -0.07943968380471007
#>     Attrib V30    0.02546241416801736
#>     Attrib V31    -0.2393948264764859
#>     Attrib V32    -0.08462162332975776
#>     Attrib V33    0.0256808601915397
#>     Attrib V34    -0.009202089302580766
#>     Attrib V35    0.07507665017721325
#>     Attrib V36    -0.03748535249836182
#>     Attrib V37    -0.07547905809838067
#>     Attrib V38    -0.010180858550834419
#>     Attrib V39    0.0956928762067046
#>     Attrib V4    0.09475194320931996
#>     Attrib V40    -0.10595781256546502
#>     Attrib V41    -0.06278585931140979
#>     Attrib V42    -0.06726168388433174
#>     Attrib V43    0.08310333350125283
#>     Attrib V44    0.17037672242351892
#>     Attrib V45    0.10670914408839483
#>     Attrib V46    0.04624115396726997
#>     Attrib V47    0.06875352248864629
#>     Attrib V48    0.05192142594809016
#>     Attrib V49    0.03360264679849969
#>     Attrib V5    0.0897729967438205
#>     Attrib V50    -0.16317007485478421
#>     Attrib V51    0.09431142248928584
#>     Attrib V52    0.03050948134687788
#>     Attrib V53    -0.044342643245244937
#>     Attrib V54    0.09428953120664522
#>     Attrib V55    0.07270347648110388
#>     Attrib V56    0.006013750598016672
#>     Attrib V57    -0.11465760898123396
#>     Attrib V58    0.11442656642432474
#>     Attrib V59    0.09956994164948807
#>     Attrib V6    0.08656880140009918
#>     Attrib V60    0.04928386861015338
#>     Attrib V7    -0.023070119772963558
#>     Attrib V8    0.06757218683925949
#>     Attrib V9    0.13036064078847606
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
#>  0.2608696 
```
