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
#>     Threshold    -0.4017637775245308
#>     Node 2    3.0430061043240997
#>     Node 3    1.5005657893817341
#>     Node 4    0.8139562046671384
#>     Node 5    -1.463598808460282
#>     Node 6    0.9274635616015694
#>     Node 7    1.8544739185288297
#>     Node 8    0.7684278577357697
#>     Node 9    2.6777743356482744
#>     Node 10    -1.3226687559760841
#>     Node 11    1.429955826158865
#>     Node 12    2.3504708583071987
#>     Node 13    0.0687024307915549
#>     Node 14    1.6579270904492511
#>     Node 15    -1.4431204887601747
#>     Node 16    0.8031656978326227
#>     Node 17    -0.31559284469578264
#>     Node 18    -1.189599508446569
#>     Node 19    1.6170222315971654
#>     Node 20    1.8511539649443416
#>     Node 21    -3.0830931779299084
#>     Node 22    1.3989490998207463
#>     Node 23    1.6346746441114326
#>     Node 24    -0.3969523780758245
#>     Node 25    3.923461992144999
#>     Node 26    -0.5321438003590793
#>     Node 27    1.855805754705906
#>     Node 28    -4.976335472533756
#>     Node 29    0.6774835699231082
#>     Node 30    -0.7279168093000319
#>     Node 31    1.918229380982378
#>     Node 32    0.7453331743870266
#> Sigmoid Node 1
#>     Inputs    Weights
#>     Threshold    0.4082808499113849
#>     Node 2    -3.0597523673876865
#>     Node 3    -1.4738568452212526
#>     Node 4    -0.7758350119972608
#>     Node 5    1.4785385461341687
#>     Node 6    -0.9064328451881632
#>     Node 7    -1.8400687963501323
#>     Node 8    -0.812968904590668
#>     Node 9    -2.6777632157580284
#>     Node 10    1.2590154609488318
#>     Node 11    -1.4134177882537824
#>     Node 12    -2.409298467008777
#>     Node 13    -0.02288958982584751
#>     Node 14    -1.5866108707546376
#>     Node 15    1.435511245578121
#>     Node 16    -0.8192503091653374
#>     Node 17    0.3359467596828574
#>     Node 18    1.2169035023924957
#>     Node 19    -1.6076119357977356
#>     Node 20    -1.8327961886556083
#>     Node 21    3.1355369230862338
#>     Node 22    -1.443507526920327
#>     Node 23    -1.6677848093191365
#>     Node 24    0.3717182397325014
#>     Node 25    -3.9235418080042024
#>     Node 26    0.4358664030516457
#>     Node 27    -1.8891162036600537
#>     Node 28    4.941379054889812
#>     Node 29    -0.7134686951546357
#>     Node 30    0.7924268527692043
#>     Node 31    -1.8462942988432605
#>     Node 32    -0.7651611724748124
#> Sigmoid Node 2
#>     Inputs    Weights
#>     Threshold    0.18761510421039151
#>     Attrib V1    1.0100611357470788
#>     Attrib V10    -0.7377647014235958
#>     Attrib V11    0.027099820601617412
#>     Attrib V12    -0.20059442714315123
#>     Attrib V13    -0.0971461919111679
#>     Attrib V14    0.01323837652481438
#>     Attrib V15    0.7340953404804349
#>     Attrib V16    0.23589771070406973
#>     Attrib V17    0.4435173797769379
#>     Attrib V18    0.33627366176296314
#>     Attrib V19    -0.4881727020050803
#>     Attrib V2    0.5110134980606257
#>     Attrib V20    0.8024542345847536
#>     Attrib V21    1.2272312086257922
#>     Attrib V22    1.0309949985770046
#>     Attrib V23    0.46040958556817224
#>     Attrib V24    -0.2193988556858927
#>     Attrib V25    -0.8814190432409641
#>     Attrib V26    -1.032999153536076
#>     Attrib V27    -1.4247551648562509
#>     Attrib V28    -0.5745406601051897
#>     Attrib V29    0.24854494202206837
#>     Attrib V3    0.42403849812916733
#>     Attrib V30    0.1544958086367128
#>     Attrib V31    -1.7235004676719694
#>     Attrib V32    -0.1318786447286593
#>     Attrib V33    0.9555517993367723
#>     Attrib V34    -0.33654148034366704
#>     Attrib V35    -0.734340334082817
#>     Attrib V36    -1.2238106013209602
#>     Attrib V37    -0.8340240045156636
#>     Attrib V38    0.11414655985014105
#>     Attrib V39    0.20126724496831355
#>     Attrib V4    0.08990121060140784
#>     Attrib V40    -0.18376717250037342
#>     Attrib V41    -0.32507969920208984
#>     Attrib V42    0.822993242422248
#>     Attrib V43    0.7331414303197393
#>     Attrib V44    0.09305402930040364
#>     Attrib V45    0.5087197665642212
#>     Attrib V46    0.8775292516263272
#>     Attrib V47    0.010791347626456659
#>     Attrib V48    -0.033739233323838685
#>     Attrib V49    0.09035159591090434
#>     Attrib V5    -0.18694258215013582
#>     Attrib V50    -1.0237092814578188
#>     Attrib V51    -0.5042090239077011
#>     Attrib V52    0.16005278148015706
#>     Attrib V53    0.8283320083142575
#>     Attrib V54    0.8878092201808231
#>     Attrib V55    -0.050445926908499625
#>     Attrib V56    -0.12982394395373478
#>     Attrib V57    0.3655929523538911
#>     Attrib V58    0.8782805750518605
#>     Attrib V59    0.8604885360948322
#>     Attrib V6    -0.668234663312956
#>     Attrib V60    -0.008801650488129477
#>     Attrib V7    0.09287071255784533
#>     Attrib V8    0.19025769974560436
#>     Attrib V9    0.2604104660912728
#> Sigmoid Node 3
#>     Inputs    Weights
#>     Threshold    0.18401238229992523
#>     Attrib V1    0.5075590455541954
#>     Attrib V10    -0.38907744691661694
#>     Attrib V11    -0.006943483847739704
#>     Attrib V12    0.008399915826780667
#>     Attrib V13    -0.010903501201745096
#>     Attrib V14    -0.08009428653597644
#>     Attrib V15    0.324092594137892
#>     Attrib V16    0.035172729934688444
#>     Attrib V17    0.23746989552291284
#>     Attrib V18    0.1504550793644717
#>     Attrib V19    -0.2347708417850707
#>     Attrib V2    0.3125573182326576
#>     Attrib V20    0.25034772472234307
#>     Attrib V21    0.46919038553860837
#>     Attrib V22    0.38107336777531453
#>     Attrib V23    0.06258430871954207
#>     Attrib V24    -0.20239201702846396
#>     Attrib V25    -0.5183250822470049
#>     Attrib V26    -0.5371158837967018
#>     Attrib V27    -0.7803173100711904
#>     Attrib V28    -0.4321585637374665
#>     Attrib V29    -0.13018419359089747
#>     Attrib V3    0.203859597348794
#>     Attrib V30    0.07534220921239038
#>     Attrib V31    -0.7729748026248096
#>     Attrib V32    0.07937928151931312
#>     Attrib V33    0.5578769508292246
#>     Attrib V34    -0.15106000447498297
#>     Attrib V35    -0.34588405703441577
#>     Attrib V36    -0.8033668012418641
#>     Attrib V37    -0.5751793071631155
#>     Attrib V38    -0.030290238040527755
#>     Attrib V39    0.10562679233334726
#>     Attrib V4    0.17410751336623925
#>     Attrib V40    -0.07813280019406078
#>     Attrib V41    -0.11820387903856697
#>     Attrib V42    0.2293329473090356
#>     Attrib V43    0.22981297859613753
#>     Attrib V44    2.481660751765266E-4
#>     Attrib V45    0.24868378470133512
#>     Attrib V46    0.3825128693380024
#>     Attrib V47    -0.01847980011029667
#>     Attrib V48    0.07295999944153242
#>     Attrib V49    0.11445801218491292
#>     Attrib V5    -0.0680444268227083
#>     Attrib V50    -0.5979502105785118
#>     Attrib V51    -0.18966923835583097
#>     Attrib V52    0.1567025177988209
#>     Attrib V53    0.2968213770607426
#>     Attrib V54    0.5084210209824448
#>     Attrib V55    0.09073565393406836
#>     Attrib V56    -0.04457359588562283
#>     Attrib V57    0.2531468216100862
#>     Attrib V58    0.4784767386755941
#>     Attrib V59    0.4673625274830783
#>     Attrib V6    -0.3404791422010883
#>     Attrib V60    -8.313656964098906E-4
#>     Attrib V7    -0.032837264082430186
#>     Attrib V8    0.011350044339977853
#>     Attrib V9    0.13633471029288932
#> Sigmoid Node 4
#>     Inputs    Weights
#>     Threshold    0.06157232639206139
#>     Attrib V1    0.23174586025058516
#>     Attrib V10    -0.06441943940312164
#>     Attrib V11    0.16600172191995755
#>     Attrib V12    0.1595480476865451
#>     Attrib V13    0.05160229240547542
#>     Attrib V14    -0.13351874581258574
#>     Attrib V15    -0.008430342516162101
#>     Attrib V16    -0.12608916320049768
#>     Attrib V17    0.08295096576950133
#>     Attrib V18    0.0029946721971291805
#>     Attrib V19    -0.25801730597665845
#>     Attrib V2    0.09953121629083708
#>     Attrib V20    -0.05928180993995062
#>     Attrib V21    0.12126555186888743
#>     Attrib V22    -0.030793112344995172
#>     Attrib V23    -0.06879863332905932
#>     Attrib V24    -0.1435450369512641
#>     Attrib V25    -0.2777262504240062
#>     Attrib V26    -0.07468216211825811
#>     Attrib V27    -0.14701673306724392
#>     Attrib V28    0.13633460807083425
#>     Attrib V29    0.18443329338333575
#>     Attrib V3    0.08551117488873398
#>     Attrib V30    0.15729728170760404
#>     Attrib V31    -0.35074009564053404
#>     Attrib V32    0.11322301770215955
#>     Attrib V33    0.2517838669227035
#>     Attrib V34    -0.029601342760843984
#>     Attrib V35    -0.02573757194478157
#>     Attrib V36    -0.40892606060931586
#>     Attrib V37    -0.25259494659299925
#>     Attrib V38    0.004901806871361762
#>     Attrib V39    0.08228136268092302
#>     Attrib V4    0.20130662599013427
#>     Attrib V40    -0.11695163579462875
#>     Attrib V41    -0.08439830365065108
#>     Attrib V42    -5.596793368057372E-4
#>     Attrib V43    0.04702418540408414
#>     Attrib V44    0.06539503427853816
#>     Attrib V45    0.3172835765571981
#>     Attrib V46    0.25505967399402935
#>     Attrib V47    -0.011074174436724189
#>     Attrib V48    0.19355382421434536
#>     Attrib V49    0.2024053422602779
#>     Attrib V5    0.022044439909305734
#>     Attrib V50    -0.33511271523743935
#>     Attrib V51    0.0796006995152491
#>     Attrib V52    0.10039274773782965
#>     Attrib V53    0.13735606084871815
#>     Attrib V54    0.16217401144314036
#>     Attrib V55    0.010723277310377186
#>     Attrib V56    -0.14392738844460137
#>     Attrib V57    0.11020680792344134
#>     Attrib V58    0.19128091554392135
#>     Attrib V59    0.1307016056759206
#>     Attrib V6    -0.2207241764240719
#>     Attrib V60    -0.012589792224872484
#>     Attrib V7    -0.12311150276452579
#>     Attrib V8    -0.10043865781479915
#>     Attrib V9    0.2739345744114376
#> Sigmoid Node 5
#>     Inputs    Weights
#>     Threshold    -0.37622480818521065
#>     Attrib V1    -0.36833591053005105
#>     Attrib V10    0.117726338110973
#>     Attrib V11    -0.5646595679415891
#>     Attrib V12    -0.6632830929621851
#>     Attrib V13    -0.2483469693882147
#>     Attrib V14    0.5654124339200084
#>     Attrib V15    0.3274366751843154
#>     Attrib V16    0.288778427076016
#>     Attrib V17    -0.25568959724863327
#>     Attrib V18    -0.27192990477346485
#>     Attrib V19    0.33075115794280036
#>     Attrib V2    0.00939664499966003
#>     Attrib V20    0.1866147030333413
#>     Attrib V21    -0.10669985262970542
#>     Attrib V22    -0.24444086320452546
#>     Attrib V23    -0.18698643029703454
#>     Attrib V24    -0.14536604751248672
#>     Attrib V25    0.16377548586740115
#>     Attrib V26    -0.14056897452353023
#>     Attrib V27    0.1050452429521565
#>     Attrib V28    -0.3569816485633216
#>     Attrib V29    -0.38937161172013707
#>     Attrib V3    0.1287289832676353
#>     Attrib V30    -0.1954105926596579
#>     Attrib V31    0.9495476996017126
#>     Attrib V32    -0.2818800238015261
#>     Attrib V33    -0.5059070644783126
#>     Attrib V34    0.09695250492019075
#>     Attrib V35    0.0513045258643833
#>     Attrib V36    0.7875666977035826
#>     Attrib V37    0.4237057222425661
#>     Attrib V38    -0.25548057151926756
#>     Attrib V39    -0.3650142745068577
#>     Attrib V4    -0.3735313763389976
#>     Attrib V40    0.21441467289857943
#>     Attrib V41    -0.12782745472150187
#>     Attrib V42    -0.05163664945305381
#>     Attrib V43    -0.2723118843216549
#>     Attrib V44    -0.19100307454711507
#>     Attrib V45    -0.6419980899900728
#>     Attrib V46    -0.718962042703689
#>     Attrib V47    -0.04357766574791407
#>     Attrib V48    -0.25319867040000554
#>     Attrib V49    -0.24722423169667732
#>     Attrib V5    0.11731959712880136
#>     Attrib V50    1.0403209010145307
#>     Attrib V51    -0.054507696303938535
#>     Attrib V52    -0.2579267812339746
#>     Attrib V53    -0.14226336520315824
#>     Attrib V54    -0.22194374974281803
#>     Attrib V55    0.2683962646703908
#>     Attrib V56    0.5711531009723254
#>     Attrib V57    -0.08406729923264306
#>     Attrib V58    -0.4382114083276311
#>     Attrib V59    -0.07953773168165486
#>     Attrib V6    0.4088685813326346
#>     Attrib V60    0.2563424486585257
#>     Attrib V7    0.28250449048492765
#>     Attrib V8    0.20712771222359241
#>     Attrib V9    -0.6184503339723392
#> Sigmoid Node 6
#>     Inputs    Weights
#>     Threshold    0.1690733614215492
#>     Attrib V1    0.33529590329517606
#>     Attrib V10    -0.23420978052699293
#>     Attrib V11    0.11195399576163648
#>     Attrib V12    0.19917807708262983
#>     Attrib V13    0.02338064560869693
#>     Attrib V14    -0.1612868370359008
#>     Attrib V15    0.027947551018177717
#>     Attrib V16    -0.009336397271813766
#>     Attrib V17    0.16804431151493926
#>     Attrib V18    0.2012394907222006
#>     Attrib V19    -0.17535822762214084
#>     Attrib V2    0.12119968571335545
#>     Attrib V20    0.0757138757778613
#>     Attrib V21    0.240366694149441
#>     Attrib V22    0.15872127493386426
#>     Attrib V23    0.08151752336903047
#>     Attrib V24    0.00480522622145304
#>     Attrib V25    -0.20037855919500266
#>     Attrib V26    -0.1649512147585951
#>     Attrib V27    -0.2765989552606178
#>     Attrib V28    -0.15403091839170263
#>     Attrib V29    -0.02627768192336591
#>     Attrib V3    0.08876828907672106
#>     Attrib V30    0.035777629186655426
#>     Attrib V31    -0.5550108038093938
#>     Attrib V32    0.09725820254961826
#>     Attrib V33    0.33378757503950857
#>     Attrib V34    -0.09348989307103756
#>     Attrib V35    -0.12559511674791451
#>     Attrib V36    -0.5721408256181393
#>     Attrib V37    -0.3984159070236256
#>     Attrib V38    -0.00651342656351219
#>     Attrib V39    0.053237013626181544
#>     Attrib V4    0.1909448362687682
#>     Attrib V40    -0.11336959987802707
#>     Attrib V41    0.01841276085863085
#>     Attrib V42    0.11003613338188073
#>     Attrib V43    0.14708748352610748
#>     Attrib V44    0.009174789872141223
#>     Attrib V45    0.23235052841151005
#>     Attrib V46    0.2998899478416351
#>     Attrib V47    -0.029926125991634238
#>     Attrib V48    0.07831331175382511
#>     Attrib V49    0.11254203064780066
#>     Attrib V5    -0.0209199484617937
#>     Attrib V50    -0.4037232792037297
#>     Attrib V51    -0.03318383323028708
#>     Attrib V52    0.07539237286573637
#>     Attrib V53    0.2585138674408594
#>     Attrib V54    0.24489689130560596
#>     Attrib V55    -0.05692969451320698
#>     Attrib V56    -0.06607821266545186
#>     Attrib V57    0.16999932405558463
#>     Attrib V58    0.30134445137503096
#>     Attrib V59    0.32978777347350313
#>     Attrib V6    -0.15697526532239978
#>     Attrib V60    0.07050732004318695
#>     Attrib V7    -0.04660627253226856
#>     Attrib V8    -0.0683066660716926
#>     Attrib V9    0.23341554900163408
#> Sigmoid Node 7
#>     Inputs    Weights
#>     Threshold    0.10027504685912449
#>     Attrib V1    0.5412816991350682
#>     Attrib V10    -0.07746699583947335
#>     Attrib V11    0.6888371598158923
#>     Attrib V12    0.5312771400937291
#>     Attrib V13    0.36276896156603716
#>     Attrib V14    -0.44689458394262016
#>     Attrib V15    -0.0891521657986814
#>     Attrib V16    -0.21568546141540376
#>     Attrib V17    0.38013472828868233
#>     Attrib V18    0.41893236002345247
#>     Attrib V19    -0.20354401932383687
#>     Attrib V2    0.024468858654053807
#>     Attrib V20    0.39271661530699853
#>     Attrib V21    0.7328086168255046
#>     Attrib V22    1.0143821014821572
#>     Attrib V23    0.9650914435409624
#>     Attrib V24    0.3283344336842885
#>     Attrib V25    -0.07440819787848821
#>     Attrib V26    0.1427315930184796
#>     Attrib V27    -0.3813437237902697
#>     Attrib V28    0.03779546501888927
#>     Attrib V29    0.38308504512455865
#>     Attrib V3    0.09546575923167791
#>     Attrib V30    0.27143725438544003
#>     Attrib V31    -1.3168894838339422
#>     Attrib V32    0.030039630218896347
#>     Attrib V33    0.649906935679974
#>     Attrib V34    -0.06029417781639066
#>     Attrib V35    0.10387606165591318
#>     Attrib V36    -0.506966949144201
#>     Attrib V37    -0.240579710962625
#>     Attrib V38    0.41907961485596845
#>     Attrib V39    0.24075665234194066
#>     Attrib V4    0.11006216909187864
#>     Attrib V40    -0.2688627525402157
#>     Attrib V41    -0.0782012202301318
#>     Attrib V42    0.20186236109684777
#>     Attrib V43    0.6109920935042218
#>     Attrib V44    0.36692330062930756
#>     Attrib V45    0.670067976467718
#>     Attrib V46    0.8512557547752586
#>     Attrib V47    0.07590676845568048
#>     Attrib V48    -0.04008946641606787
#>     Attrib V49    0.16745713338022003
#>     Attrib V5    -0.3490668900899172
#>     Attrib V50    -0.8993982761705317
#>     Attrib V51    0.03547435551881749
#>     Attrib V52    0.10647494281915443
#>     Attrib V53    0.2348744731553498
#>     Attrib V54    0.47929357228464914
#>     Attrib V55    -0.29941867023323365
#>     Attrib V56    -0.18846546837053102
#>     Attrib V57    -0.08738443735761907
#>     Attrib V58    0.5243534468401995
#>     Attrib V59    0.29302671681230447
#>     Attrib V6    -0.5738552035170248
#>     Attrib V60    -0.12626124908776412
#>     Attrib V7    -0.18420738095319655
#>     Attrib V8    -0.2265777603170259
#>     Attrib V9    0.7808127619906505
#> Sigmoid Node 8
#>     Inputs    Weights
#>     Threshold    0.06713621770531779
#>     Attrib V1    0.20490391454590975
#>     Attrib V10    0.029386611155629128
#>     Attrib V11    0.23484464480491793
#>     Attrib V12    0.20657404471923269
#>     Attrib V13    0.06615053936793411
#>     Attrib V14    -0.24876159526192623
#>     Attrib V15    -0.16159148807431623
#>     Attrib V16    -0.11965200522079084
#>     Attrib V17    0.01952347354843202
#>     Attrib V18    -0.08278642948252256
#>     Attrib V19    -0.26673645417241487
#>     Attrib V2    0.09338377341503697
#>     Attrib V20    -0.20725807142328107
#>     Attrib V21    -0.07843466457708985
#>     Attrib V22    -0.16112151115902545
#>     Attrib V23    -0.10496226936848078
#>     Attrib V24    -0.031681699115753394
#>     Attrib V25    -0.12154577184798253
#>     Attrib V26    0.11174025191989448
#>     Attrib V27    0.08632695020861234
#>     Attrib V28    0.2585970688792404
#>     Attrib V29    0.2090639641050035
#>     Attrib V3    0.042164606639091926
#>     Attrib V30    0.17310852674080743
#>     Attrib V31    -0.28707105781847375
#>     Attrib V32    0.150391587160442
#>     Attrib V33    0.21384795830113407
#>     Attrib V34    0.035657094248581336
#>     Attrib V35    0.14824685934554216
#>     Attrib V36    -0.15178941660075845
#>     Attrib V37    -0.07866520877874189
#>     Attrib V38    0.1534916605967646
#>     Attrib V39    0.09744477612170531
#>     Attrib V4    0.26709545784736827
#>     Attrib V40    -0.10880838421502786
#>     Attrib V41    -0.0233930584720096
#>     Attrib V42    -0.18733262529113104
#>     Attrib V43    0.017344475241180737
#>     Attrib V44    0.1453831968663907
#>     Attrib V45    0.3062944297283453
#>     Attrib V46    0.2927914702815625
#>     Attrib V47    0.016312010667647266
#>     Attrib V48    0.1892559336974673
#>     Attrib V49    0.18941976288212414
#>     Attrib V5    -0.021175292019428627
#>     Attrib V50    -0.3333106224221965
#>     Attrib V51    0.03582510597644605
#>     Attrib V52    0.07210496898378489
#>     Attrib V53    0.1079558791182448
#>     Attrib V54    0.16105488234227813
#>     Attrib V55    -0.01879045892877843
#>     Attrib V56    -0.200917942853476
#>     Attrib V57    0.13375966535020203
#>     Attrib V58    0.13482863088189312
#>     Attrib V59    0.1046585486568298
#>     Attrib V6    -0.1598826633914189
#>     Attrib V60    0.07970681510129861
#>     Attrib V7    -0.10955276789163225
#>     Attrib V8    -0.13448170195759251
#>     Attrib V9    0.27883726809923565
#> Sigmoid Node 9
#>     Inputs    Weights
#>     Threshold    0.1940357544871133
#>     Attrib V1    0.4351132962558658
#>     Attrib V10    0.7998077423791047
#>     Attrib V11    1.2439024669290146
#>     Attrib V12    1.1792958016645232
#>     Attrib V13    0.4501006187504526
#>     Attrib V14    -1.1284356933670865
#>     Attrib V15    -1.0388575773258362
#>     Attrib V16    -0.6479964412510306
#>     Attrib V17    0.06433578137600414
#>     Attrib V18    -0.0025441004184796733
#>     Attrib V19    -0.4082512848418472
#>     Attrib V2    0.0898777794857628
#>     Attrib V20    -0.5313073375960906
#>     Attrib V21    -0.21231479095341
#>     Attrib V22    -0.12240437513333532
#>     Attrib V23    0.3005379487467542
#>     Attrib V24    0.3204069990828244
#>     Attrib V25    0.1412463946250287
#>     Attrib V26    0.8890469038476017
#>     Attrib V27    0.6073707948752844
#>     Attrib V28    0.8568536657164177
#>     Attrib V29    0.29806933276556546
#>     Attrib V3    -0.3055593834870302
#>     Attrib V30    0.21833264253713533
#>     Attrib V31    -0.8762399656098886
#>     Attrib V32    0.3703682616079796
#>     Attrib V33    0.29403983783455295
#>     Attrib V34    0.31486097931510015
#>     Attrib V35    0.9176067601579133
#>     Attrib V36    -0.49361566585289307
#>     Attrib V37    -0.2598424711735116
#>     Attrib V38    0.1260588290371403
#>     Attrib V39    0.10557963324970876
#>     Attrib V4    0.455035884185391
#>     Attrib V40    -0.32817339757951486
#>     Attrib V41    0.4035935283144944
#>     Attrib V42    -0.5898993738043898
#>     Attrib V43    -0.058159762334504574
#>     Attrib V44    0.21475073588371743
#>     Attrib V45    0.8389201647106758
#>     Attrib V46    0.9667817604619291
#>     Attrib V47    0.33709547269004964
#>     Attrib V48    0.4507261224786997
#>     Attrib V49    0.4848579650835187
#>     Attrib V5    -0.18692464243361653
#>     Attrib V50    -0.7576290256613776
#>     Attrib V51    1.1207128394543733
#>     Attrib V52    0.377179515366116
#>     Attrib V53    -0.09606197446642428
#>     Attrib V54    0.38924240484900835
#>     Attrib V55    -0.027495857767693675
#>     Attrib V56    -0.6798439324554737
#>     Attrib V57    -0.38862090735124927
#>     Attrib V58    0.18843474028284835
#>     Attrib V59    -0.3879450934390467
#>     Attrib V6    -0.22605976492627455
#>     Attrib V60    -0.04829480432652142
#>     Attrib V7    -0.34454227042184093
#>     Attrib V8    -0.2040185274308065
#>     Attrib V9    1.2504596264679995
#> Sigmoid Node 10
#>     Inputs    Weights
#>     Threshold    -0.3259903642056113
#>     Attrib V1    -0.2778460783518954
#>     Attrib V10    0.19495324653558643
#>     Attrib V11    -0.456994184113935
#>     Attrib V12    -0.48078239259888084
#>     Attrib V13    -0.14119277635444763
#>     Attrib V14    0.511929293399398
#>     Attrib V15    0.2295764326943901
#>     Attrib V16    0.3257804740597323
#>     Attrib V17    -0.2519446475970186
#>     Attrib V18    -0.18200410083455612
#>     Attrib V19    0.37706952682516715
#>     Attrib V2    0.023441733965705033
#>     Attrib V20    0.26351088693527963
#>     Attrib V21    -0.042653227783947964
#>     Attrib V22    -0.21488526033761646
#>     Attrib V23    -0.1997295223809854
#>     Attrib V24    -0.214915931770251
#>     Attrib V25    -0.04478096023064489
#>     Attrib V26    -0.16091654648302225
#>     Attrib V27    0.08792263803175279
#>     Attrib V28    -0.31354015456114775
#>     Attrib V29    -0.4162311601018328
#>     Attrib V3    0.06712362063776352
#>     Attrib V30    -0.1748183214996264
#>     Attrib V31    0.8724857677097821
#>     Attrib V32    -0.31419600495282946
#>     Attrib V33    -0.4454882283217125
#>     Attrib V34    0.18349272982010986
#>     Attrib V35    0.18216071223997793
#>     Attrib V36    0.7412823481844314
#>     Attrib V37    0.4497895205787561
#>     Attrib V38    -0.18313378339950961
#>     Attrib V39    -0.3545124600081991
#>     Attrib V4    -0.2612828589159713
#>     Attrib V40    0.2604241489590288
#>     Attrib V41    0.04659986825976929
#>     Attrib V42    -0.09366194747795885
#>     Attrib V43    -0.28302903128837437
#>     Attrib V44    -0.21144831868709585
#>     Attrib V45    -0.5051811402817274
#>     Attrib V46    -0.5807319704339868
#>     Attrib V47    -0.0010239201398480563
#>     Attrib V48    -0.2672936150784157
#>     Attrib V49    -0.20688838267903908
#>     Attrib V5    0.13895267683783522
#>     Attrib V50    0.9658660695790016
#>     Attrib V51    0.06753100035697288
#>     Attrib V52    -0.16467440961465118
#>     Attrib V53    -0.1295745830999776
#>     Attrib V54    -0.21773619109363193
#>     Attrib V55    0.2183132218886127
#>     Attrib V56    0.36335830364526295
#>     Attrib V57    -0.05811433825136765
#>     Attrib V58    -0.37252820774543355
#>     Attrib V59    -0.1868535685204494
#>     Attrib V6    0.43837139019098115
#>     Attrib V60    0.16268624089858993
#>     Attrib V7    0.23441546547695735
#>     Attrib V8    0.2294595381565804
#>     Attrib V9    -0.4736894065691597
#> Sigmoid Node 11
#>     Inputs    Weights
#>     Threshold    0.2605073039944425
#>     Attrib V1    0.2854511910903669
#>     Attrib V10    -0.08541435114182164
#>     Attrib V11    0.45573458171905995
#>     Attrib V12    0.5601161604583627
#>     Attrib V13    0.23140499177396628
#>     Attrib V14    -0.5511659945015353
#>     Attrib V15    -0.29462696251675113
#>     Attrib V16    -0.24645464678249626
#>     Attrib V17    0.38134286708630144
#>     Attrib V18    0.3148120911582829
#>     Attrib V19    -0.2181787410016195
#>     Attrib V2    -0.024903578600200253
#>     Attrib V20    0.03755099648712066
#>     Attrib V21    0.16925400969298698
#>     Attrib V22    0.2870320506149473
#>     Attrib V23    0.39508159120530234
#>     Attrib V24    0.24763363482457248
#>     Attrib V25    -0.031175634247254412
#>     Attrib V26    0.08608793448375844
#>     Attrib V27    -0.12257698425968182
#>     Attrib V28    0.2722379122935176
#>     Attrib V29    0.2807490878752576
#>     Attrib V3    -0.03740794793057375
#>     Attrib V30    0.2521809033924693
#>     Attrib V31    -0.8924270225629349
#>     Attrib V32    0.22881249672379372
#>     Attrib V33    0.5257242593296213
#>     Attrib V34    0.13758099906132734
#>     Attrib V35    0.34503378618402925
#>     Attrib V36    -0.47094412689212123
#>     Attrib V37    -0.24472335285888439
#>     Attrib V38    0.36060777456600684
#>     Attrib V39    0.2112719700279586
#>     Attrib V4    0.10150106179218009
#>     Attrib V40    -0.17918084524881486
#>     Attrib V41    0.019221559023017473
#>     Attrib V42    -0.04190772268457471
#>     Attrib V43    0.2910860523684502
#>     Attrib V44    0.3392746515694482
#>     Attrib V45    0.7170541120225089
#>     Attrib V46    0.6357950053474405
#>     Attrib V47    0.018113155545094593
#>     Attrib V48    0.18368762143924447
#>     Attrib V49    0.21455765713836136
#>     Attrib V5    -0.15179756578670764
#>     Attrib V50    -0.8694186784765975
#>     Attrib V51    0.08666859137591688
#>     Attrib V52    0.09903491452486582
#>     Attrib V53    0.15660069047168726
#>     Attrib V54    0.321499436539682
#>     Attrib V55    -0.2585837226989977
#>     Attrib V56    -0.2629254474474882
#>     Attrib V57    -0.04055469714911472
#>     Attrib V58    0.2883693796389942
#>     Attrib V59    0.034052607032716245
#>     Attrib V6    -0.3263238295538615
#>     Attrib V60    -0.19234934041749993
#>     Attrib V7    -0.3162241366609928
#>     Attrib V8    -0.28277545665836495
#>     Attrib V9    0.6114087055220421
#> Sigmoid Node 12
#>     Inputs    Weights
#>     Threshold    0.28461602447495377
#>     Attrib V1    0.714743387995317
#>     Attrib V10    -0.49263626117295184
#>     Attrib V11    0.37393295356979206
#>     Attrib V12    0.20068520394395586
#>     Attrib V13    0.12179876303978818
#>     Attrib V14    -0.2600474609394801
#>     Attrib V15    0.3369535464277326
#>     Attrib V16    0.04205194410714152
#>     Attrib V17    0.434217421448461
#>     Attrib V18    0.3752042590893159
#>     Attrib V19    -0.3232550621840696
#>     Attrib V2    0.31974438866706784
#>     Attrib V20    0.5069264186778686
#>     Attrib V21    0.860469701905457
#>     Attrib V22    0.9749156804778215
#>     Attrib V23    0.657024067076284
#>     Attrib V24    0.01639522492600098
#>     Attrib V25    -0.535579561546948
#>     Attrib V26    -0.6055304943360723
#>     Attrib V27    -1.0681741958667725
#>     Attrib V28    -0.5326401919693913
#>     Attrib V29    0.015983675788429807
#>     Attrib V3    0.19595671233341885
#>     Attrib V30    0.1267988175203338
#>     Attrib V31    -1.4997877475415646
#>     Attrib V32    0.010433285977110556
#>     Attrib V33    0.9740126757655455
#>     Attrib V34    -0.15449792670163254
#>     Attrib V35    -0.4739257257572157
#>     Attrib V36    -1.1841080898913676
#>     Attrib V37    -0.9600703095597374
#>     Attrib V38    0.0629824223703828
#>     Attrib V39    0.08901216859266911
#>     Attrib V4    0.09475338315053168
#>     Attrib V40    -0.2160361163148876
#>     Attrib V41    -0.21760076066017617
#>     Attrib V42    0.5948858713647971
#>     Attrib V43    0.7414827306399036
#>     Attrib V44    0.0788725394325817
#>     Attrib V45    0.5940100323287235
#>     Attrib V46    0.8834526965653752
#>     Attrib V47    0.10425601250692437
#>     Attrib V48    0.21280991867801327
#>     Attrib V49    0.19987267777586532
#>     Attrib V5    -0.2944881481401019
#>     Attrib V50    -1.049654372411535
#>     Attrib V51    -0.19288105269735156
#>     Attrib V52    0.17124222316084434
#>     Attrib V53    0.5827032919049883
#>     Attrib V54    0.6789216996248805
#>     Attrib V55    -0.21059098625866743
#>     Attrib V56    -0.09135845090634952
#>     Attrib V57    0.2678913438442105
#>     Attrib V58    0.7449882917108928
#>     Attrib V59    0.6448751718646756
#>     Attrib V6    -0.6338788709179141
#>     Attrib V60    -0.07027482887804258
#>     Attrib V7    0.061422823290347095
#>     Attrib V8    0.13333360718928022
#>     Attrib V9    0.5204898300062304
#> Sigmoid Node 13
#>     Inputs    Weights
#>     Threshold    -0.2195333028385225
#>     Attrib V1    0.08745752009471883
#>     Attrib V10    0.02511958266993927
#>     Attrib V11    0.03342360136849257
#>     Attrib V12    0.027523100628350925
#>     Attrib V13    0.07765958217816031
#>     Attrib V14    0.060160687772406206
#>     Attrib V15    0.023466350359316056
#>     Attrib V16    0.0014816248305737482
#>     Attrib V17    0.07441378746635356
#>     Attrib V18    0.05791717872051453
#>     Attrib V19    0.008511677661469865
#>     Attrib V2    0.06378870435531978
#>     Attrib V20    0.05160388264007144
#>     Attrib V21    0.018833748911043897
#>     Attrib V22    -0.04659013673985046
#>     Attrib V23    0.016562909666921085
#>     Attrib V24    -0.013344686316710864
#>     Attrib V25    -0.006008067251627668
#>     Attrib V26    -0.10110947242232639
#>     Attrib V27    -0.02626534943710568
#>     Attrib V28    -0.09096978063047811
#>     Attrib V29    -0.04863206281301892
#>     Attrib V3    0.15312097554317708
#>     Attrib V30    -0.007764856479340211
#>     Attrib V31    -0.04441383668525988
#>     Attrib V32    0.03564472706284059
#>     Attrib V33    0.0400481268233539
#>     Attrib V34    0.08359032922141135
#>     Attrib V35    0.06357949504339443
#>     Attrib V36    0.04853580648859541
#>     Attrib V37    0.07626210792434915
#>     Attrib V38    0.0580206243501259
#>     Attrib V39    0.10454628533615655
#>     Attrib V4    0.09516130194221165
#>     Attrib V40    0.08301960917930604
#>     Attrib V41    0.0540064241574791
#>     Attrib V42    0.043195648760658296
#>     Attrib V43    0.020008777207735813
#>     Attrib V44    0.07573834551915133
#>     Attrib V45    0.04207832955101651
#>     Attrib V46    0.08584170614893792
#>     Attrib V47    0.08390795933550615
#>     Attrib V48    0.03507285380423418
#>     Attrib V49    0.10523298633605122
#>     Attrib V5    0.1043506937082354
#>     Attrib V50    0.03573722608231426
#>     Attrib V51    -0.018320096531608324
#>     Attrib V52    -0.006671423880991798
#>     Attrib V53    0.06779794735200213
#>     Attrib V54    0.03744918733572178
#>     Attrib V55    0.047902932844172186
#>     Attrib V56    0.10388649084777922
#>     Attrib V57    0.11354636088952068
#>     Attrib V58    0.08371289575568554
#>     Attrib V59    0.13058460017872098
#>     Attrib V6    0.1075421147575784
#>     Attrib V60    0.15938021059483648
#>     Attrib V7    0.10065848465986262
#>     Attrib V8    0.01870251702392724
#>     Attrib V9    0.0747139689326894
#> Sigmoid Node 14
#>     Inputs    Weights
#>     Threshold    0.308533710410451
#>     Attrib V1    0.5593046229256753
#>     Attrib V10    -0.35313684737923656
#>     Attrib V11    0.16194290847616305
#>     Attrib V12    0.14679701267125242
#>     Attrib V13    -0.057250264733937725
#>     Attrib V14    -0.27430627276179415
#>     Attrib V15    0.22775939387998653
#>     Attrib V16    -0.03581485271611466
#>     Attrib V17    0.24680562539670137
#>     Attrib V18    0.1631538031854051
#>     Attrib V19    -0.37344035578295026
#>     Attrib V2    0.29393437089310015
#>     Attrib V20    0.14025278658266468
#>     Attrib V21    0.43190438607260195
#>     Attrib V22    0.33999862308367645
#>     Attrib V23    0.07164300449858793
#>     Attrib V24    -0.2387801297846585
#>     Attrib V25    -0.556651987112055
#>     Attrib V26    -0.4982831424109306
#>     Attrib V27    -0.8082703464625328
#>     Attrib V28    -0.5008466204708875
#>     Attrib V29    -0.18003328082549366
#>     Attrib V3    0.08262400301066485
#>     Attrib V30    0.07763138697309509
#>     Attrib V31    -0.7908061189955065
#>     Attrib V32    0.163196434222715
#>     Attrib V33    0.6437855615650617
#>     Attrib V34    -0.08857336661912202
#>     Attrib V35    -0.29592344619236044
#>     Attrib V36    -0.9610961243794953
#>     Attrib V37    -0.6616963965641957
#>     Attrib V38    -0.045471451035608436
#>     Attrib V39    0.07325852405432721
#>     Attrib V4    0.14895557748070012
#>     Attrib V40    -0.11331609962728365
#>     Attrib V41    -0.14359655933537724
#>     Attrib V42    0.14845980936415729
#>     Attrib V43    0.2258286062221341
#>     Attrib V44    0.01039872231596737
#>     Attrib V45    0.262651734281558
#>     Attrib V46    0.4526990608033224
#>     Attrib V47    -0.03706095897353443
#>     Attrib V48    0.22852255718414236
#>     Attrib V49    0.19257981219288475
#>     Attrib V5    -0.14766659843429938
#>     Attrib V50    -0.7463130550630415
#>     Attrib V51    -0.13281995101365732
#>     Attrib V52    0.15386193251743355
#>     Attrib V53    0.19612264242317692
#>     Attrib V54    0.5322938201847128
#>     Attrib V55    0.05290773537634675
#>     Attrib V56    -0.0778734953140952
#>     Attrib V57    0.22152488997685982
#>     Attrib V58    0.46472448059901955
#>     Attrib V59    0.4197511888413842
#>     Attrib V6    -0.35639314333855604
#>     Attrib V60    0.020026706561188934
#>     Attrib V7    -0.026165611637744664
#>     Attrib V8    -0.08092062973019076
#>     Attrib V9    0.2492301861122956
#> Sigmoid Node 15
#>     Inputs    Weights
#>     Threshold    -0.38351400470230196
#>     Attrib V1    -0.3844818392539373
#>     Attrib V10    0.031466711035382115
#>     Attrib V11    -0.6617698230925126
#>     Attrib V12    -0.59064422051234
#>     Attrib V13    -0.23609247740675549
#>     Attrib V14    0.5474672643627859
#>     Attrib V15    0.35733217907991977
#>     Attrib V16    0.32506693682783944
#>     Attrib V17    -0.2557810714408648
#>     Attrib V18    -0.24712895936196663
#>     Attrib V19    0.39261602853026717
#>     Attrib V2    -0.048629787110388435
#>     Attrib V20    0.25096163815147304
#>     Attrib V21    -0.13984378854896418
#>     Attrib V22    -0.17037337941174543
#>     Attrib V23    -0.21182164698258502
#>     Attrib V24    -0.07856314093446061
#>     Attrib V25    0.17936157993123447
#>     Attrib V26    -0.06786877342176498
#>     Attrib V27    0.06466060550205419
#>     Attrib V28    -0.34742935010459175
#>     Attrib V29    -0.40950764408418583
#>     Attrib V3    0.15224779025844884
#>     Attrib V30    -0.22561890073215762
#>     Attrib V31    0.9372786903183016
#>     Attrib V32    -0.28151530425680954
#>     Attrib V33    -0.49531310389812744
#>     Attrib V34    0.127880894029724
#>     Attrib V35    -0.022000861769566213
#>     Attrib V36    0.7371992373182665
#>     Attrib V37    0.45847681547598396
#>     Attrib V38    -0.18121727067045143
#>     Attrib V39    -0.3097527094655951
#>     Attrib V4    -0.3288145861956996
#>     Attrib V40    0.1996096150003989
#>     Attrib V41    -0.14093334143183725
#>     Attrib V42    -0.13159061052791138
#>     Attrib V43    -0.3189274063041768
#>     Attrib V44    -0.25842423708752826
#>     Attrib V45    -0.5675340217243502
#>     Attrib V46    -0.64714171470129
#>     Attrib V47    -0.03879741044880708
#>     Attrib V48    -0.22246230178358609
#>     Attrib V49    -0.2195636805166594
#>     Attrib V5    0.1076163016990659
#>     Attrib V50    1.0197724498486365
#>     Attrib V51    -0.0996438762472023
#>     Attrib V52    -0.25263904039393903
#>     Attrib V53    -0.022242446837362928
#>     Attrib V54    -0.21163154599252906
#>     Attrib V55    0.22278121068791495
#>     Attrib V56    0.6211016057714104
#>     Attrib V57    -0.044138996771288026
#>     Attrib V58    -0.4218148718238952
#>     Attrib V59    -0.05704675053753408
#>     Attrib V6    0.3618987715146154
#>     Attrib V60    0.21392423684634018
#>     Attrib V7    0.21879742703410363
#>     Attrib V8    0.1514041002258136
#>     Attrib V9    -0.61477738450656
#> Sigmoid Node 16
#>     Inputs    Weights
#>     Threshold    0.06485291030875279
#>     Attrib V1    0.28111678010316077
#>     Attrib V10    -0.1780140859165516
#>     Attrib V11    0.07858272527249106
#>     Attrib V12    0.11199731505272224
#>     Attrib V13    0.04503013233432897
#>     Attrib V14    -0.16103515356571954
#>     Attrib V15    0.019178542830088862
#>     Attrib V16    -0.00502363504937122
#>     Attrib V17    0.17633286772645765
#>     Attrib V18    0.15858779511246224
#>     Attrib V19    -0.13894828724253347
#>     Attrib V2    0.07429343489205106
#>     Attrib V20    0.024959748425860007
#>     Attrib V21    0.16339893833062055
#>     Attrib V22    0.0997430181757704
#>     Attrib V23    -0.022744134736334472
#>     Attrib V24    -0.02529979926044091
#>     Attrib V25    -0.20175728367900764
#>     Attrib V26    -0.18971161070589102
#>     Attrib V27    -0.2939437186964614
#>     Attrib V28    -0.09963554527636367
#>     Attrib V29    -0.00407773335246692
#>     Attrib V3    0.0977277426798955
#>     Attrib V30    0.022841964236628515
#>     Attrib V31    -0.4660553286997782
#>     Attrib V32    0.08514864054618185
#>     Attrib V33    0.25865218519293154
#>     Attrib V34    -0.031175569908857205
#>     Attrib V35    -0.1317295599458446
#>     Attrib V36    -0.5016028203200428
#>     Attrib V37    -0.3442570178288634
#>     Attrib V38    0.00904124257514724
#>     Attrib V39    0.07483932566876458
#>     Attrib V4    0.16487374358087314
#>     Attrib V40    -0.10967650594011356
#>     Attrib V41    -0.062270925379168326
#>     Attrib V42    0.06516305633104029
#>     Attrib V43    0.09800570688146351
#>     Attrib V44    -0.020207466228653798
#>     Attrib V45    0.21076370912306444
#>     Attrib V46    0.2635868525886132
#>     Attrib V47    -0.012091247093084184
#>     Attrib V48    0.1086140406512905
#>     Attrib V49    0.09614900938592083
#>     Attrib V5    -0.008819477909363485
#>     Attrib V50    -0.33157460073544814
#>     Attrib V51    -0.01039417292688994
#>     Attrib V52    0.09634398870511862
#>     Attrib V53    0.24020386854467377
#>     Attrib V54    0.2558963595055648
#>     Attrib V55    0.03750434681074323
#>     Attrib V56    -0.04186638125585606
#>     Attrib V57    0.17095911645866574
#>     Attrib V58    0.30221603846146483
#>     Attrib V59    0.2210001484940054
#>     Attrib V6    -0.16061793758940243
#>     Attrib V60    0.07084834579324643
#>     Attrib V7    -0.04847541271045052
#>     Attrib V8    -0.11104787403698213
#>     Attrib V9    0.19115249056881
#> Sigmoid Node 17
#>     Inputs    Weights
#>     Threshold    -0.13337126568713167
#>     Attrib V1    0.026343909417499048
#>     Attrib V10    0.1619904601314177
#>     Attrib V11    0.04755222896849938
#>     Attrib V12    -0.0021435171228962936
#>     Attrib V13    -0.022094033407816228
#>     Attrib V14    0.06256901592970576
#>     Attrib V15    0.1128331053790365
#>     Attrib V16    0.08466025249502446
#>     Attrib V17    0.07864679232347695
#>     Attrib V18    0.09535640907571609
#>     Attrib V19    0.11900293098873894
#>     Attrib V2    0.11984401020923365
#>     Attrib V20    -0.021334879713662536
#>     Attrib V21    -0.042343357235004736
#>     Attrib V22    0.06438073158896897
#>     Attrib V23    -0.026714431732480372
#>     Attrib V24    -0.03552058563945135
#>     Attrib V25    -0.09200891556148301
#>     Attrib V26    -0.1721031931813991
#>     Attrib V27    -0.10157948066252845
#>     Attrib V28    -0.1524419388358074
#>     Attrib V29    -0.15454431224652435
#>     Attrib V3    0.09766464930509977
#>     Attrib V30    0.00633418819487573
#>     Attrib V31    0.22552328843437708
#>     Attrib V32    0.01762345964344482
#>     Attrib V33    0.035028414062845424
#>     Attrib V34    0.06011855885647849
#>     Attrib V35    0.189410501612365
#>     Attrib V36    0.23418491185865606
#>     Attrib V37    0.20878938132491665
#>     Attrib V38    0.12978968954314307
#>     Attrib V39    0.08193684085613863
#>     Attrib V4    0.05970469205051971
#>     Attrib V40    0.1761582393810834
#>     Attrib V41    0.2422605454439252
#>     Attrib V42    0.13254438478139868
#>     Attrib V43    0.15007658449440764
#>     Attrib V44    0.1260120512447617
#>     Attrib V45    0.038049159690672144
#>     Attrib V46    -0.021293514125907766
#>     Attrib V47    0.05438587968764652
#>     Attrib V48    0.050411671675052276
#>     Attrib V49    0.006435743548095622
#>     Attrib V5    0.1418060552603335
#>     Attrib V50    0.17501697098404184
#>     Attrib V51    0.06874460309947891
#>     Attrib V52    0.02970020848844371
#>     Attrib V53    0.023448576830898248
#>     Attrib V54    -0.02555159777249707
#>     Attrib V55    0.06036647336440583
#>     Attrib V56    0.16262638344932748
#>     Attrib V57    0.13797635071462572
#>     Attrib V58    0.027970642436727068
#>     Attrib V59    0.015509325296730768
#>     Attrib V6    0.22280068213106122
#>     Attrib V60    0.10402525560474776
#>     Attrib V7    0.08041248025310867
#>     Attrib V8    0.1807081982800458
#>     Attrib V9    0.06310369280803414
#> Sigmoid Node 18
#>     Inputs    Weights
#>     Threshold    -0.12217861243569847
#>     Attrib V1    -0.2957306195598753
#>     Attrib V10    0.24098730461591475
#>     Attrib V11    -0.14264621847928285
#>     Attrib V12    -0.16469978390972018
#>     Attrib V13    -0.04298401820480956
#>     Attrib V14    0.22344097725718326
#>     Attrib V15    0.07989737062882439
#>     Attrib V16    0.2502409355716904
#>     Attrib V17    0.08586698644915715
#>     Attrib V18    0.23453652979501086
#>     Attrib V19    0.1947493464825214
#>     Attrib V2    -0.01902932331405594
#>     Attrib V20    -0.028276065822247433
#>     Attrib V21    -0.06807703801546126
#>     Attrib V22    0.06429285829930924
#>     Attrib V23    -0.008931356231173753
#>     Attrib V24    -0.24239833340784409
#>     Attrib V25    -0.1981028765822363
#>     Attrib V26    -0.30603864914098905
#>     Attrib V27    -0.14801284789595132
#>     Attrib V28    -0.38138545668704465
#>     Attrib V29    -0.32494180565566044
#>     Attrib V3    0.10140242286444384
#>     Attrib V30    -0.1481560588006281
#>     Attrib V31    0.5991566490348923
#>     Attrib V32    0.1082049726899319
#>     Attrib V33    -0.09409849083697726
#>     Attrib V34    0.21368822373773683
#>     Attrib V35    0.2739244445165284
#>     Attrib V36    0.8541537276758523
#>     Attrib V37    0.6993345612088298
#>     Attrib V38    -0.01041143466516976
#>     Attrib V39    -0.12376179442064426
#>     Attrib V4    -0.026748972975672216
#>     Attrib V40    0.5045617778489258
#>     Attrib V41    0.5663002097281433
#>     Attrib V42    0.3623101502892697
#>     Attrib V43    0.13233705662145157
#>     Attrib V44    0.0360045040501251
#>     Attrib V45    -0.41220391534055845
#>     Attrib V46    -0.2979140083732121
#>     Attrib V47    0.12619713263101193
#>     Attrib V48    -0.18457552023726942
#>     Attrib V49    -0.11613553734719018
#>     Attrib V5    0.3051523890708219
#>     Attrib V50    0.4266206100755127
#>     Attrib V51    0.3598102836659999
#>     Attrib V52    0.2310248983781355
#>     Attrib V53    0.020203644082646036
#>     Attrib V54    -0.1859776508634676
#>     Attrib V55    -0.008228672433359693
#>     Attrib V56    0.18874710499310002
#>     Attrib V57    -0.020821261346009347
#>     Attrib V58    -0.056670014188334825
#>     Attrib V59    -0.06341179116811341
#>     Attrib V6    0.46794737257579005
#>     Attrib V60    0.02588154977995843
#>     Attrib V7    0.2197514343731971
#>     Attrib V8    0.4082312117149001
#>     Attrib V9    -0.07882866271804025
#> Sigmoid Node 19
#>     Inputs    Weights
#>     Threshold    0.35341321176954904
#>     Attrib V1    0.4991892049700793
#>     Attrib V10    -0.39677406125932974
#>     Attrib V11    0.15469347909691883
#>     Attrib V12    0.2579159761105022
#>     Attrib V13    0.04458425519836722
#>     Attrib V14    -0.2565580133024373
#>     Attrib V15    0.18858363731282132
#>     Attrib V16    -0.046544498434607874
#>     Attrib V17    0.31798089376263505
#>     Attrib V18    0.24504968952850312
#>     Attrib V19    -0.27734176193326754
#>     Attrib V2    0.2755840220453786
#>     Attrib V20    0.16627646983094216
#>     Attrib V21    0.4477712478582336
#>     Attrib V22    0.42504552142669594
#>     Attrib V23    0.14225141020136975
#>     Attrib V24    -0.09938667022651686
#>     Attrib V25    -0.46341329185470104
#>     Attrib V26    -0.4296292542012561
#>     Attrib V27    -0.7085141396385162
#>     Attrib V28    -0.3245108281273112
#>     Attrib V29    -0.023072018507980005
#>     Attrib V3    0.10495884418589213
#>     Attrib V30    0.10789758393318413
#>     Attrib V31    -0.8880344052319324
#>     Attrib V32    0.11700504703594451
#>     Attrib V33    0.6525137009039365
#>     Attrib V34    -0.10137564771944195
#>     Attrib V35    -0.2597190472007479
#>     Attrib V36    -0.9689478299642577
#>     Attrib V37    -0.7225807603868273
#>     Attrib V38    -0.013377730251152404
#>     Attrib V39    0.06066865536833143
#>     Attrib V4    0.2033273148998514
#>     Attrib V40    -0.1042651686569611
#>     Attrib V41    -0.08005121475463887
#>     Attrib V42    0.25344732477570514
#>     Attrib V43    0.2724817457249169
#>     Attrib V44    -0.02355589632282614
#>     Attrib V45    0.43996382297933073
#>     Attrib V46    0.5698420147927091
#>     Attrib V47    -0.016991570057218866
#>     Attrib V48    0.2087504976958172
#>     Attrib V49    0.2678505303859342
#>     Attrib V5    -0.13188831855062202
#>     Attrib V50    -0.8395717486506676
#>     Attrib V51    -0.10214376972585895
#>     Attrib V52    0.24628534200358718
#>     Attrib V53    0.3560992799892708
#>     Attrib V54    0.4845000011448975
#>     Attrib V55    -0.046406391357841636
#>     Attrib V56    -0.17643843395184014
#>     Attrib V57    0.16651179828487794
#>     Attrib V58    0.4886774919304618
#>     Attrib V59    0.3842954846814062
#>     Attrib V6    -0.37644382985028224
#>     Attrib V60    -0.05587631049830678
#>     Attrib V7    -0.026580494778646047
#>     Attrib V8    -0.09243129548376931
#>     Attrib V9    0.3011793017756139
#> Sigmoid Node 20
#>     Inputs    Weights
#>     Threshold    0.11544453019775286
#>     Attrib V1    0.6593846657170745
#>     Attrib V10    -0.1820678152261413
#>     Attrib V11    0.4637057788233347
#>     Attrib V12    0.4432044971817376
#>     Attrib V13    0.27946172480060727
#>     Attrib V14    -0.307835671579526
#>     Attrib V15    0.1391771854386275
#>     Attrib V16    -0.15568766538462223
#>     Attrib V17    0.37692417063097755
#>     Attrib V18    0.3912806820230057
#>     Attrib V19    -0.2279234933738619
#>     Attrib V2    0.14935677611553755
#>     Attrib V20    0.4510836737243658
#>     Attrib V21    0.817617705659018
#>     Attrib V22    1.0195702029436644
#>     Attrib V23    0.8238147362897059
#>     Attrib V24    0.2130134171458321
#>     Attrib V25    -0.23052994586221598
#>     Attrib V26    -0.14473248647798242
#>     Attrib V27    -0.6065505544946522
#>     Attrib V28    -0.20226776464602103
#>     Attrib V29    0.22979722588675017
#>     Attrib V3    0.10654856319534818
#>     Attrib V30    0.2700296192690876
#>     Attrib V31    -1.2959085733191664
#>     Attrib V32    -0.01839831573832795
#>     Attrib V33    0.6776359873899928
#>     Attrib V34    -0.17393439020036613
#>     Attrib V35    -0.1647240069876046
#>     Attrib V36    -0.7149387295001084
#>     Attrib V37    -0.49356569622430474
#>     Attrib V38    0.29069837423584904
#>     Attrib V39    0.15161699628279107
#>     Attrib V4    0.08082949568169875
#>     Attrib V40    -0.2946924510305306
#>     Attrib V41    -0.14598611581517562
#>     Attrib V42    0.3056675129299875
#>     Attrib V43    0.664095878043805
#>     Attrib V44    0.30827011154153156
#>     Attrib V45    0.6070075604365069
#>     Attrib V46    0.7414509877966134
#>     Attrib V47    0.04095437592771797
#>     Attrib V48    0.08964104204003133
#>     Attrib V49    0.20730436746323436
#>     Attrib V5    -0.2731190500215258
#>     Attrib V50    -0.8824487845251829
#>     Attrib V51    0.07412458450179508
#>     Attrib V52    0.15070753497872127
#>     Attrib V53    0.3478054409883233
#>     Attrib V54    0.5592067681196481
#>     Attrib V55    -0.24159038690871318
#>     Attrib V56    -0.104928332847551
#>     Attrib V57    -0.0018782321781187202
#>     Attrib V58    0.5725055444377057
#>     Attrib V59    0.44002687199677487
#>     Attrib V6    -0.5551474646704678
#>     Attrib V60    -0.057795573434451054
#>     Attrib V7    -0.037253455704887965
#>     Attrib V8    -0.15003145811522745
#>     Attrib V9    0.6010688954128887
#> Sigmoid Node 21
#>     Inputs    Weights
#>     Threshold    -0.10506287304905218
#>     Attrib V1    -0.16315254593767511
#>     Attrib V10    -0.828410495095238
#>     Attrib V11    -1.3759477020804234
#>     Attrib V12    -1.1993618596930704
#>     Attrib V13    -0.6405134412736025
#>     Attrib V14    0.9645261748224728
#>     Attrib V15    1.0513998215292215
#>     Attrib V16    0.5908013673004402
#>     Attrib V17    -0.45498305618938306
#>     Attrib V18    -0.553118432896465
#>     Attrib V19    -0.06461890810846425
#>     Attrib V2    0.23840678748985863
#>     Attrib V20    0.37218214320714194
#>     Attrib V21    -0.13143119153077124
#>     Attrib V22    -0.5932036843343447
#>     Attrib V23    -1.0655330007592114
#>     Attrib V24    -0.5619591587287095
#>     Attrib V25    -0.010662275100925232
#>     Attrib V26    -0.9702901874247422
#>     Attrib V27    -0.7209799759480128
#>     Attrib V28    -1.1383210651897882
#>     Attrib V29    -0.7101797604315015
#>     Attrib V3    0.3761614259013093
#>     Attrib V30    -0.2675019923362088
#>     Attrib V31    1.2456347088427773
#>     Attrib V32    -0.4042929282916191
#>     Attrib V33    -0.2727021212368878
#>     Attrib V34    0.117531641724623
#>     Attrib V35    -0.36990007577370665
#>     Attrib V36    1.1785215097816784
#>     Attrib V37    0.7860714239780147
#>     Attrib V38    0.09407635067145925
#>     Attrib V39    -0.09737569174354867
#>     Attrib V4    -0.6020932453643956
#>     Attrib V40    0.3383910796679171
#>     Attrib V41    -0.7250841956807089
#>     Attrib V42    -0.06584005920122406
#>     Attrib V43    -0.43608847003950413
#>     Attrib V44    -0.552538123781298
#>     Attrib V45    -0.9848468393461138
#>     Attrib V46    -1.3498632937071096
#>     Attrib V47    -0.5864463075507196
#>     Attrib V48    -0.6364452961369711
#>     Attrib V49    -0.9038860737118042
#>     Attrib V5    -0.04216904813641317
#>     Attrib V50    0.9309253426643195
#>     Attrib V51    -1.4097953978222912
#>     Attrib V52    -0.5246577878012119
#>     Attrib V53    0.07710330195840835
#>     Attrib V54    -0.03521656082060928
#>     Attrib V55    0.45646389395685705
#>     Attrib V56    0.8909001963204262
#>     Attrib V57    0.48098394566716507
#>     Attrib V58    -0.5784336861930433
#>     Attrib V59    0.572419691284761
#>     Attrib V6    0.3150691288325817
#>     Attrib V60    0.22549012382410144
#>     Attrib V7    0.6491049830438244
#>     Attrib V8    0.1213625384203557
#>     Attrib V9    -1.4665161188088085
#> Sigmoid Node 22
#>     Inputs    Weights
#>     Threshold    0.21730503525383435
#>     Attrib V1    0.5317074010273115
#>     Attrib V10    -0.3624518054272165
#>     Attrib V11    0.027599484032725784
#>     Attrib V12    0.017826737765561415
#>     Attrib V13    -0.07650384082477037
#>     Attrib V14    -0.11416736529422333
#>     Attrib V15    0.2053740776402992
#>     Attrib V16    0.0834361556035507
#>     Attrib V17    0.2214892912976185
#>     Attrib V18    0.14471900218091924
#>     Attrib V19    -0.3033332026649873
#>     Attrib V2    0.2778358922024473
#>     Attrib V20    0.19742896021507284
#>     Attrib V21    0.4231291020605919
#>     Attrib V22    0.2681467753924767
#>     Attrib V23    -0.03948025610178073
#>     Attrib V24    -0.174627239183134
#>     Attrib V25    -0.5367236938043519
#>     Attrib V26    -0.5345335490416556
#>     Attrib V27    -0.7357275888071996
#>     Attrib V28    -0.472341460493162
#>     Attrib V29    -0.07507787079635522
#>     Attrib V3    0.12227929066957706
#>     Attrib V30    0.026242868291282584
#>     Attrib V31    -0.6748786991711522
#>     Attrib V32    0.0764071598278743
#>     Attrib V33    0.47481001269304446
#>     Attrib V34    -0.10604324605273659
#>     Attrib V35    -0.32061427162626666
#>     Attrib V36    -0.7755955821227586
#>     Attrib V37    -0.5400930248424646
#>     Attrib V38    -0.018934455742625162
#>     Attrib V39    0.051971296137102864
#>     Attrib V4    0.18120817744931927
#>     Attrib V40    -0.07887976893268096
#>     Attrib V41    -0.18117231323055977
#>     Attrib V42    0.1432937188747855
#>     Attrib V43    0.245069542025788
#>     Attrib V44    -0.04666590801637648
#>     Attrib V45    0.17977058962352313
#>     Attrib V46    0.3717672458938118
#>     Attrib V47    -0.08834105663820102
#>     Attrib V48    0.15913666047878308
#>     Attrib V49    0.1331701241082067
#>     Attrib V5    -0.03659426288249976
#>     Attrib V50    -0.5806687232916763
#>     Attrib V51    -0.1584552728688032
#>     Attrib V52    0.13653712747152252
#>     Attrib V53    0.26803409254562716
#>     Attrib V54    0.48346793843329944
#>     Attrib V55    0.07677602698047768
#>     Attrib V56    -0.0168397672106038
#>     Attrib V57    0.2514078607333929
#>     Attrib V58    0.4500161285604942
#>     Attrib V59    0.4359056178005863
#>     Attrib V6    -0.26980140200611596
#>     Attrib V60    0.07577860094136485
#>     Attrib V7    0.012751011656125258
#>     Attrib V8    -0.10799484908120727
#>     Attrib V9    0.16427052772513032
#> Sigmoid Node 23
#>     Inputs    Weights
#>     Threshold    0.17916406891525008
#>     Attrib V1    0.6037267973380465
#>     Attrib V10    -0.49865208632695496
#>     Attrib V11    0.08480839141471426
#>     Attrib V12    0.09727231871670998
#>     Attrib V13    0.03386942221039489
#>     Attrib V14    -0.07761428361501102
#>     Attrib V15    0.3164815453012603
#>     Attrib V16    0.018362224061952228
#>     Attrib V17    0.33050517382616834
#>     Attrib V18    0.27182648047816155
#>     Attrib V19    -0.24064273442112524
#>     Attrib V2    0.2441511168382491
#>     Attrib V20    0.3008111621267126
#>     Attrib V21    0.5516031891074301
#>     Attrib V22    0.5182160334015901
#>     Attrib V23    0.24813524739138418
#>     Attrib V24    -0.10449723948876202
#>     Attrib V25    -0.4642731447817944
#>     Attrib V26    -0.5030858758203134
#>     Attrib V27    -0.8745704629347465
#>     Attrib V28    -0.5560212340530531
#>     Attrib V29    -0.14900611884601642
#>     Attrib V3    0.230184154061033
#>     Attrib V30    -0.00226961069819921
#>     Attrib V31    -0.9644009155290058
#>     Attrib V32    -0.026515567473081283
#>     Attrib V33    0.5993625410242928
#>     Attrib V34    -0.12884418231731473
#>     Attrib V35    -0.2998010337659406
#>     Attrib V36    -0.7910889602414429
#>     Attrib V37    -0.5754010786902338
#>     Attrib V38    0.02901850157636062
#>     Attrib V39    0.10060066816060724
#>     Attrib V4    0.16099210497618846
#>     Attrib V40    -0.1691982759969232
#>     Attrib V41    -0.18899905125969452
#>     Attrib V42    0.2640684465304119
#>     Attrib V43    0.39365266848644076
#>     Attrib V44    0.024566349652525
#>     Attrib V45    0.34059014560868767
#>     Attrib V46    0.4404931768703877
#>     Attrib V47    -0.016203635502034224
#>     Attrib V48    0.03286686046600849
#>     Attrib V49    0.11625516779859951
#>     Attrib V5    -0.1228230298429222
#>     Attrib V50    -0.6558748769741042
#>     Attrib V51    -0.2580049992230469
#>     Attrib V52    0.1410016451672601
#>     Attrib V53    0.4778638932818306
#>     Attrib V54    0.5720503869584803
#>     Attrib V55    0.02053019959014693
#>     Attrib V56    0.029043834997089887
#>     Attrib V57    0.257001728574592
#>     Attrib V58    0.5199513665118553
#>     Attrib V59    0.5938239719121013
#>     Attrib V6    -0.3195197445741745
#>     Attrib V60    0.041053224970863916
#>     Attrib V7    0.07740980312149554
#>     Attrib V8    -0.034733841076326766
#>     Attrib V9    0.19866312291609234
#> Sigmoid Node 24
#>     Inputs    Weights
#>     Threshold    -0.13847726249871328
#>     Attrib V1    -0.016621146557632277
#>     Attrib V10    0.10372845391887354
#>     Attrib V11    0.006292540314600644
#>     Attrib V12    0.02958195818594811
#>     Attrib V13    -0.008438209344080284
#>     Attrib V14    0.08405698422677899
#>     Attrib V15    0.09512366964892992
#>     Attrib V16    0.085637381058302
#>     Attrib V17    0.14052104398112933
#>     Attrib V18    0.10223016317289754
#>     Attrib V19    0.11236853763376813
#>     Attrib V2    0.03986315384982422
#>     Attrib V20    3.065016071866646E-5
#>     Attrib V21    -0.03305726328800454
#>     Attrib V22    -0.013427211026896878
#>     Attrib V23    0.012391948979939641
#>     Attrib V24    -0.11474756865382899
#>     Attrib V25    -0.09914697049206639
#>     Attrib V26    -0.1374850595738252
#>     Attrib V27    -0.14626167105220575
#>     Attrib V28    -0.1486527561896889
#>     Attrib V29    -0.14456584781565918
#>     Attrib V3    0.07976906288653135
#>     Attrib V30    -0.03783835235498069
#>     Attrib V31    0.17233755189539843
#>     Attrib V32    0.08890038488704491
#>     Attrib V33    -0.04910806982748762
#>     Attrib V34    0.08689440460288718
#>     Attrib V35    0.14783485279565758
#>     Attrib V36    0.3226684765476842
#>     Attrib V37    0.24349434553119312
#>     Attrib V38    0.08309550534960368
#>     Attrib V39    0.027195757727602556
#>     Attrib V4    0.08232834682897937
#>     Attrib V40    0.24427652920764859
#>     Attrib V41    0.2636236874076733
#>     Attrib V42    0.1242278646474951
#>     Attrib V43    0.14762006890520002
#>     Attrib V44    0.07204805851128077
#>     Attrib V45    -0.05893283720157061
#>     Attrib V46    0.004003158124641508
#>     Attrib V47    0.14142660176054903
#>     Attrib V48    0.01638687267827127
#>     Attrib V49    0.011066536571949809
#>     Attrib V5    0.10015666518006201
#>     Attrib V50    0.23228600823634799
#>     Attrib V51    0.12547444658960613
#>     Attrib V52    0.13676501188555573
#>     Attrib V53    0.013418968169859633
#>     Attrib V54    -0.03362493003466573
#>     Attrib V55    0.032723669232901806
#>     Attrib V56    0.171026904924793
#>     Attrib V57    0.12607711315961367
#>     Attrib V58    0.059164235926695924
#>     Attrib V59    0.039335914669662256
#>     Attrib V6    0.2386668835964705
#>     Attrib V60    0.05334014093992263
#>     Attrib V7    0.07839587392525132
#>     Attrib V8    0.16069923580518575
#>     Attrib V9    0.09284275592115246
#> Sigmoid Node 25
#>     Inputs    Weights
#>     Threshold    0.20681877581071084
#>     Attrib V1    0.1108765799562717
#>     Attrib V10    0.7790137643140537
#>     Attrib V11    1.579046734140311
#>     Attrib V12    1.8017846339630206
#>     Attrib V13    0.8036743730980587
#>     Attrib V14    -1.2795500480913438
#>     Attrib V15    -1.5709310998367927
#>     Attrib V16    -0.9064395086593477
#>     Attrib V17    0.5749855987930363
#>     Attrib V18    0.7131141565413565
#>     Attrib V19    0.22694075656276808
#>     Attrib V2    -0.18875670719814902
#>     Attrib V20    -0.6074345064281876
#>     Attrib V21    -0.31107226071187044
#>     Attrib V22    0.20003181378824472
#>     Attrib V23    1.2058921543170134
#>     Attrib V24    1.1540034911905415
#>     Attrib V25    0.6497187971295244
#>     Attrib V26    1.451186855923106
#>     Attrib V27    1.002053433191186
#>     Attrib V28    1.1695994286210374
#>     Attrib V29    0.4372385876082535
#>     Attrib V3    -0.21305844120903464
#>     Attrib V30    0.15609010299094397
#>     Attrib V31    -1.019969943540499
#>     Attrib V32    0.4100974610510744
#>     Attrib V33    -0.10316961911349883
#>     Attrib V34    0.022964338569202457
#>     Attrib V35    0.8483571233585252
#>     Attrib V36    -1.2735247503431264
#>     Attrib V37    -0.822030812343309
#>     Attrib V38    -0.13504075102420754
#>     Attrib V39    0.26482866913677716
#>     Attrib V4    0.7427681890962936
#>     Attrib V40    -0.17771795549526115
#>     Attrib V41    1.135934816740246
#>     Attrib V42    -0.3818698462334501
#>     Attrib V43    0.15451276580012432
#>     Attrib V44    0.5447396899735311
#>     Attrib V45    1.0499570522676707
#>     Attrib V46    1.2452522123007141
#>     Attrib V47    0.6075318777975938
#>     Attrib V48    0.8999157113423125
#>     Attrib V49    1.1005644442296327
#>     Attrib V5    0.17361921190657928
#>     Attrib V50    -0.9027534305247544
#>     Attrib V51    1.7324974942260851
#>     Attrib V52    0.7285613065753836
#>     Attrib V53    0.12436689972176325
#>     Attrib V54    0.17027265309341072
#>     Attrib V55    -0.39176055923558667
#>     Attrib V56    -0.6160883788269687
#>     Attrib V57    -0.31317828254854113
#>     Attrib V58    0.4671887431476984
#>     Attrib V59    -0.4178526464817383
#>     Attrib V6    -0.07319641660940021
#>     Attrib V60    -0.16064522148370267
#>     Attrib V7    -0.7434613016971475
#>     Attrib V8    -0.6390472404211559
#>     Attrib V9    1.4644479659834382
#> Sigmoid Node 26
#>     Inputs    Weights
#>     Threshold    -0.18554075464898964
#>     Attrib V1    -0.05896544477754096
#>     Attrib V10    0.11978536900717195
#>     Attrib V11    -0.047119836381802095
#>     Attrib V12    0.01229808998519538
#>     Attrib V13    -0.005636060168327231
#>     Attrib V14    0.14961777916711383
#>     Attrib V15    0.042803122724356976
#>     Attrib V16    0.10913072471562146
#>     Attrib V17    0.11790296075915462
#>     Attrib V18    0.08975615094103838
#>     Attrib V19    0.18131522295139615
#>     Attrib V2    0.05674733526134846
#>     Attrib V20    -0.007162752520420072
#>     Attrib V21    -0.03251863558375203
#>     Attrib V22    0.01940960078166153
#>     Attrib V23    -0.013619760215681174
#>     Attrib V24    -0.1079451511432652
#>     Attrib V25    -0.08846242552359965
#>     Attrib V26    -0.20277693416366294
#>     Attrib V27    -0.09390124524750713
#>     Attrib V28    -0.1686924624809027
#>     Attrib V29    -0.14074678884161584
#>     Attrib V3    0.05124800847347884
#>     Attrib V30    -0.0412733715727726
#>     Attrib V31    0.24405563896989949
#>     Attrib V32    0.03818242486577388
#>     Attrib V33    0.0018808691193787767
#>     Attrib V34    0.08119739383214997
#>     Attrib V35    0.2059934168511751
#>     Attrib V36    0.38994892041540474
#>     Attrib V37    0.3612806155651537
#>     Attrib V38    0.038253258420281176
#>     Attrib V39    0.022950098056899994
#>     Attrib V4    0.06459286618504997
#>     Attrib V40    0.2585430147970352
#>     Attrib V41    0.2807569409403116
#>     Attrib V42    0.2053954751523707
#>     Attrib V43    0.11859099114079504
#>     Attrib V44    0.08363628723722291
#>     Attrib V45    -0.07735464760593946
#>     Attrib V46    -0.07892493402840389
#>     Attrib V47    0.07551101471151933
#>     Attrib V48    0.02808560893873635
#>     Attrib V49    -9.487523872212845E-4
#>     Attrib V5    0.11935131300835061
#>     Attrib V50    0.24612194135199308
#>     Attrib V51    0.10056753673375712
#>     Attrib V52    0.07066978319714247
#>     Attrib V53    0.019938408093129044
#>     Attrib V54    -0.05145145944654755
#>     Attrib V55    0.011362501811936671
#>     Attrib V56    0.1648338643144098
#>     Attrib V57    0.09801288327635091
#>     Attrib V58    0.04253728246921007
#>     Attrib V59    0.03915476554384498
#>     Attrib V6    0.2967568910183279
#>     Attrib V60    0.11665378316670068
#>     Attrib V7    0.10261500159280118
#>     Attrib V8    0.2053792341452159
#>     Attrib V9    -0.0026972572575991783
#> Sigmoid Node 27
#>     Inputs    Weights
#>     Threshold    0.3901844537043805
#>     Attrib V1    0.6569676666246081
#>     Attrib V10    -0.37527230311143756
#>     Attrib V11    0.23200423891846064
#>     Attrib V12    0.20646900472538735
#>     Attrib V13    0.04892524002573558
#>     Attrib V14    -0.3269767311126662
#>     Attrib V15    0.241774568118294
#>     Attrib V16    -0.0026781486817589106
#>     Attrib V17    0.31062974011209565
#>     Attrib V18    0.32348577640436726
#>     Attrib V19    -0.36760594775873423
#>     Attrib V2    0.29841573273254157
#>     Attrib V20    0.21217926658522768
#>     Attrib V21    0.6307312706365781
#>     Attrib V22    0.5975903695970755
#>     Attrib V23    0.2392409906960881
#>     Attrib V24    -0.10099299290952225
#>     Attrib V25    -0.5684449003749824
#>     Attrib V26    -0.4721785686856361
#>     Attrib V27    -0.8955108255623493
#>     Attrib V28    -0.5113033388915574
#>     Attrib V29    -0.06600763335470876
#>     Attrib V3    0.1190174387962301
#>     Attrib V30    0.08843885640551787
#>     Attrib V31    -1.0818660739025898
#>     Attrib V32    0.13610023763195905
#>     Attrib V33    0.7292322427695401
#>     Attrib V34    -0.09773096271728549
#>     Attrib V35    -0.3792979969359603
#>     Attrib V36    -1.0812743752319778
#>     Attrib V37    -0.796098086558982
#>     Attrib V38    0.009700436029385607
#>     Attrib V39    0.10259857840172681
#>     Attrib V4    0.11376073646214999
#>     Attrib V40    -0.20076094380878895
#>     Attrib V41    -0.1292582054162224
#>     Attrib V42    0.3271376278213472
#>     Attrib V43    0.39360901530379194
#>     Attrib V44    0.08450464979785244
#>     Attrib V45    0.49504312894858765
#>     Attrib V46    0.5820684092536721
#>     Attrib V47    -0.029198171255149237
#>     Attrib V48    0.2253835500575198
#>     Attrib V49    0.17042381277160149
#>     Attrib V5    -0.21784326216508737
#>     Attrib V50    -0.865175204187699
#>     Attrib V51    -0.1061558633723098
#>     Attrib V52    0.19928591594444423
#>     Attrib V53    0.354996332427622
#>     Attrib V54    0.6080142926067952
#>     Attrib V55    -0.020502065155502205
#>     Attrib V56    -0.16447586357901964
#>     Attrib V57    0.21892947614829233
#>     Attrib V58    0.5704458242722031
#>     Attrib V59    0.4905967771619973
#>     Attrib V6    -0.41530589556102077
#>     Attrib V60    -0.06952494605203385
#>     Attrib V7    -0.05619713136783809
#>     Attrib V8    0.0018128888349569577
#>     Attrib V9    0.3876721727972021
#> Sigmoid Node 28
#>     Inputs    Weights
#>     Threshold    -0.07058768046126963
#>     Attrib V1    0.16378717720203773
#>     Attrib V10    -1.0776781866884135
#>     Attrib V11    -1.8561531313629032
#>     Attrib V12    -1.9359557212779959
#>     Attrib V13    -1.0301086243065212
#>     Attrib V14    1.332612343799127
#>     Attrib V15    1.8719135850269273
#>     Attrib V16    1.0409928815724527
#>     Attrib V17    -0.6895179316439842
#>     Attrib V18    -0.860568692821568
#>     Attrib V19    -0.6865581498937215
#>     Attrib V2    0.43180560400102935
#>     Attrib V20    0.5056850970453443
#>     Attrib V21    0.15502481368334292
#>     Attrib V22    -0.4411942060714579
#>     Attrib V23    -1.7463311320777193
#>     Attrib V24    -1.4854746900882008
#>     Attrib V25    -0.6182250332901278
#>     Attrib V26    -1.4650030089320731
#>     Attrib V27    -1.0784169133280637
#>     Attrib V28    -1.5090601693393502
#>     Attrib V29    -0.7821884829129535
#>     Attrib V3    0.46879237234514826
#>     Attrib V30    -0.18695760614604126
#>     Attrib V31    1.260406637162069
#>     Attrib V32    -0.2922554820085226
#>     Attrib V33    0.16185425282130697
#>     Attrib V34    0.037400187118208285
#>     Attrib V35    -0.7167977493652691
#>     Attrib V36    1.7703229406119032
#>     Attrib V37    0.9650189955647689
#>     Attrib V38    0.16781144578804494
#>     Attrib V39    -0.385169407912138
#>     Attrib V4    -0.8566696883401984
#>     Attrib V40    0.030826886742094262
#>     Attrib V41    -1.5005703953441454
#>     Attrib V42    0.2476591596504524
#>     Attrib V43    -0.39678848196646815
#>     Attrib V44    -0.7892161047746958
#>     Attrib V45    -1.1778315552794574
#>     Attrib V46    -1.7193791209800322
#>     Attrib V47    -0.8988649674278819
#>     Attrib V48    -1.0659504004625995
#>     Attrib V49    -1.4335834880075746
#>     Attrib V5    -0.2731954879931123
#>     Attrib V50    1.0405196433440145
#>     Attrib V51    -2.243302196841076
#>     Attrib V52    -0.8120211793069231
#>     Attrib V53    -0.09129175402834072
#>     Attrib V54    -0.056658982072293834
#>     Attrib V55    0.4834851377496877
#>     Attrib V56    0.9247013971139011
#>     Attrib V57    0.4824971520487451
#>     Attrib V58    -0.6380003525659342
#>     Attrib V59    0.860937474745186
#>     Attrib V6    0.07927413716396733
#>     Attrib V60    0.22500627818730048
#>     Attrib V7    0.8067463247044864
#>     Attrib V8    0.6179680276708043
#>     Attrib V9    -1.7570764732769855
#> Sigmoid Node 29
#>     Inputs    Weights
#>     Threshold    0.06256158714672536
#>     Attrib V1    0.21906255979347394
#>     Attrib V10    -0.13999707594867988
#>     Attrib V11    0.1922019643458116
#>     Attrib V12    0.204096694466981
#>     Attrib V13    0.04578842547706331
#>     Attrib V14    -0.105503444590543
#>     Attrib V15    -0.019385514930212802
#>     Attrib V16    -0.1100356591538047
#>     Attrib V17    0.09757871401047222
#>     Attrib V18    0.08477979245415564
#>     Attrib V19    -0.20109349926496964
#>     Attrib V2    0.08691185286351318
#>     Attrib V20    0.046916344552414765
#>     Attrib V21    0.16434862837251343
#>     Attrib V22    0.1274174676627262
#>     Attrib V23    0.00416579795601414
#>     Attrib V24    0.016978147811048058
#>     Attrib V25    -0.10626760864240135
#>     Attrib V26    -0.11137763541579866
#>     Attrib V27    -0.178756002000909
#>     Attrib V28    -0.022998044527417293
#>     Attrib V29    0.09112624678604796
#>     Attrib V3    0.08416959115041618
#>     Attrib V30    0.03191402333435246
#>     Attrib V31    -0.39720530070372284
#>     Attrib V32    0.08100597990810919
#>     Attrib V33    0.23893536854462338
#>     Attrib V34    -0.019637169306564818
#>     Attrib V35    -8.324856292963252E-4
#>     Attrib V36    -0.37098101239969117
#>     Attrib V37    -0.21558454269962082
#>     Attrib V38    0.06974185947552473
#>     Attrib V39    0.09860327940361356
#>     Attrib V4    0.13062441670262714
#>     Attrib V40    -0.1100215124318084
#>     Attrib V41    -0.05212157900766088
#>     Attrib V42    -0.05103494810388832
#>     Attrib V43    0.1406376889961212
#>     Attrib V44    0.017123686763987515
#>     Attrib V45    0.28489962371068284
#>     Attrib V46    0.2657359604125521
#>     Attrib V47    0.019030345106178577
#>     Attrib V48    0.11036721536587303
#>     Attrib V49    0.09791824245129936
#>     Attrib V5    -0.06354123960097365
#>     Attrib V50    -0.3189728049351254
#>     Attrib V51    0.009126041546974177
#>     Attrib V52    0.1101298302252635
#>     Attrib V53    0.1277797626050693
#>     Attrib V54    0.2261810089994017
#>     Attrib V55    0.06812573699954615
#>     Attrib V56    -0.05829497967402576
#>     Attrib V57    0.12250817470956266
#>     Attrib V58    0.18944169728793708
#>     Attrib V59    0.1599780630217898
#>     Attrib V6    -0.15643106670113147
#>     Attrib V60    0.05689136281778801
#>     Attrib V7    -0.09793729202130279
#>     Attrib V8    -0.09411357663719364
#>     Attrib V9    0.20103597888452265
#> Sigmoid Node 30
#>     Inputs    Weights
#>     Threshold    -0.11334749265583688
#>     Attrib V1    -0.12859837108879718
#>     Attrib V10    0.22476001082267402
#>     Attrib V11    -0.0197076674761112
#>     Attrib V12    -0.0010107688076912247
#>     Attrib V13    0.044857342724808465
#>     Attrib V14    0.1431096522939616
#>     Attrib V15    0.10502233787438954
#>     Attrib V16    0.2068829455175803
#>     Attrib V17    0.20469265243801193
#>     Attrib V18    0.18550942841195842
#>     Attrib V19    0.15178015546936643
#>     Attrib V2    0.02794143898276261
#>     Attrib V20    -0.06917408315374837
#>     Attrib V21    -0.04293372059983142
#>     Attrib V22    0.05775755338196069
#>     Attrib V23    -0.008389341138400525
#>     Attrib V24    -0.16761154702144487
#>     Attrib V25    -0.10101774045640402
#>     Attrib V26    -0.19885562233009255
#>     Attrib V27    -0.15073555707010836
#>     Attrib V28    -0.2580597713747884
#>     Attrib V29    -0.25524756485490496
#>     Attrib V3    0.043025168426582064
#>     Attrib V30    -0.02797062534576203
#>     Attrib V31    0.4218634194220682
#>     Attrib V32    0.045466416504929816
#>     Attrib V33    -0.07981969709025338
#>     Attrib V34    0.10850881748216945
#>     Attrib V35    0.23763893699185906
#>     Attrib V36    0.505914273133848
#>     Attrib V37    0.5220171147744853
#>     Attrib V38    0.02572043735098328
#>     Attrib V39    0.015334807118475267
#>     Attrib V4    0.047493150340609615
#>     Attrib V40    0.38654260825249676
#>     Attrib V41    0.44776719219070404
#>     Attrib V42    0.31899416797148616
#>     Attrib V43    0.10447569434955056
#>     Attrib V44    0.02055496478360497
#>     Attrib V45    -0.1472660099985082
#>     Attrib V46    -0.1114887870211543
#>     Attrib V47    0.08929135657596121
#>     Attrib V48    -0.02665387747916544
#>     Attrib V49    -0.059412714521501084
#>     Attrib V5    0.15811864827745498
#>     Attrib V50    0.25889692391665076
#>     Attrib V51    0.1745496860410035
#>     Attrib V52    0.14332723206923295
#>     Attrib V53    0.0059348045138515665
#>     Attrib V54    -0.10071066614729775
#>     Attrib V55    -0.03749971244304141
#>     Attrib V56    0.18030529414939708
#>     Attrib V57    0.03129690994069138
#>     Attrib V58    0.024973693412220815
#>     Attrib V59    0.01883202941799647
#>     Attrib V6    0.3481377091791183
#>     Attrib V60    0.041004364508132586
#>     Attrib V7    0.10331028410775785
#>     Attrib V8    0.23907862902997043
#>     Attrib V9    -0.02112184405260507
#> Sigmoid Node 31
#>     Inputs    Weights
#>     Threshold    0.13377331427964512
#>     Attrib V1    0.656893262694434
#>     Attrib V10    -0.5433377057372087
#>     Attrib V11    0.028806217267878707
#>     Attrib V12    -0.06296912221032408
#>     Attrib V13    0.018229336524888316
#>     Attrib V14    0.0025839590388571382
#>     Attrib V15    0.4563248402253108
#>     Attrib V16    0.10855332958169031
#>     Attrib V17    0.30187088377181354
#>     Attrib V18    0.24937119279921902
#>     Attrib V19    -0.302499975498041
#>     Attrib V2    0.38853536226871255
#>     Attrib V20    0.4173095731285776
#>     Attrib V21    0.612129703699881
#>     Attrib V22    0.5634839999495963
#>     Attrib V23    0.20282240661987064
#>     Attrib V24    -0.11510560774652517
#>     Attrib V25    -0.5833223551309172
#>     Attrib V26    -0.6451133104708051
#>     Attrib V27    -1.0417984209080438
#>     Attrib V28    -0.6962468394810062
#>     Attrib V29    -0.2002585348324309
#>     Attrib V3    0.21561982470222543
#>     Attrib V30    -0.046217106073971594
#>     Attrib V31    -0.9835102421095593
#>     Attrib V32    -0.06579521859896527
#>     Attrib V33    0.6889857820940017
#>     Attrib V34    -0.08069196441666913
#>     Attrib V35    -0.35781616202144956
#>     Attrib V36    -0.8567104792935359
#>     Attrib V37    -0.6298625844869054
#>     Attrib V38    0.0702545364038466
#>     Attrib V39    0.09336350629086568
#>     Attrib V4    0.11029640431579861
#>     Attrib V40    -0.13385550096811005
#>     Attrib V41    -0.26847783678511405
#>     Attrib V42    0.3125927810032697
#>     Attrib V43    0.41307420752005125
#>     Attrib V44    0.05202474995199559
#>     Attrib V45    0.29185642543557927
#>     Attrib V46    0.44304743986335393
#>     Attrib V47    -0.07895689146393177
#>     Attrib V48    0.04346416592857987
#>     Attrib V49    0.08122709712622087
#>     Attrib V5    -0.15304695486732736
#>     Attrib V50    -0.679488231272804
#>     Attrib V51    -0.3673822494203296
#>     Attrib V52    0.06852986810719985
#>     Attrib V53    0.5182412171915803
#>     Attrib V54    0.6771408443983253
#>     Attrib V55    0.09766429520576587
#>     Attrib V56    -0.013229685694134661
#>     Attrib V57    0.32137223371590734
#>     Attrib V58    0.5435541037578817
#>     Attrib V59    0.6127044121108366
#>     Attrib V6    -0.3414509099902647
#>     Attrib V60    0.0783921454311624
#>     Attrib V7    0.12015388161441733
#>     Attrib V8    0.04845646229553112
#>     Attrib V9    0.20988112195129796
#> Sigmoid Node 32
#>     Inputs    Weights
#>     Threshold    0.04632701433838193
#>     Attrib V1    0.30857594869928223
#>     Attrib V10    -0.19379647432497757
#>     Attrib V11    0.11316952889384208
#>     Attrib V12    0.12378967116610642
#>     Attrib V13    0.010495886047001433
#>     Attrib V14    -0.06846694110669677
#>     Attrib V15    0.04142355675776755
#>     Attrib V16    -0.03146730828080508
#>     Attrib V17    0.10140525770735324
#>     Attrib V18    0.1631038568190747
#>     Attrib V19    -0.18362937986635547
#>     Attrib V2    0.09886784703003185
#>     Attrib V20    0.07740252953684076
#>     Attrib V21    0.21309490836659223
#>     Attrib V22    0.12437378680767656
#>     Attrib V23    0.07034938403264246
#>     Attrib V24    -0.05666023248176315
#>     Attrib V25    -0.2553272918129961
#>     Attrib V26    -0.15384440487287804
#>     Attrib V27    -0.23286110344139152
#>     Attrib V28    -0.03058702780334764
#>     Attrib V29    0.044650035465718066
#>     Attrib V3    0.1078601836537865
#>     Attrib V30    0.08694353499711917
#>     Attrib V31    -0.4963928065883003
#>     Attrib V32    0.008965987828962841
#>     Attrib V33    0.2550012273124688
#>     Attrib V34    -0.05307424857188124
#>     Attrib V35    -0.06049561190921438
#>     Attrib V36    -0.31995590281057673
#>     Attrib V37    -0.23984850198946733
#>     Attrib V38    0.04128700573831021
#>     Attrib V39    0.10069362029766456
#>     Attrib V4    0.14003294339289746
#>     Attrib V40    -0.131710455398765
#>     Attrib V41    -0.1163539076381609
#>     Attrib V42    0.04246818799750739
#>     Attrib V43    0.08323265187062279
#>     Attrib V44    0.08074524150475845
#>     Attrib V45    0.2632193325441841
#>     Attrib V46    0.25512857844557757
#>     Attrib V47    -0.03001482560052502
#>     Attrib V48    0.046503556051655064
#>     Attrib V49    0.14651735041052183
#>     Attrib V5    -0.009551680506083052
#>     Attrib V50    -0.35664758684730813
#>     Attrib V51    -0.047119016557958776
#>     Attrib V52    0.08968984796795076
#>     Attrib V53    0.18481732747308505
#>     Attrib V54    0.20097437069661375
#>     Attrib V55    -0.01355094266794296
#>     Attrib V56    -0.06881292960361332
#>     Attrib V57    0.11392348508148277
#>     Attrib V58    0.2844495634292293
#>     Attrib V59    0.21554194450024175
#>     Attrib V6    -0.15502224026717862
#>     Attrib V60    0.05431475331926576
#>     Attrib V7    -0.06083761559127036
#>     Attrib V8    -0.05931891238960962
#>     Attrib V9    0.20326112713636812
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
#> 0.08695652 
```
