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
#>     Threshold    -0.9258293619189271
#>     Node 2    1.6517064973564994
#>     Node 3    1.360195612715396
#>     Node 4    1.20957977030694
#>     Node 5    -2.622829535317641
#>     Node 6    1.1936300032005722
#>     Node 7    3.154153527327258
#>     Node 8    1.1905323605341713
#>     Node 9    3.0840944342396934
#>     Node 10    -2.1564945115324354
#>     Node 11    1.3272869906423348
#>     Node 12    1.3996571707780125
#>     Node 13    1.3264449686607862
#>     Node 14    1.4941917579392658
#>     Node 15    -3.078126476710981
#>     Node 16    -0.5074426482510612
#>     Node 17    0.3684761665044105
#>     Node 18    1.0725306536780064
#>     Node 19    2.649522556296543
#>     Node 20    1.6815253399783727
#>     Node 21    -2.032931162092555
#>     Node 22    0.45666940076478785
#>     Node 23    1.9341148378830544
#>     Node 24    -0.8654722374161138
#>     Node 25    3.461657131634271
#>     Node 26    -0.7853045020997457
#>     Node 27    1.749043538713092
#>     Node 28    -2.000775215768458
#>     Node 29    1.25070187797817
#>     Node 30    -1.15517096832764
#>     Node 31    0.7912953048505693
#>     Node 32    -0.09663891140292394
#> Sigmoid Node 1
#>     Inputs    Weights
#>     Threshold    0.9400628230676362
#>     Node 2    -1.6712347651225832
#>     Node 3    -1.3429096382907868
#>     Node 4    -1.17947959157483
#>     Node 5    2.6649532371765075
#>     Node 6    -1.1912391920841343
#>     Node 7    -3.144504151647625
#>     Node 8    -1.2188517860192398
#>     Node 9    -3.079633999496214
#>     Node 10    2.0927270350868863
#>     Node 11    -1.3082648442760632
#>     Node 12    -1.457402690154723
#>     Node 13    -1.2900514653033748
#>     Node 14    -1.438285462045436
#>     Node 15    3.062322327965464
#>     Node 16    0.49696300956933614
#>     Node 17    -0.3386072464732706
#>     Node 18    -1.0493537860162836
#>     Node 19    -2.6517869924538413
#>     Node 20    -1.6471892089496598
#>     Node 21    2.092672397585772
#>     Node 22    -0.5212126310412148
#>     Node 23    -2.006654000669455
#>     Node 24    0.8599119732904396
#>     Node 25    -3.4483998851129622
#>     Node 26    0.7154758514156571
#>     Node 27    -1.7775029004041236
#>     Node 28    1.9761695296190214
#>     Node 29    -1.2591468405410744
#>     Node 30    1.2335296571593402
#>     Node 31    -0.7506882663461427
#>     Node 32    0.0794046376285629
#> Sigmoid Node 2
#>     Inputs    Weights
#>     Threshold    0.39579218143682166
#>     Attrib V1    -0.041925705648530646
#>     Attrib V10    0.6268472087161885
#>     Attrib V11    0.11136059141509914
#>     Attrib V12    0.3459789077242177
#>     Attrib V13    0.3670888824753272
#>     Attrib V14    -0.6804956268322958
#>     Attrib V15    -0.5983294770857204
#>     Attrib V16    -0.7016545334452663
#>     Attrib V17    -0.5322177677335646
#>     Attrib V18    0.28961540778784367
#>     Attrib V19    0.355156814685001
#>     Attrib V2    0.15315996045180896
#>     Attrib V20    0.14330862372914235
#>     Attrib V21    0.28297651987254185
#>     Attrib V22    0.5115578879807431
#>     Attrib V23    0.44875812477534743
#>     Attrib V24    0.3962215037742447
#>     Attrib V25    0.07547988332397093
#>     Attrib V26    -0.14161131087017062
#>     Attrib V27    -0.5276776930837512
#>     Attrib V28    0.47150851684682826
#>     Attrib V29    0.2887166126057403
#>     Attrib V3    0.004874538792045062
#>     Attrib V30    0.24694918290964923
#>     Attrib V31    -0.41971708793219215
#>     Attrib V32    0.1598419852884228
#>     Attrib V33    0.14973543822969618
#>     Attrib V34    -0.2797048589247285
#>     Attrib V35    0.14168224329092324
#>     Attrib V36    -0.552918524855764
#>     Attrib V37    -0.4179800995903773
#>     Attrib V38    0.4669108078437221
#>     Attrib V39    0.18777154654586958
#>     Attrib V4    0.44526740817182486
#>     Attrib V40    -0.2514696504604059
#>     Attrib V41    0.4392948342899971
#>     Attrib V42    -0.1735607347878958
#>     Attrib V43    0.501413433295691
#>     Attrib V44    0.35005660254657245
#>     Attrib V45    0.15873265416785984
#>     Attrib V46    0.3068738848605238
#>     Attrib V47    0.08792112835591596
#>     Attrib V48    0.10398273549815787
#>     Attrib V49    0.6376693243776763
#>     Attrib V5    0.1921741247255893
#>     Attrib V50    -0.718943966076642
#>     Attrib V51    0.13621141237479942
#>     Attrib V52    0.2565625540164947
#>     Attrib V53    0.5109073711461667
#>     Attrib V54    0.0037887695043207115
#>     Attrib V55    -0.7770110552862938
#>     Attrib V56    0.20398929994164636
#>     Attrib V57    -0.25071920317708096
#>     Attrib V58    -0.07078386961431309
#>     Attrib V59    0.5179880422418693
#>     Attrib V6    -0.1101499133498783
#>     Attrib V60    0.041522665941698365
#>     Attrib V7    0.1045970937223044
#>     Attrib V8    -0.17549427077518068
#>     Attrib V9    0.8214562545105435
#> Sigmoid Node 3
#>     Inputs    Weights
#>     Threshold    0.2092955466962326
#>     Attrib V1    0.031167190145338933
#>     Attrib V10    0.4084444841905688
#>     Attrib V11    0.008489326503918294
#>     Attrib V12    0.17522766505740253
#>     Attrib V13    0.30570826784042254
#>     Attrib V14    -0.44795263680229425
#>     Attrib V15    -0.3603220416906717
#>     Attrib V16    -0.4908325700604769
#>     Attrib V17    -0.23423693304537635
#>     Attrib V18    0.3483418856446925
#>     Attrib V19    0.46770792131239625
#>     Attrib V2    0.04547809977669195
#>     Attrib V20    0.3098516290429865
#>     Attrib V21    0.30259591847270995
#>     Attrib V22    0.5192952463316536
#>     Attrib V23    0.33442547636836095
#>     Attrib V24    0.16519465043832787
#>     Attrib V25    -0.06385662144326495
#>     Attrib V26    -0.3924231971343502
#>     Attrib V27    -0.7993455132056325
#>     Attrib V28    -0.14036158804206125
#>     Attrib V29    -0.2966090778158653
#>     Attrib V3    -0.044599311193545446
#>     Attrib V30    0.04264969034165052
#>     Attrib V31    -0.33787642026005954
#>     Attrib V32    0.02740639554122178
#>     Attrib V33    0.1256612812372228
#>     Attrib V34    -0.27940324502215097
#>     Attrib V35    0.12939716516795316
#>     Attrib V36    -0.31837151191250074
#>     Attrib V37    -0.35556542698387417
#>     Attrib V38    0.4421524996659004
#>     Attrib V39    0.15000257881951595
#>     Attrib V4    0.42125455744185036
#>     Attrib V40    -0.3558378685364472
#>     Attrib V41    -0.04350367544999411
#>     Attrib V42    -0.15558984759906172
#>     Attrib V43    0.4663039659140324
#>     Attrib V44    0.37075500289594565
#>     Attrib V45    0.20378312202225116
#>     Attrib V46    0.1468987501708217
#>     Attrib V47    -0.0017813102608462813
#>     Attrib V48    -0.07393889806788129
#>     Attrib V49    0.3839629155476501
#>     Attrib V5    -0.032892000237115276
#>     Attrib V50    -0.35986704379312123
#>     Attrib V51    -0.026859251041081746
#>     Attrib V52    0.12157671315174329
#>     Attrib V53    0.31198211380702173
#>     Attrib V54    0.2533938795263482
#>     Attrib V55    -0.43834945943400583
#>     Attrib V56    0.2833648036438324
#>     Attrib V57    -0.0025586854624971237
#>     Attrib V58    0.1349148412344153
#>     Attrib V59    0.4800875898246166
#>     Attrib V6    -0.2797822054903626
#>     Attrib V60    0.10563567444052047
#>     Attrib V7    0.162194375646692
#>     Attrib V8    0.014520824583466641
#>     Attrib V9    0.5726554105153391
#> Sigmoid Node 4
#>     Inputs    Weights
#>     Threshold    0.07340715970306597
#>     Attrib V1    0.07158036832720531
#>     Attrib V10    0.2238170212436071
#>     Attrib V11    -0.0738390641268966
#>     Attrib V12    0.034676864152546026
#>     Attrib V13    0.20080023958208415
#>     Attrib V14    -0.2815436604581617
#>     Attrib V15    -0.22465538586187353
#>     Attrib V16    -0.34050596076352985
#>     Attrib V17    -0.1246338118595643
#>     Attrib V18    0.3174011551836888
#>     Attrib V19    0.37062542843638085
#>     Attrib V2    0.020699185253429557
#>     Attrib V20    0.33149794655692005
#>     Attrib V21    0.3864187853035106
#>     Attrib V22    0.39402391191893466
#>     Attrib V23    0.25897529405124387
#>     Attrib V24    0.09555766031579851
#>     Attrib V25    -0.18168184407231655
#>     Attrib V26    -0.4923653488960663
#>     Attrib V27    -0.8687471219403834
#>     Attrib V28    -0.26919683083007323
#>     Attrib V29    -0.2916893299194278
#>     Attrib V3    0.028756564185273597
#>     Attrib V30    -0.054771492536470255
#>     Attrib V31    -0.2737214664297674
#>     Attrib V32    -0.011027771071921615
#>     Attrib V33    0.1364741399442918
#>     Attrib V34    -0.1661978975763173
#>     Attrib V35    0.07787858180813992
#>     Attrib V36    -0.29385285612602524
#>     Attrib V37    -0.3348859711392042
#>     Attrib V38    0.34814310214162064
#>     Attrib V39    0.11984228946048503
#>     Attrib V4    0.3502604811544647
#>     Attrib V40    -0.3045260766157884
#>     Attrib V41    -0.14083060809969913
#>     Attrib V42    -0.08467615429436054
#>     Attrib V43    0.35705210328342185
#>     Attrib V44    0.27603290281973925
#>     Attrib V45    0.24043764687456848
#>     Attrib V46    0.0863500278703361
#>     Attrib V47    -0.06012160969588665
#>     Attrib V48    -0.033492761294220436
#>     Attrib V49    0.33353716781750137
#>     Attrib V5    -0.0018004288517254313
#>     Attrib V50    -0.18731775449367155
#>     Attrib V51    -0.014801859251451294
#>     Attrib V52    0.057469653059411735
#>     Attrib V53    0.3515571054016221
#>     Attrib V54    0.2110624446804721
#>     Attrib V55    -0.3158781862067866
#>     Attrib V56    0.30093891264494715
#>     Attrib V57    0.08994925927841221
#>     Attrib V58    0.13023172909293507
#>     Attrib V59    0.42641811127508483
#>     Attrib V6    -0.2210065946912007
#>     Attrib V60    0.13362955734210166
#>     Attrib V7    0.22286645616373968
#>     Attrib V8    0.011484065359964518
#>     Attrib V9    0.46386373295449035
#> Sigmoid Node 5
#>     Inputs    Weights
#>     Threshold    -0.40559944841806417
#>     Attrib V1    -0.09833055374744942
#>     Attrib V10    -1.0704124919653981
#>     Attrib V11    -0.8810922492386076
#>     Attrib V12    -1.0606938785306737
#>     Attrib V13    -0.6333304140294893
#>     Attrib V14    0.44363928541973086
#>     Attrib V15    -0.17419072059200824
#>     Attrib V16    0.028453244976694
#>     Attrib V17    0.46021763540217553
#>     Attrib V18    -0.26862648489998536
#>     Attrib V19    -1.1370731327597137
#>     Attrib V2    -0.09630479461128187
#>     Attrib V20    -1.0901576969997953
#>     Attrib V21    -0.9590997219553855
#>     Attrib V22    -0.9307963219279134
#>     Attrib V23    0.21860932755255427
#>     Attrib V24    0.052117481560363985
#>     Attrib V25    -0.2970913100574388
#>     Attrib V26    -0.3406882412993771
#>     Attrib V27    0.08538666735255764
#>     Attrib V28    -0.45976378061090006
#>     Attrib V29    -0.42765623113618495
#>     Attrib V3    0.4291484474322876
#>     Attrib V30    -0.484809887524542
#>     Attrib V31    0.18191856034422602
#>     Attrib V32    0.10331155995793892
#>     Attrib V33    0.12082664036537664
#>     Attrib V34    -0.22965213114719646
#>     Attrib V35    -0.13977110189738906
#>     Attrib V36    1.1882059511253478
#>     Attrib V37    1.1105916696890055
#>     Attrib V38    -0.1315051154040807
#>     Attrib V39    -0.7368907469178437
#>     Attrib V4    -0.29033527555388733
#>     Attrib V40    -0.05889056777350943
#>     Attrib V41    -0.058680589415720755
#>     Attrib V42    0.8919055508314223
#>     Attrib V43    0.307212388965788
#>     Attrib V44    0.2015376379667991
#>     Attrib V45    -0.3160139583119617
#>     Attrib V46    -0.8622824213557856
#>     Attrib V47    -0.738967543631945
#>     Attrib V48    -0.3664735263115755
#>     Attrib V49    -0.7055394662759796
#>     Attrib V5    -0.7785650422837407
#>     Attrib V50    0.8815366811878417
#>     Attrib V51    0.33330494568609453
#>     Attrib V52    0.24219120839561184
#>     Attrib V53    -0.014640650363679807
#>     Attrib V54    0.06998587055593422
#>     Attrib V55    0.618685829436811
#>     Attrib V56    0.30540719432261504
#>     Attrib V57    0.940658008693632
#>     Attrib V58    0.46397703846752664
#>     Attrib V59    0.17354839099862798
#>     Attrib V6    0.21250500839404257
#>     Attrib V60    0.2324262891645308
#>     Attrib V7    0.3688350328690391
#>     Attrib V8    0.8419867349184736
#>     Attrib V9    -0.639354002860598
#> Sigmoid Node 6
#>     Inputs    Weights
#>     Threshold    0.08536383920018356
#>     Attrib V1    0.17392134111943716
#>     Attrib V10    0.11739028114330409
#>     Attrib V11    -0.11368947103095897
#>     Attrib V12    0.0349390568902876
#>     Attrib V13    0.11068980688731168
#>     Attrib V14    -0.2657832889894511
#>     Attrib V15    -0.1987876312848793
#>     Attrib V16    -0.20317112211928676
#>     Attrib V17    -0.0726975083543098
#>     Attrib V18    0.3711614128321062
#>     Attrib V19    0.33555381431714165
#>     Attrib V2    0.0543833962385921
#>     Attrib V20    0.3289021154727993
#>     Attrib V21    0.33026325282608465
#>     Attrib V22    0.3332536101728471
#>     Attrib V23    0.2255429442533103
#>     Attrib V24    0.13998997377685599
#>     Attrib V25    -0.13144122677758135
#>     Attrib V26    -0.5509283202239175
#>     Attrib V27    -0.8519260532953064
#>     Attrib V28    -0.46246829003783707
#>     Attrib V29    -0.4545588726345202
#>     Attrib V3    0.029044285148631853
#>     Attrib V30    -0.1041414882859039
#>     Attrib V31    -0.25395106033214865
#>     Attrib V32    0.0026651759550748006
#>     Attrib V33    0.13956558764010665
#>     Attrib V34    -0.1600436327812174
#>     Attrib V35    0.06957443363547323
#>     Attrib V36    -0.29445534894157027
#>     Attrib V37    -0.3146703878713967
#>     Attrib V38    0.347367550083591
#>     Attrib V39    0.07399743396687374
#>     Attrib V4    0.29828476425579376
#>     Attrib V40    -0.3288981589215683
#>     Attrib V41    -0.13642346716668877
#>     Attrib V42    -0.07401669114119938
#>     Attrib V43    0.3173922914867535
#>     Attrib V44    0.20491523945127338
#>     Attrib V45    0.19256899578690925
#>     Attrib V46    0.09623981930286418
#>     Attrib V47    -0.07658141878916316
#>     Attrib V48    -0.12090277840518816
#>     Attrib V49    0.1895438215130781
#>     Attrib V5    -0.07497329864392598
#>     Attrib V50    -0.1116760869984273
#>     Attrib V51    -0.05819673787237823
#>     Attrib V52    0.005682041353110039
#>     Attrib V53    0.3279888833052435
#>     Attrib V54    0.2781625367592059
#>     Attrib V55    -0.22949551495170128
#>     Attrib V56    0.3197584342679141
#>     Attrib V57    0.16381809572778144
#>     Attrib V58    0.19756317375659468
#>     Attrib V59    0.4538782000362308
#>     Attrib V6    -0.12378476912531568
#>     Attrib V60    0.23605814998621025
#>     Attrib V7    0.2930446803449632
#>     Attrib V8    0.1227914011104378
#>     Attrib V9    0.4270653962077853
#> Sigmoid Node 7
#>     Inputs    Weights
#>     Threshold    0.3780439195947383
#>     Attrib V1    0.019206073730683813
#>     Attrib V10    0.9735979924080584
#>     Attrib V11    0.6957803301045482
#>     Attrib V12    0.98985985885483
#>     Attrib V13    0.8466674887112883
#>     Attrib V14    -0.28711654435978196
#>     Attrib V15    -0.30888907186622644
#>     Attrib V16    -0.5139739489565089
#>     Attrib V17    -0.9248420629834021
#>     Attrib V18    -0.30533810574556564
#>     Attrib V19    -0.1416654583704497
#>     Attrib V2    0.4768429021220149
#>     Attrib V20    -0.45197141984697153
#>     Attrib V21    0.08375827981801866
#>     Attrib V22    0.3676137266767565
#>     Attrib V23    0.304292667146978
#>     Attrib V24    0.3605975178252228
#>     Attrib V25    0.3163449793934091
#>     Attrib V26    0.8648198169572687
#>     Attrib V27    0.9548646927525056
#>     Attrib V28    1.8731736106237729
#>     Attrib V29    1.4557556363064528
#>     Attrib V3    0.24463741216310253
#>     Attrib V30    0.3342303649448188
#>     Attrib V31    -0.4903358454136542
#>     Attrib V32    0.16385874449251936
#>     Attrib V33    -0.11565834266911139
#>     Attrib V34    -0.34275353793993796
#>     Attrib V35    0.1808805353142008
#>     Attrib V36    -0.601072892721781
#>     Attrib V37    0.006264583540199335
#>     Attrib V38    0.016361927139825535
#>     Attrib V39    0.29806696843949176
#>     Attrib V4    0.5867317952652797
#>     Attrib V40    0.4441661349988412
#>     Attrib V41    1.6211815655488613
#>     Attrib V42    -0.23589970001566615
#>     Attrib V43    -0.022850389149287324
#>     Attrib V44    -0.13709113555529445
#>     Attrib V45    -0.05095568818454744
#>     Attrib V46    0.5613689523522497
#>     Attrib V47    0.3148174978423484
#>     Attrib V48    0.36318220065812923
#>     Attrib V49    0.7649770930778782
#>     Attrib V5    0.7603665228110138
#>     Attrib V50    -0.7929135749014745
#>     Attrib V51    0.8955506353297885
#>     Attrib V52    0.6476798389833406
#>     Attrib V53    1.074364331051583
#>     Attrib V54    -0.12057445936858611
#>     Attrib V55    -0.5978753035461261
#>     Attrib V56    0.0011007267892440677
#>     Attrib V57    -0.4565099495142102
#>     Attrib V58    0.11352002826383388
#>     Attrib V59    0.6100276032346919
#>     Attrib V6    0.4695993539771429
#>     Attrib V60    0.4399397099094291
#>     Attrib V7    -0.2834532226998503
#>     Attrib V8    -0.5567359937231667
#>     Attrib V9    0.9334493192659693
#> Sigmoid Node 8
#>     Inputs    Weights
#>     Threshold    0.16425461056253368
#>     Attrib V1    0.022096496289960257
#>     Attrib V10    0.3090784315982228
#>     Attrib V11    0.0010741784779311062
#>     Attrib V12    0.08626926884730361
#>     Attrib V13    0.21101821874150384
#>     Attrib V14    -0.4449438663191293
#>     Attrib V15    -0.34395870557326336
#>     Attrib V16    -0.3209988892492739
#>     Attrib V17    -0.14661465223134565
#>     Attrib V18    0.3102544487265553
#>     Attrib V19    0.3949152710841244
#>     Attrib V2    0.02964274610224797
#>     Attrib V20    0.23298447128423233
#>     Attrib V21    0.2866960664954134
#>     Attrib V22    0.40386151812683474
#>     Attrib V23    0.3005998753108369
#>     Attrib V24    0.2185472111136728
#>     Attrib V25    -0.06226423654585552
#>     Attrib V26    -0.3568879106730399
#>     Attrib V27    -0.7437968007638165
#>     Attrib V28    -0.1986341371728454
#>     Attrib V29    -0.27282734262205854
#>     Attrib V3    -0.04397407031988299
#>     Attrib V30    -0.002054211062140608
#>     Attrib V31    -0.28465700775390407
#>     Attrib V32    0.005997165569270582
#>     Attrib V33    0.13638307869772165
#>     Attrib V34    -0.16881631108609751
#>     Attrib V35    0.11921500896182292
#>     Attrib V36    -0.21072837194154523
#>     Attrib V37    -0.2867381986386595
#>     Attrib V38    0.4580067677877438
#>     Attrib V39    0.10390714467420333
#>     Attrib V4    0.35635654924642174
#>     Attrib V40    -0.3196832998056852
#>     Attrib V41    -0.07029642590341807
#>     Attrib V42    -0.21573626111154742
#>     Attrib V43    0.3669641216808484
#>     Attrib V44    0.3284443525795992
#>     Attrib V45    0.23195174212095682
#>     Attrib V46    0.18501146133585075
#>     Attrib V47    -0.009472950158267272
#>     Attrib V48    -0.018596892766922966
#>     Attrib V49    0.3498257783350778
#>     Attrib V5    -0.049386760004605436
#>     Attrib V50    -0.2908627271537873
#>     Attrib V51    -0.059218288832384204
#>     Attrib V52    0.05585512658943465
#>     Attrib V53    0.36474533723397223
#>     Attrib V54    0.20911315558758253
#>     Attrib V55    -0.391930896650182
#>     Attrib V56    0.22070303840756902
#>     Attrib V57    0.07677824092997518
#>     Attrib V58    0.07558704198424714
#>     Attrib V59    0.4217962497785286
#>     Attrib V6    -0.21450950165823676
#>     Attrib V60    0.1888458167203554
#>     Attrib V7    0.22532818488744108
#>     Attrib V8    -0.0196954480817627
#>     Attrib V9    0.5106798117466143
#> Sigmoid Node 9
#>     Inputs    Weights
#>     Threshold    0.3475499205988842
#>     Attrib V1    -0.04636448923851897
#>     Attrib V10    1.068810216143025
#>     Attrib V11    0.6878504135798645
#>     Attrib V12    1.0956671290496083
#>     Attrib V13    0.9545040133251083
#>     Attrib V14    -0.30009600229078487
#>     Attrib V15    -0.29390545846933674
#>     Attrib V16    -0.48587670483920997
#>     Attrib V17    -0.819490378579514
#>     Attrib V18    -0.21593724145558166
#>     Attrib V19    -0.1476706918056576
#>     Attrib V2    0.4461162908022271
#>     Attrib V20    -0.49937271084541796
#>     Attrib V21    0.08533551057469181
#>     Attrib V22    0.31110916456747045
#>     Attrib V23    0.216385931967845
#>     Attrib V24    0.39609672110036015
#>     Attrib V25    0.40810812275315583
#>     Attrib V26    0.8369365727377682
#>     Attrib V27    0.9053637736874661
#>     Attrib V28    1.7746714677513242
#>     Attrib V29    1.2556506213459133
#>     Attrib V3    0.23560581972415204
#>     Attrib V30    0.2523113251634021
#>     Attrib V31    -0.46234430203308646
#>     Attrib V32    0.26304519253415093
#>     Attrib V33    -0.08978439136623767
#>     Attrib V34    -0.33975310516346696
#>     Attrib V35    0.13464756862689756
#>     Attrib V36    -0.6312274416177652
#>     Attrib V37    -0.0820827940524129
#>     Attrib V38    0.0020599938930183246
#>     Attrib V39    0.37909135230932817
#>     Attrib V4    0.5847961329354141
#>     Attrib V40    0.3532382903237735
#>     Attrib V41    1.4685902518609522
#>     Attrib V42    -0.34683278229288
#>     Attrib V43    0.022587782191418927
#>     Attrib V44    -0.1673141283557918
#>     Attrib V45    -0.08798513349013927
#>     Attrib V46    0.49289272739730955
#>     Attrib V47    0.2529421094633597
#>     Attrib V48    0.36699035258003987
#>     Attrib V49    0.8173036359555683
#>     Attrib V5    0.6811895218915456
#>     Attrib V50    -0.8462184189101697
#>     Attrib V51    0.8699175633424896
#>     Attrib V52    0.5767706230120404
#>     Attrib V53    1.1068626501225869
#>     Attrib V54    -0.1812949874022981
#>     Attrib V55    -0.5931739549727431
#>     Attrib V56    0.04618081028786586
#>     Attrib V57    -0.5194212340591059
#>     Attrib V58    0.15655296242705427
#>     Attrib V59    0.6034849648444719
#>     Attrib V6    0.4638067450114473
#>     Attrib V60    0.42018249881255726
#>     Attrib V7    -0.252264504562844
#>     Attrib V8    -0.4986948106270274
#>     Attrib V9    0.9274820300112344
#> Sigmoid Node 10
#>     Inputs    Weights
#>     Threshold    -0.39720640742945
#>     Attrib V1    0.16904152007045378
#>     Attrib V10    -0.7193773385470749
#>     Attrib V11    -0.15398503012973255
#>     Attrib V12    -0.4253598529913148
#>     Attrib V13    -0.5016749575374905
#>     Attrib V14    0.7992183842064691
#>     Attrib V15    0.5296978633408106
#>     Attrib V16    0.702032217420354
#>     Attrib V17    0.32324070397393756
#>     Attrib V18    -0.5583903120638755
#>     Attrib V19    -0.6124150513190652
#>     Attrib V2    -0.01061950723483684
#>     Attrib V20    -0.25430569636108924
#>     Attrib V21    -0.19999534278747794
#>     Attrib V22    -0.6509445730161042
#>     Attrib V23    -0.5012397067242392
#>     Attrib V24    -0.4242138953355559
#>     Attrib V25    -0.025552891407066264
#>     Attrib V26    0.37684283887836856
#>     Attrib V27    0.9609192105315404
#>     Attrib V28    0.05602561874675514
#>     Attrib V29    0.17885080829985076
#>     Attrib V3    0.08559924062875954
#>     Attrib V30    -0.052985913507013704
#>     Attrib V31    0.38070385689960745
#>     Attrib V32    -0.19526707775001811
#>     Attrib V33    -0.17827919719350507
#>     Attrib V34    0.3276601195524625
#>     Attrib V35    -0.06557494958026258
#>     Attrib V36    0.7781853956924089
#>     Attrib V37    0.706291096397504
#>     Attrib V38    -0.5609999450836821
#>     Attrib V39    -0.17422733953240171
#>     Attrib V4    -0.34726934988460373
#>     Attrib V40    0.46053310906976064
#>     Attrib V41    -0.18933281259291743
#>     Attrib V42    0.19040745118032693
#>     Attrib V43    -0.570121699280141
#>     Attrib V44    -0.2647929543979178
#>     Attrib V45    -0.19570564329320625
#>     Attrib V46    -0.41346181038157753
#>     Attrib V47    -0.17529947675369928
#>     Attrib V48    -0.12966327616183299
#>     Attrib V49    -0.7292581668519764
#>     Attrib V5    -0.03009432252631553
#>     Attrib V50    0.7061911302091975
#>     Attrib V51    -0.16524432745905016
#>     Attrib V52    -0.24552357669804178
#>     Attrib V53    -0.477882134325887
#>     Attrib V54    -0.15353441610031582
#>     Attrib V55    0.7570968555231917
#>     Attrib V56    -0.32167757462702684
#>     Attrib V57    0.14101373404824252
#>     Attrib V58    -0.09865365804990785
#>     Attrib V59    -0.560110397319287
#>     Attrib V6    0.2775327724278486
#>     Attrib V60    -0.08015288677821247
#>     Attrib V7    -0.1598993474496605
#>     Attrib V8    0.18462984813473887
#>     Attrib V9    -0.9476498001990321
#> Sigmoid Node 11
#>     Inputs    Weights
#>     Threshold    0.03348519072128351
#>     Attrib V1    0.07416844632748408
#>     Attrib V10    0.19082738139344818
#>     Attrib V11    -0.08426230717770142
#>     Attrib V12    0.06846591738228293
#>     Attrib V13    0.12037991450295742
#>     Attrib V14    -0.35879829964428916
#>     Attrib V15    -0.28812782696789574
#>     Attrib V16    -0.32041201211924125
#>     Attrib V17    -0.03452191784753529
#>     Attrib V18    0.39329873708112395
#>     Attrib V19    0.3797737014195929
#>     Attrib V2    -0.019819324782816877
#>     Attrib V20    0.36941196582538594
#>     Attrib V21    0.29408710901100044
#>     Attrib V22    0.3686433975729773
#>     Attrib V23    0.27007405942784635
#>     Attrib V24    0.1446403105833108
#>     Attrib V25    -0.12149683311012913
#>     Attrib V26    -0.6068536046461632
#>     Attrib V27    -0.9755359827176184
#>     Attrib V28    -0.49455220331357463
#>     Attrib V29    -0.5554964812880824
#>     Attrib V3    -0.04837852270387453
#>     Attrib V30    -0.11779509283245808
#>     Attrib V31    -0.29562935725818407
#>     Attrib V32    -0.043917168049378945
#>     Attrib V33    0.13588083350031585
#>     Attrib V34    -0.09419137428431856
#>     Attrib V35    0.12850708795587393
#>     Attrib V36    -0.2649435635018805
#>     Attrib V37    -0.3832008640492522
#>     Attrib V38    0.43378699621311906
#>     Attrib V39    0.0621698866660825
#>     Attrib V4    0.26601395227541125
#>     Attrib V40    -0.36702110895675055
#>     Attrib V41    -0.24922527740609746
#>     Attrib V42    -0.13173425581218265
#>     Attrib V43    0.3649032453662636
#>     Attrib V44    0.2780474725706556
#>     Attrib V45    0.26345733598835697
#>     Attrib V46    0.12019010638605036
#>     Attrib V47    -0.009744106065507819
#>     Attrib V48    -0.0480472532253486
#>     Attrib V49    0.2531001918966822
#>     Attrib V5    -0.08146116206011138
#>     Attrib V50    -0.13532407625812073
#>     Attrib V51    -0.01987888615231589
#>     Attrib V52    -0.01348651925802368
#>     Attrib V53    0.28670704260153473
#>     Attrib V54    0.3619076381269036
#>     Attrib V55    -0.23979254316209095
#>     Attrib V56    0.31835761638399074
#>     Attrib V57    0.13102353647992052
#>     Attrib V58    0.18277831199653466
#>     Attrib V59    0.37210992070192916
#>     Attrib V6    -0.20375286814878987
#>     Attrib V60    0.19671630342398794
#>     Attrib V7    0.25553122461380795
#>     Attrib V8    0.09816646785531055
#>     Attrib V9    0.4558751341383119
#> Sigmoid Node 12
#>     Inputs    Weights
#>     Threshold    0.3158950728549221
#>     Attrib V1    -0.05867731503917815
#>     Attrib V10    0.4123502689439886
#>     Attrib V11    0.09659103195080361
#>     Attrib V12    0.17180360046465232
#>     Attrib V13    0.285762186310711
#>     Attrib V14    -0.554452928039457
#>     Attrib V15    -0.5242706455034374
#>     Attrib V16    -0.5312328205615648
#>     Attrib V17    -0.28613873070851586
#>     Attrib V18    0.3661494762098802
#>     Attrib V19    0.4873844083036539
#>     Attrib V2    0.0748056921237766
#>     Attrib V20    0.2332131440524262
#>     Attrib V21    0.28368750002617593
#>     Attrib V22    0.5425702298070892
#>     Attrib V23    0.4001328535870453
#>     Attrib V24    0.2269208627269803
#>     Attrib V25    -0.04346861519126046
#>     Attrib V26    -0.27584471138544914
#>     Attrib V27    -0.64158861138182
#>     Attrib V28    0.014095360744257109
#>     Attrib V29    -0.07505204955134435
#>     Attrib V3    -0.10248921772908658
#>     Attrib V30    0.07549326545429347
#>     Attrib V31    -0.4207003000337504
#>     Attrib V32    -0.03345614159151841
#>     Attrib V33    0.13423593400778408
#>     Attrib V34    -0.2189353536436263
#>     Attrib V35    0.2042188703806326
#>     Attrib V36    -0.2868761269883211
#>     Attrib V37    -0.29419823745431395
#>     Attrib V38    0.5463574165404896
#>     Attrib V39    0.1221700909631064
#>     Attrib V4    0.44870354401579954
#>     Attrib V40    -0.3265996484175979
#>     Attrib V41    0.060021434464649866
#>     Attrib V42    -0.21438830592196267
#>     Attrib V43    0.5464945326351988
#>     Attrib V44    0.3796251009971491
#>     Attrib V45    0.2979178333580798
#>     Attrib V46    0.2806153935133349
#>     Attrib V47    -0.022152144839987623
#>     Attrib V48    0.0014689658609943121
#>     Attrib V49    0.4571600158826817
#>     Attrib V5    -6.32619718355503E-4
#>     Attrib V50    -0.4830321041795328
#>     Attrib V51    -0.025500873285489407
#>     Attrib V52    0.13191026032264724
#>     Attrib V53    0.42144872539162603
#>     Attrib V54    0.13874526431441797
#>     Attrib V55    -0.5897359452726008
#>     Attrib V56    0.26529424621788955
#>     Attrib V57    -0.0413993870986665
#>     Attrib V58    0.07087905558945928
#>     Attrib V59    0.4927140457055558
#>     Attrib V6    -0.27311640576723767
#>     Attrib V60    0.09717272035704687
#>     Attrib V7    0.18255548482087483
#>     Attrib V8    -0.03917335586513767
#>     Attrib V9    0.7050923895827146
#> Sigmoid Node 13
#>     Inputs    Weights
#>     Threshold    0.012671804776506333
#>     Attrib V1    0.11021232154596179
#>     Attrib V10    0.17351344075779282
#>     Attrib V11    -0.09986841277318297
#>     Attrib V12    0.011481114608582465
#>     Attrib V13    0.21943108654054716
#>     Attrib V14    -0.3302330056167177
#>     Attrib V15    -0.292508685128078
#>     Attrib V16    -0.3538332883047074
#>     Attrib V17    -0.06453505720274663
#>     Attrib V18    0.38443548190683713
#>     Attrib V19    0.3808654001716364
#>     Attrib V2    0.006521133345889815
#>     Attrib V20    0.3651870606668956
#>     Attrib V21    0.3465174311844093
#>     Attrib V22    0.38683737290057296
#>     Attrib V23    0.2958725990124451
#>     Attrib V24    0.13455754726035082
#>     Attrib V25    -0.13654147243300152
#>     Attrib V26    -0.6044765255904231
#>     Attrib V27    -0.9116974620542057
#>     Attrib V28    -0.4825225862327029
#>     Attrib V29    -0.45491888040520156
#>     Attrib V3    0.043851946251785776
#>     Attrib V30    -0.10171300694109017
#>     Attrib V31    -0.3406031449310502
#>     Attrib V32    -0.02312263320414583
#>     Attrib V33    0.1285774721256719
#>     Attrib V34    -0.11676186684992862
#>     Attrib V35    0.07490124439003684
#>     Attrib V36    -0.28081966555509846
#>     Attrib V37    -0.3221967807118068
#>     Attrib V38    0.415616041928673
#>     Attrib V39    0.14039167919511344
#>     Attrib V4    0.3328027450597128
#>     Attrib V40    -0.3257513834842509
#>     Attrib V41    -0.1813278986513038
#>     Attrib V42    -0.11821860278753187
#>     Attrib V43    0.33662379986996754
#>     Attrib V44    0.24724926908774408
#>     Attrib V45    0.17188227238653142
#>     Attrib V46    0.13505832572728274
#>     Attrib V47    -0.031160154218726102
#>     Attrib V48    -0.10167834312227227
#>     Attrib V49    0.2867798082926871
#>     Attrib V5    -0.06950693661357141
#>     Attrib V50    -0.20159075083916708
#>     Attrib V51    -0.09278714072148203
#>     Attrib V52    0.003925245442690545
#>     Attrib V53    0.3068254588466099
#>     Attrib V54    0.2935125122911553
#>     Attrib V55    -0.2766020819967393
#>     Attrib V56    0.30947531846848264
#>     Attrib V57    0.1251072781902074
#>     Attrib V58    0.1629427091688985
#>     Attrib V59    0.4810890436009532
#>     Attrib V6    -0.18409381201805278
#>     Attrib V60    0.24862225269465177
#>     Attrib V7    0.33153338053484377
#>     Attrib V8    0.04059470748008077
#>     Attrib V9    0.44484389923232714
#> Sigmoid Node 14
#>     Inputs    Weights
#>     Threshold    0.10609531371260529
#>     Attrib V1    0.1388820692705971
#>     Attrib V10    0.2898958106022363
#>     Attrib V11    -0.005174153745394672
#>     Attrib V12    0.09150539081003507
#>     Attrib V13    0.16777837602499834
#>     Attrib V14    -0.4458456400869248
#>     Attrib V15    -0.30676558023345535
#>     Attrib V16    -0.4140196055317806
#>     Attrib V17    -0.11287496648005461
#>     Attrib V18    0.40592012139201883
#>     Attrib V19    0.40527230837302947
#>     Attrib V2    0.014730314667685762
#>     Attrib V20    0.337760076686244
#>     Attrib V21    0.3093230419080949
#>     Attrib V22    0.43140446625369966
#>     Attrib V23    0.32463644077274967
#>     Attrib V24    0.12560870343366243
#>     Attrib V25    -0.1422339321381401
#>     Attrib V26    -0.5579817839342736
#>     Attrib V27    -1.0497149567676451
#>     Attrib V28    -0.5706925473870592
#>     Attrib V29    -0.629097987140686
#>     Attrib V3    -0.1037563293924647
#>     Attrib V30    -0.13510910920422373
#>     Attrib V31    -0.28624979840582104
#>     Attrib V32    -0.02177563556161804
#>     Attrib V33    0.18260193385067772
#>     Attrib V34    -0.1781009002413754
#>     Attrib V35    0.1267638651168693
#>     Attrib V36    -0.34508676505654085
#>     Attrib V37    -0.3993459936622973
#>     Attrib V38    0.3822799007588195
#>     Attrib V39    0.07888067834231179
#>     Attrib V4    0.3131168269911245
#>     Attrib V40    -0.3975914163217757
#>     Attrib V41    -0.23849459114139385
#>     Attrib V42    -0.20278549386828482
#>     Attrib V43    0.39046351768540116
#>     Attrib V44    0.3106342235167487
#>     Attrib V45    0.1652412870878256
#>     Attrib V46    0.17009614564402079
#>     Attrib V47    -0.02605676904932978
#>     Attrib V48    -0.00876839433354127
#>     Attrib V49    0.3711014629168333
#>     Attrib V5    -0.13853473380485176
#>     Attrib V50    -0.19955096007398498
#>     Attrib V51    -0.06624247540585672
#>     Attrib V52    0.017312824463362058
#>     Attrib V53    0.262292266064592
#>     Attrib V54    0.374055653190613
#>     Attrib V55    -0.3079369570421455
#>     Attrib V56    0.31729116364026133
#>     Attrib V57    0.10554733774460304
#>     Attrib V58    0.17844830938711154
#>     Attrib V59    0.44778603869135714
#>     Attrib V6    -0.25503157852134695
#>     Attrib V60    0.2540906211451099
#>     Attrib V7    0.30442262312236784
#>     Attrib V8    0.024710663894496436
#>     Attrib V9    0.5198120892174733
#> Sigmoid Node 15
#>     Inputs    Weights
#>     Threshold    -0.36881677650895994
#>     Attrib V1    0.09734040818481375
#>     Attrib V10    -1.0097085542894817
#>     Attrib V11    -0.3172417260860865
#>     Attrib V12    -0.38055704034684246
#>     Attrib V13    -0.5747118901526985
#>     Attrib V14    1.0678779500414513
#>     Attrib V15    0.9327438996590675
#>     Attrib V16    0.9791075448240254
#>     Attrib V17    0.3434286167799061
#>     Attrib V18    -0.8959629914959839
#>     Attrib V19    -0.9415354155816616
#>     Attrib V2    0.08005591414621141
#>     Attrib V20    -0.6157062983212768
#>     Attrib V21    -0.5368024247865117
#>     Attrib V22    -0.9931015289914795
#>     Attrib V23    -0.7247688612053718
#>     Attrib V24    -0.41611110107166155
#>     Attrib V25    -0.004323733128614662
#>     Attrib V26    0.49924924449059066
#>     Attrib V27    1.3064971536027754
#>     Attrib V28    0.22205165138355412
#>     Attrib V29    0.42462170657071097
#>     Attrib V3    0.22377228174224179
#>     Attrib V30    -0.21128354985907594
#>     Attrib V31    0.7011783891034573
#>     Attrib V32    0.2001262915288817
#>     Attrib V33    -0.11821458184246482
#>     Attrib V34    0.5374322020254076
#>     Attrib V35    -0.28887132561256595
#>     Attrib V36    0.5684167283868529
#>     Attrib V37    0.6910334383568194
#>     Attrib V38    -1.198128763512731
#>     Attrib V39    -0.2376741410688415
#>     Attrib V4    -0.6262730030172872
#>     Attrib V40    0.853390587574714
#>     Attrib V41    0.20616984019413329
#>     Attrib V42    0.3465218877742675
#>     Attrib V43    -0.9025911473599902
#>     Attrib V44    -0.7749676917889736
#>     Attrib V45    -0.5892737293558261
#>     Attrib V46    -0.4862290031908706
#>     Attrib V47    -0.08374122413621095
#>     Attrib V48    0.09365485794601836
#>     Attrib V49    -0.8678750339964653
#>     Attrib V5    0.15209839420459956
#>     Attrib V50    0.7336861344674936
#>     Attrib V51    0.11390518617328084
#>     Attrib V52    -0.25162176048520907
#>     Attrib V53    -0.5648346297232094
#>     Attrib V54    -0.27003461520886907
#>     Attrib V55    0.9488053163587166
#>     Attrib V56    -0.40378765811247974
#>     Attrib V57    0.1416502892653649
#>     Attrib V58    -0.1064907450671765
#>     Attrib V59    -0.6742584387406229
#>     Attrib V6    0.5920024348350557
#>     Attrib V60    -0.06147568466571139
#>     Attrib V7    -0.4379818181223142
#>     Attrib V8    -0.036579093355456255
#>     Attrib V9    -1.3386148413737984
#> Sigmoid Node 16
#>     Inputs    Weights
#>     Threshold    -0.1607630544918468
#>     Attrib V1    0.06641881881619198
#>     Attrib V10    -0.07176765779948528
#>     Attrib V11    -0.0038042458048923164
#>     Attrib V12    -0.08624047234724659
#>     Attrib V13    -0.07372735827292455
#>     Attrib V14    0.1437455549801566
#>     Attrib V15    0.1324169657140944
#>     Attrib V16    0.279713957559418
#>     Attrib V17    0.24142413754281158
#>     Attrib V18    0.039797018287455
#>     Attrib V19    -0.05172443159114453
#>     Attrib V2    -0.015929157286680658
#>     Attrib V20    -0.059705961440372865
#>     Attrib V21    -0.07393524353278061
#>     Attrib V22    -0.11877818762020956
#>     Attrib V23    -0.17259326163555516
#>     Attrib V24    -0.12065666934001817
#>     Attrib V25    0.022484789595208277
#>     Attrib V26    0.05737046596250621
#>     Attrib V27    0.1528516934355651
#>     Attrib V28    -0.06758179235290945
#>     Attrib V29    -0.04914352937959127
#>     Attrib V3    0.03708746869149679
#>     Attrib V30    -0.13650962185970036
#>     Attrib V31    2.5285830670524284E-5
#>     Attrib V32    0.01906488946660169
#>     Attrib V33    0.030714293443607793
#>     Attrib V34    0.21839836093702333
#>     Attrib V35    0.11038578724427457
#>     Attrib V36    0.30415540591837226
#>     Attrib V37    0.29866870875866075
#>     Attrib V38    -0.08371128138063164
#>     Attrib V39    -0.0076399449495427795
#>     Attrib V4    -0.04171162184955905
#>     Attrib V40    0.2095328430546397
#>     Attrib V41    0.14614331527678479
#>     Attrib V42    0.2655292082667706
#>     Attrib V43    -0.013377106813439838
#>     Attrib V44    0.007937746995556053
#>     Attrib V45    0.004234529366998209
#>     Attrib V46    -0.01629247046419781
#>     Attrib V47    0.025988448689101124
#>     Attrib V48    -0.008720196609028442
#>     Attrib V49    -0.1586126484811778
#>     Attrib V5    0.04687089969311382
#>     Attrib V50    0.24398792102275021
#>     Attrib V51    0.020991867096409534
#>     Attrib V52    0.012222817637778091
#>     Attrib V53    -0.05447757219350765
#>     Attrib V54    -0.043875392531723505
#>     Attrib V55    0.16002317852417144
#>     Attrib V56    -0.03323269231600908
#>     Attrib V57    0.12009423933000966
#>     Attrib V58    0.0533632106107483
#>     Attrib V59    -0.13051411397045665
#>     Attrib V6    0.13131707599226955
#>     Attrib V60    -0.015342748863345043
#>     Attrib V7    -0.04056704118285157
#>     Attrib V8    0.04902482671608486
#>     Attrib V9    -0.12019064642591853
#> Sigmoid Node 17
#>     Inputs    Weights
#>     Threshold    -0.08234059719268175
#>     Attrib V1    0.12028513618418306
#>     Attrib V10    0.14256081603011114
#>     Attrib V11    0.05883864851070776
#>     Attrib V12    0.03372876361263347
#>     Attrib V13    0.05571200506171185
#>     Attrib V14    -0.05202856205939692
#>     Attrib V15    0.03316290331273397
#>     Attrib V16    -0.06450866844066928
#>     Attrib V17    -0.04464902424546531
#>     Attrib V18    0.042433508115486004
#>     Attrib V19    0.07087924134230236
#>     Attrib V2    0.14439148102427599
#>     Attrib V20    0.013877916198085672
#>     Attrib V21    0.028593877129038655
#>     Attrib V22    0.08537598018110293
#>     Attrib V23    -0.01399111150216282
#>     Attrib V24    0.016377918384772715
#>     Attrib V25    -0.08531827590171664
#>     Attrib V26    -0.20079472441668658
#>     Attrib V27    -0.24470668007262436
#>     Attrib V28    -0.07301359020297708
#>     Attrib V29    -0.11809602645906275
#>     Attrib V3    0.055078717579144204
#>     Attrib V30    0.011831394868430703
#>     Attrib V31    -0.02191967102722898
#>     Attrib V32    -0.016396738033093435
#>     Attrib V33    0.07440659747898296
#>     Attrib V34    -0.05956722260470366
#>     Attrib V35    0.09255780040511961
#>     Attrib V36    -0.07503014919596723
#>     Attrib V37    -0.08238809135999176
#>     Attrib V38    0.16775729196553632
#>     Attrib V39    0.11932126322838231
#>     Attrib V4    0.16779818491740817
#>     Attrib V40    -0.07258781594375151
#>     Attrib V41    0.006244396414689345
#>     Attrib V42    -0.05648283251728145
#>     Attrib V43    0.12745114744858888
#>     Attrib V44    0.10472396992920484
#>     Attrib V45    0.1303520607676214
#>     Attrib V46    0.027628755382052617
#>     Attrib V47    -0.03732469470182177
#>     Attrib V48    0.0445431588277108
#>     Attrib V49    0.05405464289323046
#>     Attrib V5    0.05321052127733913
#>     Attrib V50    -0.011657527453275139
#>     Attrib V51    0.031956734071755075
#>     Attrib V52    0.04212518618647914
#>     Attrib V53    0.16545894035790862
#>     Attrib V54    0.1118530007139036
#>     Attrib V55    0.05264461349360026
#>     Attrib V56    0.1881262946001739
#>     Attrib V57    0.14697670433629612
#>     Attrib V58    0.1051143865348466
#>     Attrib V59    0.16613487959855197
#>     Attrib V6    0.006701434215703882
#>     Attrib V60    0.1600801610457446
#>     Attrib V7    0.06941002990908664
#>     Attrib V8    0.10201593766460007
#>     Attrib V9    0.18869860304102498
#> Sigmoid Node 18
#>     Inputs    Weights
#>     Threshold    -0.023966850426899527
#>     Attrib V1    0.1216161087096429
#>     Attrib V10    0.15718321077516373
#>     Attrib V11    -0.07573477397878102
#>     Attrib V12    0.014992262401072548
#>     Attrib V13    0.14560926978449015
#>     Attrib V14    -0.24877488187292165
#>     Attrib V15    -0.21961940100137964
#>     Attrib V16    -0.23609466008882202
#>     Attrib V17    -0.08944246725343008
#>     Attrib V18    0.3589838248550377
#>     Attrib V19    0.2768691463291727
#>     Attrib V2    0.05145833535861183
#>     Attrib V20    0.2898185836923953
#>     Attrib V21    0.3012793748052081
#>     Attrib V22    0.3189087610862776
#>     Attrib V23    0.20549097926218932
#>     Attrib V24    0.07250157326408486
#>     Attrib V25    -0.1329089006710927
#>     Attrib V26    -0.46717770001799913
#>     Attrib V27    -0.7807464514843466
#>     Attrib V28    -0.418785985380866
#>     Attrib V29    -0.42898639487773604
#>     Attrib V3    0.055609809171681374
#>     Attrib V30    -0.14419646048795848
#>     Attrib V31    -0.24535453706852664
#>     Attrib V32    -0.02068801343145851
#>     Attrib V33    0.11836508299887545
#>     Attrib V34    -0.08656942732664223
#>     Attrib V35    0.04430929977038001
#>     Attrib V36    -0.180902320128877
#>     Attrib V37    -0.3007845522437495
#>     Attrib V38    0.3037396478779882
#>     Attrib V39    0.11546795690686673
#>     Attrib V4    0.2230127690590171
#>     Attrib V40    -0.28549157150654303
#>     Attrib V41    -0.18040911759747547
#>     Attrib V42    -0.10842744493382649
#>     Attrib V43    0.286627216712193
#>     Attrib V44    0.2195008346352437
#>     Attrib V45    0.12220462896056182
#>     Attrib V46    0.07488144990673631
#>     Attrib V47    -0.007125843821211682
#>     Attrib V48    -0.06169086518321119
#>     Attrib V49    0.2258172894336097
#>     Attrib V5    -0.06503670395966506
#>     Attrib V50    -0.1622276254357299
#>     Attrib V51    0.0018363642047803037
#>     Attrib V52    0.002700721990962358
#>     Attrib V53    0.2738843315747649
#>     Attrib V54    0.24702030970525235
#>     Attrib V55    -0.1574489782322413
#>     Attrib V56    0.29058114484182007
#>     Attrib V57    0.06580650867910214
#>     Attrib V58    0.15818345953187013
#>     Attrib V59    0.39241947506882047
#>     Attrib V6    -0.18492364202637748
#>     Attrib V60    0.2353886923184949
#>     Attrib V7    0.269227386964165
#>     Attrib V8    0.08781372804679542
#>     Attrib V9    0.36314722101892466
#> Sigmoid Node 19
#>     Inputs    Weights
#>     Threshold    0.3183895202961194
#>     Attrib V1    0.010610098566100144
#>     Attrib V10    0.9128171868461321
#>     Attrib V11    0.5878794588563142
#>     Attrib V12    0.9255266902946876
#>     Attrib V13    0.7515863733321008
#>     Attrib V14    -0.24266655888439237
#>     Attrib V15    -0.21135404833712618
#>     Attrib V16    -0.5345399990705235
#>     Attrib V17    -0.8929297179942209
#>     Attrib V18    -0.3544074565923026
#>     Attrib V19    -0.1566457618561694
#>     Attrib V2    0.46321737569904686
#>     Attrib V20    -0.44173712658330594
#>     Attrib V21    0.013746903113640681
#>     Attrib V22    0.25276933650119354
#>     Attrib V23    0.07404519591419471
#>     Attrib V24    0.2078212472129434
#>     Attrib V25    0.257037503315834
#>     Attrib V26    0.6373193670779956
#>     Attrib V27    0.70883872617559
#>     Attrib V28    1.5915783788723825
#>     Attrib V29    1.1598642016864922
#>     Attrib V3    0.15397343599478713
#>     Attrib V30    0.3037416943207168
#>     Attrib V31    -0.39609613929145004
#>     Attrib V32    0.20497111150320824
#>     Attrib V33    0.007660256327481281
#>     Attrib V34    -0.2601749832196761
#>     Attrib V35    0.23947804698704583
#>     Attrib V36    -0.5370557775862791
#>     Attrib V37    -0.11821765293624295
#>     Attrib V38    -0.005742240747006434
#>     Attrib V39    0.29303699772784536
#>     Attrib V4    0.6474740827107304
#>     Attrib V40    0.28035199515490955
#>     Attrib V41    1.1629043741572576
#>     Attrib V42    -0.2832646270358898
#>     Attrib V43    -0.06528461666330916
#>     Attrib V44    -0.16974769182285673
#>     Attrib V45    0.030841511762192266
#>     Attrib V46    0.48697340986503557
#>     Attrib V47    0.20863211734042583
#>     Attrib V48    0.32920687202742394
#>     Attrib V49    0.7453363995079232
#>     Attrib V5    0.6382722070912127
#>     Attrib V50    -0.813126602070761
#>     Attrib V51    0.6921223936214482
#>     Attrib V52    0.4939806536819134
#>     Attrib V53    0.8647040041244178
#>     Attrib V54    -0.06438757956955117
#>     Attrib V55    -0.46017864280366294
#>     Attrib V56    -0.023754501319920386
#>     Attrib V57    -0.5277862265563399
#>     Attrib V58    0.18632724137806886
#>     Attrib V59    0.48404494848735585
#>     Attrib V6    0.32618531032723436
#>     Attrib V60    0.3633916699524253
#>     Attrib V7    -0.17247882413297683
#>     Attrib V8    -0.44437426489547044
#>     Attrib V9    0.8140948076867908
#> Sigmoid Node 20
#>     Inputs    Weights
#>     Threshold    0.29814350380418364
#>     Attrib V1    0.0340592822799136
#>     Attrib V10    0.7050733041039063
#>     Attrib V11    0.3066063291152079
#>     Attrib V12    0.49530670839778157
#>     Attrib V13    0.373448698514275
#>     Attrib V14    -0.4157901735957528
#>     Attrib V15    -0.35180091643399297
#>     Attrib V16    -0.5796043648544053
#>     Attrib V17    -0.720540205954641
#>     Attrib V18    -0.1068907454911164
#>     Attrib V19    0.0713255986569084
#>     Attrib V2    0.24557913502838596
#>     Attrib V20    -0.12728202783877765
#>     Attrib V21    0.17613519953091977
#>     Attrib V22    0.28537102773448925
#>     Attrib V23    0.20250852333811115
#>     Attrib V24    0.23932907516899526
#>     Attrib V25    0.11374605688123315
#>     Attrib V26    0.22844502658180832
#>     Attrib V27    0.10635115132604872
#>     Attrib V28    0.9347651213502103
#>     Attrib V29    0.8035349226242232
#>     Attrib V3    -0.04375099423645688
#>     Attrib V30    0.39689727446092316
#>     Attrib V31    -0.24616097401963818
#>     Attrib V32    0.15736332624110258
#>     Attrib V33    0.03918383549347018
#>     Attrib V34    -0.32026934748170793
#>     Attrib V35    0.08258953974815376
#>     Attrib V36    -0.45148137485119105
#>     Attrib V37    -0.214298995114404
#>     Attrib V38    0.2690458865025742
#>     Attrib V39    0.2670245559939193
#>     Attrib V4    0.5353802303495577
#>     Attrib V40    -0.05868210399007733
#>     Attrib V41    0.564533663364485
#>     Attrib V42    -0.29726860436986596
#>     Attrib V43    0.24832480710395405
#>     Attrib V44    0.1833922876071619
#>     Attrib V45    0.10988878495303198
#>     Attrib V46    0.3572320336887144
#>     Attrib V47    0.19155686880676526
#>     Attrib V48    0.275031051088739
#>     Attrib V49    0.668003275130712
#>     Attrib V5    0.40581071364614685
#>     Attrib V50    -0.6331345323739951
#>     Attrib V51    0.4031880478160132
#>     Attrib V52    0.35949119013139885
#>     Attrib V53    0.5047321457249506
#>     Attrib V54    -0.011532950859045986
#>     Attrib V55    -0.4903675927421914
#>     Attrib V56    0.09064642781299055
#>     Attrib V57    -0.31996503621850214
#>     Attrib V58    0.07638607624506298
#>     Attrib V59    0.4749279881508709
#>     Attrib V6    0.028526487958396782
#>     Attrib V60    0.14745507388941634
#>     Attrib V7    0.02094770521573334
#>     Attrib V8    -0.23494122831218653
#>     Attrib V9    0.769135592051861
#> Sigmoid Node 21
#>     Inputs    Weights
#>     Threshold    -0.2971609836876815
#>     Attrib V1    0.1340172321695206
#>     Attrib V10    -0.7229142480592703
#>     Attrib V11    -0.21092476156482579
#>     Attrib V12    -0.4403426196801539
#>     Attrib V13    -0.5284750790355524
#>     Attrib V14    0.7444821596045975
#>     Attrib V15    0.573569928305789
#>     Attrib V16    0.6812423051136577
#>     Attrib V17    0.3646654483111015
#>     Attrib V18    -0.5586144595881574
#>     Attrib V19    -0.6248329872171716
#>     Attrib V2    -0.05110027499194303
#>     Attrib V20    -0.2705040474963199
#>     Attrib V21    -0.19552663047245436
#>     Attrib V22    -0.6806601526594829
#>     Attrib V23    -0.5583662349503398
#>     Attrib V24    -0.3927755140133047
#>     Attrib V25    -0.02174981024951814
#>     Attrib V26    0.34221569209651614
#>     Attrib V27    0.9041582455495375
#>     Attrib V28    0.009006683912021531
#>     Attrib V29    0.17405811554657555
#>     Attrib V3    0.06985891286531533
#>     Attrib V30    -0.10782471836417731
#>     Attrib V31    0.39381700181078155
#>     Attrib V32    -0.14389298207580786
#>     Attrib V33    -0.20493630886052808
#>     Attrib V34    0.29466877587497936
#>     Attrib V35    -0.11372284204500643
#>     Attrib V36    0.7047479387806436
#>     Attrib V37    0.673591340325763
#>     Attrib V38    -0.6302032278593092
#>     Attrib V39    -0.1660199243434124
#>     Attrib V4    -0.2708559571177911
#>     Attrib V40    0.4534283247446904
#>     Attrib V41    -0.16039475157275124
#>     Attrib V42    0.18046811810651683
#>     Attrib V43    -0.5321208458431945
#>     Attrib V44    -0.2979709723117772
#>     Attrib V45    -0.2742199231977091
#>     Attrib V46    -0.41025852237282967
#>     Attrib V47    -0.1767563621272047
#>     Attrib V48    -0.06508663073567929
#>     Attrib V49    -0.7114672711803224
#>     Attrib V5    0.01231197381552976
#>     Attrib V50    0.6589069284865172
#>     Attrib V51    -0.11891765904370909
#>     Attrib V52    -0.21117454042609987
#>     Attrib V53    -0.5064428241078315
#>     Attrib V54    -0.15694676360137652
#>     Attrib V55    0.7013562934383892
#>     Attrib V56    -0.31441923386750575
#>     Attrib V57    0.23491419370121927
#>     Attrib V58    -0.08557899929174331
#>     Attrib V59    -0.45181247543128966
#>     Attrib V6    0.2551981448472789
#>     Attrib V60    0.0051578654253541
#>     Attrib V7    -0.11883004492521554
#>     Attrib V8    0.11855114267870494
#>     Attrib V9    -0.9054492675908541
#> Sigmoid Node 22
#>     Inputs    Weights
#>     Threshold    -0.09645425847129435
#>     Attrib V1    0.15801976427381093
#>     Attrib V10    0.12001046611409906
#>     Attrib V11    0.0328325271497788
#>     Attrib V12    0.06700766214924199
#>     Attrib V13    0.09971669805927035
#>     Attrib V14    -0.0231103412593163
#>     Attrib V15    -0.06860999581488801
#>     Attrib V16    -0.034768911993935774
#>     Attrib V17    -0.028401067161048996
#>     Attrib V18    0.09287315844940772
#>     Attrib V19    0.07053548742927795
#>     Attrib V2    0.10260141171902122
#>     Attrib V20    0.08670252140191137
#>     Attrib V21    0.0655943069934854
#>     Attrib V22    0.03569988614314343
#>     Attrib V23    -0.027120002873778797
#>     Attrib V24    0.02242668535098925
#>     Attrib V25    -0.101101951075867
#>     Attrib V26    -0.26896724947366346
#>     Attrib V27    -0.377655718737231
#>     Attrib V28    -0.1997220807815667
#>     Attrib V29    -0.13707468296381853
#>     Attrib V3    0.036642375900262966
#>     Attrib V30    -0.056358451501251065
#>     Attrib V31    -0.05232663730498385
#>     Attrib V32    8.925071515500886E-4
#>     Attrib V33    0.006227592581688785
#>     Attrib V34    -0.07131004179716384
#>     Attrib V35    0.05496219593560077
#>     Attrib V36    -0.08309667994434981
#>     Attrib V37    -0.09521677797769418
#>     Attrib V38    0.11632574632779959
#>     Attrib V39    0.06055937249111821
#>     Attrib V4    0.21390457114598754
#>     Attrib V40    -0.06852337679299154
#>     Attrib V41    -0.09639291551972293
#>     Attrib V42    -0.08130177733080118
#>     Attrib V43    0.16411274995728678
#>     Attrib V44    0.07796889467493266
#>     Attrib V45    0.04438629109566673
#>     Attrib V46    0.08314890818250101
#>     Attrib V47    -0.03593459883755613
#>     Attrib V48    0.0279038372123874
#>     Attrib V49    0.1050279384096994
#>     Attrib V5    0.06262300327448618
#>     Attrib V50    -0.027138028519761517
#>     Attrib V51    0.02362173703616438
#>     Attrib V52    0.06463730251729898
#>     Attrib V53    0.18727560033227325
#>     Attrib V54    0.19337005195475548
#>     Attrib V55    0.02840169690428768
#>     Attrib V56    0.2277091152983278
#>     Attrib V57    0.12251786034273104
#>     Attrib V58    0.20305528782617724
#>     Attrib V59    0.24668903039551857
#>     Attrib V6    -0.018539998788538677
#>     Attrib V60    0.20969553013527112
#>     Attrib V7    0.13770960987948916
#>     Attrib V8    0.008297626252963434
#>     Attrib V9    0.2097168564980714
#> Sigmoid Node 23
#>     Inputs    Weights
#>     Threshold    0.06303343164929671
#>     Attrib V1    0.12688709757328978
#>     Attrib V10    0.23784582912240232
#>     Attrib V11    -0.1217004492098188
#>     Attrib V12    0.026988825749874455
#>     Attrib V13    0.17012024226488356
#>     Attrib V14    -0.5077578339376755
#>     Attrib V15    -0.40857074203075777
#>     Attrib V16    -0.4836486597312382
#>     Attrib V17    -0.054864867687082916
#>     Attrib V18    0.5123847786192418
#>     Attrib V19    0.5468920669670774
#>     Attrib V2    -0.045566005246145326
#>     Attrib V20    0.4528746722100484
#>     Attrib V21    0.3922422766705644
#>     Attrib V22    0.5716234953683099
#>     Attrib V23    0.3964726613476789
#>     Attrib V24    0.1532479864644928
#>     Attrib V25    -0.2383402378415027
#>     Attrib V26    -0.7807457996922987
#>     Attrib V27    -1.3861958858355112
#>     Attrib V28    -0.8484115904346353
#>     Attrib V29    -0.8656496300527674
#>     Attrib V3    -0.022242884997723287
#>     Attrib V30    -0.19892635559365507
#>     Attrib V31    -0.3421026158640503
#>     Attrib V32    -0.08497944009756354
#>     Attrib V33    0.20362962903655565
#>     Attrib V34    -0.16495946413132692
#>     Attrib V35    0.1885260110624397
#>     Attrib V36    -0.36704277643440336
#>     Attrib V37    -0.48497108928934257
#>     Attrib V38    0.5194006444819823
#>     Attrib V39    0.03362589918451672
#>     Attrib V4    0.31734121521469605
#>     Attrib V40    -0.5612351915213089
#>     Attrib V41    -0.3989676706422062
#>     Attrib V42    -0.2358729619779897
#>     Attrib V43    0.5372100087231271
#>     Attrib V44    0.3293686447168209
#>     Attrib V45    0.3382951586762892
#>     Attrib V46    0.20160997070089412
#>     Attrib V47    0.006165486423217411
#>     Attrib V48    -0.12342250190107279
#>     Attrib V49    0.33854707243320586
#>     Attrib V5    -0.25224414035713666
#>     Attrib V50    -0.1709063164928419
#>     Attrib V51    -0.18020387269814467
#>     Attrib V52    0.02783086167633143
#>     Attrib V53    0.35348982096593856
#>     Attrib V54    0.42837128374627476
#>     Attrib V55    -0.31708623399405284
#>     Attrib V56    0.4636811182806244
#>     Attrib V57    0.13207240763889394
#>     Attrib V58    0.20641871100121437
#>     Attrib V59    0.5518078448347866
#>     Attrib V6    -0.32859153329334767
#>     Attrib V60    0.26305713233421113
#>     Attrib V7    0.4483227412661824
#>     Attrib V8    0.09966779477030496
#>     Attrib V9    0.6194860620738303
#> Sigmoid Node 24
#>     Inputs    Weights
#>     Threshold    -0.11882003042702202
#>     Attrib V1    0.0796270714023198
#>     Attrib V10    -0.26225086413885423
#>     Attrib V11    -0.05496272865670672
#>     Attrib V12    -0.1959542907873653
#>     Attrib V13    -0.2427804910440418
#>     Attrib V14    0.2970019688630207
#>     Attrib V15    0.26659778550405616
#>     Attrib V16    0.32374413882697556
#>     Attrib V17    0.3427156171278411
#>     Attrib V18    -0.09306049686902348
#>     Attrib V19    -0.12333160764523203
#>     Attrib V2    -0.08105128049423267
#>     Attrib V20    0.01547875135894794
#>     Attrib V21    -0.006780853361765502
#>     Attrib V22    -0.20195573626700747
#>     Attrib V23    -0.20185900455690814
#>     Attrib V24    -0.23467245189960742
#>     Attrib V25    0.032821132640342386
#>     Attrib V26    0.20800171979406762
#>     Attrib V27    0.3429664349720794
#>     Attrib V28    -0.026922255024989638
#>     Attrib V29    0.012663324661351904
#>     Attrib V3    -0.07228059681228727
#>     Attrib V30    -0.06516282439170332
#>     Attrib V31    0.04174014123244474
#>     Attrib V32    -0.11168697534851281
#>     Attrib V33    -0.1535870113065054
#>     Attrib V34    0.1065072952418021
#>     Attrib V35    -0.005676046699123636
#>     Attrib V36    0.432606465162439
#>     Attrib V37    0.2783088591037792
#>     Attrib V38    -0.1645703897370988
#>     Attrib V39    -0.0820490638758719
#>     Attrib V4    -0.07691348948704949
#>     Attrib V40    0.19632660818689243
#>     Attrib V41    -0.11140204877173385
#>     Attrib V42    0.12442716385738761
#>     Attrib V43    -0.09523249211287967
#>     Attrib V44    -0.008822599908202304
#>     Attrib V45    -0.07996496911256301
#>     Attrib V46    -0.16713366230734997
#>     Attrib V47    -0.029941387303976393
#>     Attrib V48    -0.06259602584844204
#>     Attrib V49    -0.31901631648836615
#>     Attrib V5    -0.08546636209591763
#>     Attrib V50    0.3473511994659654
#>     Attrib V51    -0.1361648128695954
#>     Attrib V52    -0.11715241400710706
#>     Attrib V53    -0.3142856086268653
#>     Attrib V54    -0.09683589118262635
#>     Attrib V55    0.25247018994827725
#>     Attrib V56    -0.0883686147194341
#>     Attrib V57    0.1621978740877579
#>     Attrib V58    -0.0608411434302189
#>     Attrib V59    -0.18860732207222994
#>     Attrib V6    0.09558358725304576
#>     Attrib V60    -0.07929747748850652
#>     Attrib V7    -0.04885670588525145
#>     Attrib V8    0.13585534173697852
#>     Attrib V9    -0.3102989587761226
#> Sigmoid Node 25
#>     Inputs    Weights
#>     Threshold    0.3502576379638776
#>     Attrib V1    -0.1232482177782309
#>     Attrib V10    0.9444602496470096
#>     Attrib V11    0.6793765198664218
#>     Attrib V12    1.2350955257079659
#>     Attrib V13    1.0246855510710517
#>     Attrib V14    -0.15903684456272169
#>     Attrib V15    -0.31726075963493067
#>     Attrib V16    -0.5216091123617341
#>     Attrib V17    -0.751294666242045
#>     Attrib V18    -0.10499634807844802
#>     Attrib V19    -0.07440565160863936
#>     Attrib V2    0.4682592127567624
#>     Attrib V20    -0.5628515387984692
#>     Attrib V21    -0.003128102219890386
#>     Attrib V22    0.35421988836082086
#>     Attrib V23    0.32939179558505244
#>     Attrib V24    0.4512727825074918
#>     Attrib V25    0.44039551620644374
#>     Attrib V26    0.9748171552518247
#>     Attrib V27    1.0998579839792226
#>     Attrib V28    1.9691310825627077
#>     Attrib V29    1.4112192634728196
#>     Attrib V3    0.4380435927948999
#>     Attrib V30    0.19307712980924724
#>     Attrib V31    -0.5174859704733398
#>     Attrib V32    0.2982863356271665
#>     Attrib V33    -0.2118680509565802
#>     Attrib V34    -0.46509205370477535
#>     Attrib V35    0.08821921200300355
#>     Attrib V36    -0.7631167675997199
#>     Attrib V37    -0.141049600280553
#>     Attrib V38    -0.07705833053683038
#>     Attrib V39    0.42801486999279226
#>     Attrib V4    0.6312629361893749
#>     Attrib V40    0.38410464670744787
#>     Attrib V41    1.6865400484400652
#>     Attrib V42    -0.22971248361582264
#>     Attrib V43    0.048642203933041805
#>     Attrib V44    -0.04290251098218672
#>     Attrib V45    -0.11124250376261947
#>     Attrib V46    0.39139812548112846
#>     Attrib V47    0.14928236603190598
#>     Attrib V48    0.40670464686534336
#>     Attrib V49    0.9270563295315571
#>     Attrib V5    0.8867754974896266
#>     Attrib V50    -0.8981038342381881
#>     Attrib V51    0.9031429040801602
#>     Attrib V52    0.6560847751051032
#>     Attrib V53    1.2215115464360338
#>     Attrib V54    -0.2661707353660867
#>     Attrib V55    -0.6808361600701107
#>     Attrib V56    0.13781028294043843
#>     Attrib V57    -0.4158360019124869
#>     Attrib V58    0.28463071356173036
#>     Attrib V59    0.7627530845760372
#>     Attrib V6    0.5749329368254431
#>     Attrib V60    0.509328812941514
#>     Attrib V7    -0.49066205565019994
#>     Attrib V8    -0.7282267275528992
#>     Attrib V9    0.8824079067627874
#> Sigmoid Node 26
#>     Inputs    Weights
#>     Threshold    -0.15518578980330697
#>     Attrib V1    0.06803416076953868
#>     Attrib V10    -0.2010843233008837
#>     Attrib V11    -0.0665548442237771
#>     Attrib V12    -0.150461971733317
#>     Attrib V13    -0.1978638045353245
#>     Attrib V14    0.2849497773711181
#>     Attrib V15    0.15902204715526655
#>     Attrib V16    0.2602126311019792
#>     Attrib V17    0.2550861485350243
#>     Attrib V18    -0.11592486996312296
#>     Attrib V19    -0.06414438706934593
#>     Attrib V2    -0.04995132828230771
#>     Attrib V20    0.012507039281010084
#>     Attrib V21    0.009477009002887017
#>     Attrib V22    -0.1428388630911169
#>     Attrib V23    -0.18380630107250262
#>     Attrib V24    -0.17528430921113264
#>     Attrib V25    0.052579775860131864
#>     Attrib V26    0.12787732514248928
#>     Attrib V27    0.3517587659880816
#>     Attrib V28    0.004204318061376492
#>     Attrib V29    0.028358919611877698
#>     Attrib V3    -0.09102393428344568
#>     Attrib V30    -0.07528599268645458
#>     Attrib V31    0.012192769142986972
#>     Attrib V32    -0.1450201481483894
#>     Attrib V33    -0.06374596734997834
#>     Attrib V34    0.08642162894963216
#>     Attrib V35    0.058592414378052855
#>     Attrib V36    0.38916090706737705
#>     Attrib V37    0.2965288120113056
#>     Attrib V38    -0.17398264447207015
#>     Attrib V39    -0.052606299826057516
#>     Attrib V4    -0.06315122737750287
#>     Attrib V40    0.14451921529104703
#>     Attrib V41    -0.11651030313852863
#>     Attrib V42    0.1610459172862007
#>     Attrib V43    -0.09429680225525305
#>     Attrib V44    0.02110596444146957
#>     Attrib V45    -0.04332130949766627
#>     Attrib V46    -0.187259399166592
#>     Attrib V47    -0.09256405460781089
#>     Attrib V48    -0.019853599588372108
#>     Attrib V49    -0.2688407277819993
#>     Attrib V5    -0.08881470496566395
#>     Attrib V50    0.26554509843193613
#>     Attrib V51    -0.15761488566297838
#>     Attrib V52    -0.1562003343300344
#>     Attrib V53    -0.24646931926965093
#>     Attrib V54    -0.07983009602394614
#>     Attrib V55    0.18632640885297236
#>     Attrib V56    -0.08628369046692624
#>     Attrib V57    0.1274253511350729
#>     Attrib V58    -0.051668034612577074
#>     Attrib V59    -0.14205608096854488
#>     Attrib V6    0.09502793247236853
#>     Attrib V60    -0.0037040719678110338
#>     Attrib V7    -0.040980839923534004
#>     Attrib V8    0.12691995229422176
#>     Attrib V9    -0.31894571481878226
#> Sigmoid Node 27
#>     Inputs    Weights
#>     Threshold    0.35401541734191927
#>     Attrib V1    0.049187646657477366
#>     Attrib V10    0.8738032456700795
#>     Attrib V11    0.4830081992666657
#>     Attrib V12    0.5725309023870556
#>     Attrib V13    0.4997511592153303
#>     Attrib V14    -0.42729716557620556
#>     Attrib V15    -0.3354516291425777
#>     Attrib V16    -0.5523233570601761
#>     Attrib V17    -0.813389355666966
#>     Attrib V18    -0.15065088195380943
#>     Attrib V19    -0.043672516937639
#>     Attrib V2    0.2720470199530155
#>     Attrib V20    -0.26318615428841224
#>     Attrib V21    0.11059901201830451
#>     Attrib V22    0.1836218392812947
#>     Attrib V23    -0.001959039240305586
#>     Attrib V24    0.1198525938364593
#>     Attrib V25    0.080854095857257
#>     Attrib V26    0.28486005340257603
#>     Attrib V27    0.11282054974466169
#>     Attrib V28    0.9212578368845455
#>     Attrib V29    0.6992525561914604
#>     Attrib V3    -0.02732171612451628
#>     Attrib V30    0.3019059809577883
#>     Attrib V31    -0.23888267742448727
#>     Attrib V32    0.24606304413587765
#>     Attrib V33    0.08755159436651684
#>     Attrib V34    -0.20044942281724418
#>     Attrib V35    0.13250999825073512
#>     Attrib V36    -0.5327532543117879
#>     Attrib V37    -0.2765274380418518
#>     Attrib V38    0.11628322690609443
#>     Attrib V39    0.25693325034861797
#>     Attrib V4    0.5734031744352617
#>     Attrib V40    -0.09179483028887736
#>     Attrib V41    0.5745946402618847
#>     Attrib V42    -0.3402901243654803
#>     Attrib V43    0.029014683492018026
#>     Attrib V44    0.019150132833501077
#>     Attrib V45    0.10006027338114705
#>     Attrib V46    0.3418717439304513
#>     Attrib V47    0.19200564213218418
#>     Attrib V48    0.32648471677936935
#>     Attrib V49    0.6331310197537884
#>     Attrib V5    0.3389433045392894
#>     Attrib V50    -0.6023068452383277
#>     Attrib V51    0.459732685447128
#>     Attrib V52    0.3380446199379682
#>     Attrib V53    0.5269975200546131
#>     Attrib V54    -0.03136427760470254
#>     Attrib V55    -0.474820297824464
#>     Attrib V56    -0.028814832651377676
#>     Attrib V57    -0.3684252168026362
#>     Attrib V58    0.10008640097855565
#>     Attrib V59    0.3909260600227007
#>     Attrib V6    0.09660797730121423
#>     Attrib V60    0.18053547978265333
#>     Attrib V7    -0.00563518902432828
#>     Attrib V8    -0.19338866297054116
#>     Attrib V9    0.8423811099578236
#> Sigmoid Node 28
#>     Inputs    Weights
#>     Threshold    -0.2785226721855644
#>     Attrib V1    -0.0093577134019249
#>     Attrib V10    -0.797819261009739
#>     Attrib V11    -0.6893955391005139
#>     Attrib V12    -0.8413595108495733
#>     Attrib V13    -0.5210482572432424
#>     Attrib V14    0.34419616988896135
#>     Attrib V15    -0.034170936161207914
#>     Attrib V16    0.1136022029946015
#>     Attrib V17    0.21068434231336308
#>     Attrib V18    -0.31460559890015793
#>     Attrib V19    -0.9253050228500708
#>     Attrib V2    -0.10079654937254134
#>     Attrib V20    -0.7934077063189852
#>     Attrib V21    -0.7383869622215158
#>     Attrib V22    -0.777844724960872
#>     Attrib V23    0.09376660751237785
#>     Attrib V24    0.10968617190984052
#>     Attrib V25    -0.27895310617206953
#>     Attrib V26    -0.26050383677073036
#>     Attrib V27    0.10837037158561476
#>     Attrib V28    -0.4088338065971901
#>     Attrib V29    -0.4455233445832691
#>     Attrib V3    0.37247377928253655
#>     Attrib V30    -0.5404155524817982
#>     Attrib V31    0.02062502187306389
#>     Attrib V32    0.07580499395306362
#>     Attrib V33    0.07243043099979538
#>     Attrib V34    -0.00592258381185551
#>     Attrib V35    0.001100606731111621
#>     Attrib V36    0.9781463186591107
#>     Attrib V37    0.8847050245885768
#>     Attrib V38    -0.0666668040142328
#>     Attrib V39    -0.4528748852543489
#>     Attrib V4    -0.12689327730148497
#>     Attrib V40    0.06453710591302626
#>     Attrib V41    0.12410729651201863
#>     Attrib V42    0.7616798395071275
#>     Attrib V43    0.27978943307888005
#>     Attrib V44    0.11560389105123152
#>     Attrib V45    -0.19185910761490535
#>     Attrib V46    -0.5855320604640295
#>     Attrib V47    -0.5645225034364596
#>     Attrib V48    -0.27471311118731995
#>     Attrib V49    -0.5567774872504277
#>     Attrib V5    -0.5150027404219443
#>     Attrib V50    0.6673706276155532
#>     Attrib V51    0.2975723093891582
#>     Attrib V52    0.35668777124242257
#>     Attrib V53    -0.029685282295289814
#>     Attrib V54    0.013643440107478907
#>     Attrib V55    0.4422419540598299
#>     Attrib V56    0.16743596530338237
#>     Attrib V57    0.7472919969015327
#>     Attrib V58    0.4144983754629791
#>     Attrib V59    0.15190766646316634
#>     Attrib V6    0.21261308214165497
#>     Attrib V60    0.10661508884048028
#>     Attrib V7    0.19411889356019188
#>     Attrib V8    0.6467572749876294
#>     Attrib V9    -0.44333802148345597
#> Sigmoid Node 29
#>     Inputs    Weights
#>     Threshold    0.27739676632066795
#>     Attrib V1    -0.11672677157445731
#>     Attrib V10    0.5138617749152984
#>     Attrib V11    0.24654327830649245
#>     Attrib V12    0.369225357751338
#>     Attrib V13    0.3057948898675969
#>     Attrib V14    -0.44160873765575553
#>     Attrib V15    -0.40447978081344943
#>     Attrib V16    -0.54766864600604
#>     Attrib V17    -0.5416671472004675
#>     Attrib V18    0.030785216499494842
#>     Attrib V19    0.0941461141969812
#>     Attrib V2    0.10378543296927677
#>     Attrib V20    -0.016856680196754802
#>     Attrib V21    0.15638693266731446
#>     Attrib V22    0.3088130465609035
#>     Attrib V23    0.17221024154114087
#>     Attrib V24    0.25559303604514333
#>     Attrib V25    0.12971188732392025
#>     Attrib V26    -0.055263606414727544
#>     Attrib V27    -0.25578167738804347
#>     Attrib V28    0.44721772463801707
#>     Attrib V29    0.32169053203721776
#>     Attrib V3    -0.0352975574743209
#>     Attrib V30    0.14768031861913838
#>     Attrib V31    -0.17599690950202584
#>     Attrib V32    0.22609711302056174
#>     Attrib V33    0.15157896185404113
#>     Attrib V34    -0.17146824609007005
#>     Attrib V35    0.1287743297268221
#>     Attrib V36    -0.44301193294594904
#>     Attrib V37    -0.28621664406499964
#>     Attrib V38    0.21285634160829595
#>     Attrib V39    0.16580255114798118
#>     Attrib V4    0.3176069203908467
#>     Attrib V40    -0.1637135065843119
#>     Attrib V41    0.2972165132963357
#>     Attrib V42    -0.2695275776370182
#>     Attrib V43    0.280079029056445
#>     Attrib V44    0.08654049950947296
#>     Attrib V45    0.12716202352178746
#>     Attrib V46    0.27258502847916255
#>     Attrib V47    0.1640207861402489
#>     Attrib V48    0.168897399003816
#>     Attrib V49    0.5074824344981929
#>     Attrib V5    0.11527114154303024
#>     Attrib V50    -0.47061578876511795
#>     Attrib V51    0.2232893955129093
#>     Attrib V52    0.2665841398746701
#>     Attrib V53    0.39737466953965417
#>     Attrib V54    -0.009252752828072905
#>     Attrib V55    -0.47718778127254
#>     Attrib V56    0.11844100446739138
#>     Attrib V57    -0.22822960222951877
#>     Attrib V58    0.009976082262262266
#>     Attrib V59    0.2765682123747228
#>     Attrib V6    -0.0406943140071936
#>     Attrib V60    0.08046713408930523
#>     Attrib V7    0.059770471374698333
#>     Attrib V8    -0.14657082606489016
#>     Attrib V9    0.6468110363046917
#> Sigmoid Node 30
#>     Inputs    Weights
#>     Threshold    -0.22965026213053785
#>     Attrib V1    0.15416435219787386
#>     Attrib V10    -0.28678161883960696
#>     Attrib V11    -0.030708050065198937
#>     Attrib V12    -0.22549469653173737
#>     Attrib V13    -0.23471396655631202
#>     Attrib V14    0.4307168156929667
#>     Attrib V15    0.35153093342802566
#>     Attrib V16    0.4564631953965963
#>     Attrib V17    0.39658765462322004
#>     Attrib V18    -0.17726286169797728
#>     Attrib V19    -0.2267069615557189
#>     Attrib V2    -0.04846566068480898
#>     Attrib V20    -0.013907738139710168
#>     Attrib V21    0.034397629479249334
#>     Attrib V22    -0.20754461427145435
#>     Attrib V23    -0.2881983375984242
#>     Attrib V24    -0.2962117224196769
#>     Attrib V25    0.060512375870520954
#>     Attrib V26    0.2835730932494481
#>     Attrib V27    0.5303433584989099
#>     Attrib V28    -0.02670007526748512
#>     Attrib V29    0.030676022814379998
#>     Attrib V3    -0.06282864733074921
#>     Attrib V30    0.009081087666898639
#>     Attrib V31    0.17551394443358273
#>     Attrib V32    -0.242160830298634
#>     Attrib V33    -0.20507116851510288
#>     Attrib V34    0.11925035546745148
#>     Attrib V35    5.862867894799459E-4
#>     Attrib V36    0.5022016220607153
#>     Attrib V37    0.4264046827448589
#>     Attrib V38    -0.2660352720188193
#>     Attrib V39    -0.03350225971327212
#>     Attrib V4    -0.08460739872469507
#>     Attrib V40    0.24000013541345439
#>     Attrib V41    -0.18368816314784228
#>     Attrib V42    0.19224207243111036
#>     Attrib V43    -0.2552499402978572
#>     Attrib V44    -0.06725608173045688
#>     Attrib V45    -0.036160409829436344
#>     Attrib V46    -0.21273418199600497
#>     Attrib V47    -0.10471342294267676
#>     Attrib V48    -0.06582350386044244
#>     Attrib V49    -0.42445837519871427
#>     Attrib V5    -0.05260629396190577
#>     Attrib V50    0.4164086053612497
#>     Attrib V51    -0.17210297546078107
#>     Attrib V52    -0.21067375947672035
#>     Attrib V53    -0.33323571072190494
#>     Attrib V54    -0.062350767361421144
#>     Attrib V55    0.36830819092765865
#>     Attrib V56    -0.10820912049366342
#>     Attrib V57    0.11136829764431443
#>     Attrib V58    -0.05079546448314528
#>     Attrib V59    -0.21392516805881845
#>     Attrib V6    0.09953634572189857
#>     Attrib V60    -0.009503952772371595
#>     Attrib V7    -0.0810800325737113
#>     Attrib V8    0.13165381367306925
#>     Attrib V9    -0.5046465411336242
#> Sigmoid Node 31
#>     Inputs    Weights
#>     Threshold    -0.05208584770022763
#>     Attrib V1    0.12449618590422123
#>     Attrib V10    0.09247554258010149
#>     Attrib V11    -0.004331968200811094
#>     Attrib V12    0.011324100110283945
#>     Attrib V13    0.15812089014023997
#>     Attrib V14    -0.10225969109703024
#>     Attrib V15    -0.09312561541563669
#>     Attrib V16    -0.1617281557737573
#>     Attrib V17    -0.015797696424336843
#>     Attrib V18    0.2234126021435445
#>     Attrib V19    0.190863917806877
#>     Attrib V2    0.11187093516132839
#>     Attrib V20    0.20350932006605665
#>     Attrib V21    0.11964266940467445
#>     Attrib V22    0.21581095970815678
#>     Attrib V23    0.15386792503025748
#>     Attrib V24    0.09267227654145706
#>     Attrib V25    -0.13775533501519152
#>     Attrib V26    -0.3542739869187856
#>     Attrib V27    -0.6010926763635024
#>     Attrib V28    -0.34174132663584506
#>     Attrib V29    -0.3383082813495518
#>     Attrib V3    0.0019159344861666538
#>     Attrib V30    -0.12069920698571777
#>     Attrib V31    -0.11866954574571302
#>     Attrib V32    -0.019185710222721614
#>     Attrib V33    0.09596987939478836
#>     Attrib V34    -0.056977176921614706
#>     Attrib V35    0.10282058830489905
#>     Attrib V36    -0.16085131401361988
#>     Attrib V37    -0.15553779047707664
#>     Attrib V38    0.26501998989958914
#>     Attrib V39    0.042483235130803744
#>     Attrib V4    0.21384844797539798
#>     Attrib V40    -0.18402447791845053
#>     Attrib V41    -0.14816264449615
#>     Attrib V42    -0.12039557344063322
#>     Attrib V43    0.2073413667435772
#>     Attrib V44    0.1483178049201257
#>     Attrib V45    0.09632089303381725
#>     Attrib V46    0.05996499675880811
#>     Attrib V47    -0.03607802289026177
#>     Attrib V48    -0.04343310117807973
#>     Attrib V49    0.13153157054886622
#>     Attrib V5    -0.04569105544022115
#>     Attrib V50    -0.0803732853108874
#>     Attrib V51    -0.04757860341226791
#>     Attrib V52    0.035005391620497456
#>     Attrib V53    0.26607160349820697
#>     Attrib V54    0.28390559237701857
#>     Attrib V55    -0.04023841158878938
#>     Attrib V56    0.19342643420091182
#>     Attrib V57    0.11735841089113958
#>     Attrib V58    0.11997925788251304
#>     Attrib V59    0.2792957095949643
#>     Attrib V6    -0.09697187974362033
#>     Attrib V60    0.18510659402159443
#>     Attrib V7    0.19319076813183106
#>     Attrib V8    0.06048099868894955
#>     Attrib V9    0.29229710332025044
#> Sigmoid Node 32
#>     Inputs    Weights
#>     Threshold    -0.14899791505113436
#>     Attrib V1    0.10088325939898125
#>     Attrib V10    -0.018110873626703577
#>     Attrib V11    0.049365359632511895
#>     Attrib V12    0.021787247920412114
#>     Attrib V13    -0.026172545603767607
#>     Attrib V14    0.10240070650909305
#>     Attrib V15    0.058847747004619456
#>     Attrib V16    0.07215163602812114
#>     Attrib V17    0.010981935858144533
#>     Attrib V18    0.032732934995096497
#>     Attrib V19    -0.08666011399622045
#>     Attrib V2    0.04929201095005912
#>     Attrib V20    -0.034896549337537205
#>     Attrib V21    -0.03191483976243049
#>     Attrib V22    -0.07409744462908456
#>     Attrib V23    -0.018798918011351896
#>     Attrib V24    -0.048774618904060575
#>     Attrib V25    -0.05170303647174236
#>     Attrib V26    -0.04529762911943317
#>     Attrib V27    -0.004202941793819422
#>     Attrib V28    0.006992430693695088
#>     Attrib V29    -0.02789462685648609
#>     Attrib V3    0.08993553827056115
#>     Attrib V30    -0.015014387284386919
#>     Attrib V31    -0.03963851511148939
#>     Attrib V32    -0.004396790276736074
#>     Attrib V33    0.04641626210023922
#>     Attrib V34    0.08723561604579182
#>     Attrib V35    0.10303461620326487
#>     Attrib V36    0.1699303031454665
#>     Attrib V37    0.11012782712191434
#>     Attrib V38    -0.025914423650536377
#>     Attrib V39    0.0532020138596903
#>     Attrib V4    0.009056441557721296
#>     Attrib V40    0.08067316540646823
#>     Attrib V41    0.036183579185939264
#>     Attrib V42    0.09672023646498579
#>     Attrib V43    -0.007853978181556637
#>     Attrib V44    0.07039735512486053
#>     Attrib V45    0.07030791050599174
#>     Attrib V46    0.02303931847109469
#>     Attrib V47    0.018385588395492362
#>     Attrib V48    -0.012817652756270026
#>     Attrib V49    0.017913762858239524
#>     Attrib V5    0.05082955494531901
#>     Attrib V50    0.05518526373650889
#>     Attrib V51    0.03349749789866511
#>     Attrib V52    0.0889392165516234
#>     Attrib V53    0.08265994965768135
#>     Attrib V54    0.004306060644040543
#>     Attrib V55    0.06070393743825266
#>     Attrib V56    0.06831624309864562
#>     Attrib V57    0.08570581011040469
#>     Attrib V58    0.13636751429594887
#>     Attrib V59    0.03716525187434432
#>     Attrib V6    0.09297981389136782
#>     Attrib V60    0.059620917679752077
#>     Attrib V7    0.0417475931243038
#>     Attrib V8    0.10364964209193686
#>     Attrib V9    0.05936622313595741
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
#>  0.1594203 
```
