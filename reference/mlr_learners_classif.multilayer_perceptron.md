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
#>     Threshold    -0.4121974293924634
#>     Node 2    1.769313560107361
#>     Node 3    1.597238872717956
#>     Node 4    0.4665591625503477
#>     Node 5    -1.3614477541310943
#>     Node 6    1.6457543755703568
#>     Node 7    3.480577321794215
#>     Node 8    1.0203951808698604
#>     Node 9    2.365092675616094
#>     Node 10    -0.9251096597764459
#>     Node 11    0.9841042549303651
#>     Node 12    1.6493779963462725
#>     Node 13    0.6736793023797913
#>     Node 14    1.667377046488213
#>     Node 15    -2.9818309262978215
#>     Node 16    -0.9785267427291827
#>     Node 17    -0.07597826002842145
#>     Node 18    0.04092981850467773
#>     Node 19    1.6985890247357558
#>     Node 20    2.5699052955484967
#>     Node 21    -2.49250399808584
#>     Node 22    0.8904401463041383
#>     Node 23    2.0025177038630613
#>     Node 24    -1.9662433143576084
#>     Node 25    3.8285591843986815
#>     Node 26    0.3462408767624934
#>     Node 27    2.301120715452424
#>     Node 28    -2.311338334487317
#>     Node 29    0.6665188829545234
#>     Node 30    -0.17047057388347628
#>     Node 31    1.8846332592438433
#>     Node 32    0.6178186732026901
#> Sigmoid Node 1
#>     Inputs    Weights
#>     Threshold    0.4303616962022361
#>     Node 2    -1.817169617080781
#>     Node 3    -1.5806056107980875
#>     Node 4    -0.42207377794832596
#>     Node 5    1.3750540248943295
#>     Node 6    -1.6195998862769243
#>     Node 7    -3.475734061804174
#>     Node 8    -1.0474214209483605
#>     Node 9    -2.3525132373082482
#>     Node 10    0.8591847908771862
#>     Node 11    -0.9486774540276349
#>     Node 12    -1.7280370746376303
#>     Node 13    -0.6178852544809692
#>     Node 14    -1.600905605487679
#>     Node 15    2.9705768268799777
#>     Node 16    0.9658775153454073
#>     Node 17    0.11237133810637846
#>     Node 18    0.0022654810799928155
#>     Node 19    -1.689031393000655
#>     Node 20    -2.563584280353879
#>     Node 21    2.5507058271798195
#>     Node 22    -0.9414882294784331
#>     Node 23    -2.052492019461946
#>     Node 24    1.9553164933118237
#>     Node 25    -3.8119485100189032
#>     Node 26    -0.4277191805413467
#>     Node 27    -2.342220790336908
#>     Node 28    2.2611972002987537
#>     Node 29    -0.6962360653558789
#>     Node 30    0.24904482041566467
#>     Node 31    -1.8318583168501537
#>     Node 32    -0.6346141546560631
#> Sigmoid Node 2
#>     Inputs    Weights
#>     Threshold    0.4470722739413427
#>     Attrib V1    0.2961496158186001
#>     Attrib V10    0.06152255615918865
#>     Attrib V11    0.665449078521153
#>     Attrib V12    0.6265854093384985
#>     Attrib V13    -0.03400583734532054
#>     Attrib V14    -0.3277154706907799
#>     Attrib V15    -0.1903186206108995
#>     Attrib V16    0.12168154728976185
#>     Attrib V17    0.07838496710872142
#>     Attrib V18    -0.01923214682025672
#>     Attrib V19    -0.011455561372535453
#>     Attrib V2    -0.043649159658194416
#>     Attrib V20    0.03365252332523921
#>     Attrib V21    0.3340553712987206
#>     Attrib V22    0.2527170837971957
#>     Attrib V23    0.1782521157825851
#>     Attrib V24    0.46445422765173283
#>     Attrib V25    -0.014031322097509447
#>     Attrib V26    0.029657960185752827
#>     Attrib V27    0.31370941093882954
#>     Attrib V28    0.3612820014632119
#>     Attrib V29    0.27428783278488433
#>     Attrib V3    -0.5467606550987972
#>     Attrib V30    0.18925148015910037
#>     Attrib V31    -0.9381704251921816
#>     Attrib V32    0.21207039541143788
#>     Attrib V33    0.10666127263015761
#>     Attrib V34    0.05831817331894121
#>     Attrib V35    0.011328946480132019
#>     Attrib V36    -0.22285067187222377
#>     Attrib V37    -0.5969026924787361
#>     Attrib V38    -0.333007052248785
#>     Attrib V39    0.21063637596351262
#>     Attrib V4    0.1546796909615344
#>     Attrib V40    0.2260098306487242
#>     Attrib V41    0.44873780042196565
#>     Attrib V42    0.1757928880257369
#>     Attrib V43    0.5389884611434822
#>     Attrib V44    1.044927084982451
#>     Attrib V45    0.3939196618295077
#>     Attrib V46    0.2585154353101952
#>     Attrib V47    0.09606513035757591
#>     Attrib V48    0.23106109481224332
#>     Attrib V49    0.3382433692603155
#>     Attrib V5    -0.056384785882184804
#>     Attrib V50    -0.799814228614136
#>     Attrib V51    -0.140228570713292
#>     Attrib V52    0.21312289433053183
#>     Attrib V53    0.3389400276595972
#>     Attrib V54    0.43475365509921066
#>     Attrib V55    -0.9728379460886596
#>     Attrib V56    -0.4045892374794198
#>     Attrib V57    -0.4778080001130246
#>     Attrib V58    0.5316974426591718
#>     Attrib V59    0.7969761590377393
#>     Attrib V6    -0.17302742626359632
#>     Attrib V60    0.0418241406544931
#>     Attrib V7    -0.517825422609846
#>     Attrib V8    0.1192446705860521
#>     Attrib V9    0.5507931242961678
#> Sigmoid Node 3
#>     Inputs    Weights
#>     Threshold    0.11326923986304274
#>     Attrib V1    0.31174631408190284
#>     Attrib V10    -0.23861742154266327
#>     Attrib V11    0.011585014669642133
#>     Attrib V12    -0.09427937081828579
#>     Attrib V13    -0.3459431863560914
#>     Attrib V14    -0.1372614380449194
#>     Attrib V15    0.2512441654410723
#>     Attrib V16    0.2729823635923522
#>     Attrib V17    0.16974654976451187
#>     Attrib V18    0.16273291189615502
#>     Attrib V19    0.22674260335037222
#>     Attrib V2    0.0785436779592044
#>     Attrib V20    0.3483992226163449
#>     Attrib V21    0.4114230086902892
#>     Attrib V22    0.3174439272943716
#>     Attrib V23    0.15417694772898302
#>     Attrib V24    0.05343980957218052
#>     Attrib V25    -0.36440797360700145
#>     Attrib V26    -0.7296142292751503
#>     Attrib V27    -0.6775166449855521
#>     Attrib V28    -0.5396940171126551
#>     Attrib V29    -0.47041319515454205
#>     Attrib V3    -0.24242335693671993
#>     Attrib V30    -0.15288955218669495
#>     Attrib V31    -0.7155673635427883
#>     Attrib V32    0.2890988452491651
#>     Attrib V33    0.4910008439372588
#>     Attrib V34    0.05403885974513575
#>     Attrib V35    -0.20263003610905303
#>     Attrib V36    -0.37885239783552493
#>     Attrib V37    -0.8101860603490671
#>     Attrib V38    -0.4694825554559687
#>     Attrib V39    0.0635773119048432
#>     Attrib V4    -0.04354706786030574
#>     Attrib V40    0.1464120139359031
#>     Attrib V41    0.15400687520959774
#>     Attrib V42    0.3140879933477065
#>     Attrib V43    0.4417874355320915
#>     Attrib V44    0.55838966961717
#>     Attrib V45    0.12366087870244942
#>     Attrib V46    -0.0020967922997646555
#>     Attrib V47    -0.011295231387676167
#>     Attrib V48    0.08924777294672276
#>     Attrib V49    0.18215236966985482
#>     Attrib V5    -0.23101958214827975
#>     Attrib V50    -0.30009070792765424
#>     Attrib V51    -0.18204547364806112
#>     Attrib V52    0.2196864698233946
#>     Attrib V53    0.2888170181675143
#>     Attrib V54    0.5165422917694155
#>     Attrib V55    -0.344850691218774
#>     Attrib V56    0.11363385335269736
#>     Attrib V57    0.04025087238138712
#>     Attrib V58    0.7215739257337512
#>     Attrib V59    0.7019439239766864
#>     Attrib V6    -0.24039405136677428
#>     Attrib V60    0.18439895958033145
#>     Attrib V7    -0.1427841417688705
#>     Attrib V8    0.28529330065754227
#>     Attrib V9    0.28770151125601595
#> Sigmoid Node 4
#>     Inputs    Weights
#>     Threshold    -0.10953703201273983
#>     Attrib V1    0.10065750623651877
#>     Attrib V10    -0.07799822445845896
#>     Attrib V11    0.0524565740741699
#>     Attrib V12    0.03164916264023833
#>     Attrib V13    -0.022632906404872012
#>     Attrib V14    0.048834751470671595
#>     Attrib V15    0.11002256836630088
#>     Attrib V16    0.07236741725732536
#>     Attrib V17    0.03675772070150647
#>     Attrib V18    -0.004419592231858452
#>     Attrib V19    0.0050102768707444845
#>     Attrib V2    0.03095923612391573
#>     Attrib V20    0.049723211037390774
#>     Attrib V21    0.11704646262659775
#>     Attrib V22    -0.05804204280612555
#>     Attrib V23    -0.0758669200845154
#>     Attrib V24    -0.04070726855834848
#>     Attrib V25    -0.1503997273739342
#>     Attrib V26    -0.10894903787893602
#>     Attrib V27    -0.10541376138743999
#>     Attrib V28    -0.04285730768597892
#>     Attrib V29    -0.029624786864534264
#>     Attrib V3    0.0036036346069509358
#>     Attrib V30    -0.013348491826204833
#>     Attrib V31    -0.18112225700588927
#>     Attrib V32    0.03541533514045047
#>     Attrib V33    0.09252230319702141
#>     Attrib V34    0.03804226153133569
#>     Attrib V35    -0.029125323084699412
#>     Attrib V36    -0.12971308468180662
#>     Attrib V37    -0.24426778245730135
#>     Attrib V38    -0.17370128010311248
#>     Attrib V39    0.053982284823444325
#>     Attrib V4    0.10762216876066216
#>     Attrib V40    0.05467741553817615
#>     Attrib V41    0.043877460717046304
#>     Attrib V42    0.09535121402457689
#>     Attrib V43    0.09528462646122494
#>     Attrib V44    0.1893181151520203
#>     Attrib V45    0.14599148456660405
#>     Attrib V46    0.03746439582076384
#>     Attrib V47    0.01643543526157321
#>     Attrib V48    0.11079165010174333
#>     Attrib V49    0.14559268904481676
#>     Attrib V5    0.054079405974981086
#>     Attrib V50    -0.050269156967073916
#>     Attrib V51    0.06845902901315823
#>     Attrib V52    0.11018846455922673
#>     Attrib V53    0.2253942851097805
#>     Attrib V54    0.16994747492539583
#>     Attrib V55    -0.01994014692605739
#>     Attrib V56    0.09291480028292508
#>     Attrib V57    0.06413760652472097
#>     Attrib V58    0.24915627872660875
#>     Attrib V59    0.3194458247031516
#>     Attrib V6    -0.05217499302003721
#>     Attrib V60    0.13055059864914073
#>     Attrib V7    -0.06633145895785691
#>     Attrib V8    0.022248996781017372
#>     Attrib V9    0.1277748098624854
#> Sigmoid Node 5
#>     Inputs    Weights
#>     Threshold    -0.2690310863091852
#>     Attrib V1    -0.2867560253163199
#>     Attrib V10    -0.04106247306208182
#>     Attrib V11    -0.508576701044428
#>     Attrib V12    -0.5521659450325791
#>     Attrib V13    0.01725493456147572
#>     Attrib V14    0.37041088144060746
#>     Attrib V15    0.23778461757247665
#>     Attrib V16    0.01635753996911927
#>     Attrib V17    0.11115391704560425
#>     Attrib V18    0.1115428164166069
#>     Attrib V19    0.003920726352385179
#>     Attrib V2    0.03825015843226859
#>     Attrib V20    -0.08854387055140404
#>     Attrib V21    -0.26722629557760563
#>     Attrib V22    -0.2624361178712703
#>     Attrib V23    -0.07865873292374843
#>     Attrib V24    -0.3048438377509483
#>     Attrib V25    0.15776302631811853
#>     Attrib V26    0.15879956325579137
#>     Attrib V27    -0.01898134861231851
#>     Attrib V28    -0.09583602529219552
#>     Attrib V29    -0.13290505881957954
#>     Attrib V3    0.6148731824574325
#>     Attrib V30    0.00699116772028889
#>     Attrib V31    0.7161327947623854
#>     Attrib V32    -0.2278477290632594
#>     Attrib V33    -0.06418505674976518
#>     Attrib V34    0.11314168369243462
#>     Attrib V35    0.2321475108196325
#>     Attrib V36    0.44961636220868767
#>     Attrib V37    0.5681558221145376
#>     Attrib V38    0.31754862402086786
#>     Attrib V39    -0.13331129167643735
#>     Attrib V4    -0.22502007082328068
#>     Attrib V40    -0.08772744015652306
#>     Attrib V41    -0.36111438408715996
#>     Attrib V42    -0.08446389185490509
#>     Attrib V43    -0.32278788811109105
#>     Attrib V44    -0.5425032225762665
#>     Attrib V45    -0.29020222164892845
#>     Attrib V46    -0.37571106669996795
#>     Attrib V47    -0.24593725944633993
#>     Attrib V48    -0.28055447828606883
#>     Attrib V49    -0.30650175949494585
#>     Attrib V5    0.07253197790444013
#>     Attrib V50    0.5897859566036185
#>     Attrib V51    0.06413245304698455
#>     Attrib V52    -0.26799017381602713
#>     Attrib V53    -0.11866420601239462
#>     Attrib V54    -0.2028300016463469
#>     Attrib V55    0.6799504106942681
#>     Attrib V56    0.469851400171739
#>     Attrib V57    0.20025809880272427
#>     Attrib V58    -0.5340770332438777
#>     Attrib V59    -0.4840759885701351
#>     Attrib V6    0.13821409604434923
#>     Attrib V60    0.025212432908068724
#>     Attrib V7    0.40306192374162175
#>     Attrib V8    -0.053954100677309776
#>     Attrib V9    -0.43108342544869493
#> Sigmoid Node 6
#>     Inputs    Weights
#>     Threshold    0.5053557526443319
#>     Attrib V1    0.26931357545108897
#>     Attrib V10    -0.053248639097802156
#>     Attrib V11    0.5076065956777757
#>     Attrib V12    0.4833173319508811
#>     Attrib V13    -0.18490069330507608
#>     Attrib V14    -0.38168114073413784
#>     Attrib V15    -0.1405575883297234
#>     Attrib V16    0.1841440022341443
#>     Attrib V17    0.04370021131317365
#>     Attrib V18    -0.009364924502967744
#>     Attrib V19    -0.018091692573634077
#>     Attrib V2    -0.018244904410220017
#>     Attrib V20    0.01250372870597145
#>     Attrib V21    0.29887732708509723
#>     Attrib V22    0.19575605917723599
#>     Attrib V23    0.10038446828463268
#>     Attrib V24    0.36727724595324357
#>     Attrib V25    -0.08691763203387069
#>     Attrib V26    -0.15083509182224691
#>     Attrib V27    0.12854188432044314
#>     Attrib V28    0.1106163994676572
#>     Attrib V29    0.0916412359843727
#>     Attrib V3    -0.5531909712507955
#>     Attrib V30    0.09012350365645647
#>     Attrib V31    -0.8416419450433941
#>     Attrib V32    0.2818979029619213
#>     Attrib V33    0.2089789906293807
#>     Attrib V34    0.00483917290781158
#>     Attrib V35    -0.09532581528525705
#>     Attrib V36    -0.36493990896742917
#>     Attrib V37    -0.6646399939401051
#>     Attrib V38    -0.40644584932856537
#>     Attrib V39    0.1309102071613005
#>     Attrib V4    0.18241210377568048
#>     Attrib V40    0.12757484071994052
#>     Attrib V41    0.38270918817484983
#>     Attrib V42    0.18469870027164598
#>     Attrib V43    0.4632348263335773
#>     Attrib V44    0.8622337493260173
#>     Attrib V45    0.3645904026926229
#>     Attrib V46    0.22695642923267237
#>     Attrib V47    0.06150182533161122
#>     Attrib V48    0.19861202681633885
#>     Attrib V49    0.31909631913175623
#>     Attrib V5    -0.13475273527399165
#>     Attrib V50    -0.6467007456606639
#>     Attrib V51    -0.1819960232911075
#>     Attrib V52    0.1619073635280952
#>     Attrib V53    0.33813325410607403
#>     Attrib V54    0.3591824830449707
#>     Attrib V55    -0.892832744334357
#>     Attrib V56    -0.3243782443066887
#>     Attrib V57    -0.2717909950958727
#>     Attrib V58    0.5975033559787374
#>     Attrib V59    0.7506805668783626
#>     Attrib V6    -0.13177643450860899
#>     Attrib V60    0.05490165596226885
#>     Attrib V7    -0.3984060012765862
#>     Attrib V8    0.17602689723467518
#>     Attrib V9    0.5448658388267823
#> Sigmoid Node 7
#>     Inputs    Weights
#>     Threshold    0.3628666162527838
#>     Attrib V1    0.37549895410632095
#>     Attrib V10    0.5449652478590516
#>     Attrib V11    1.250193292652663
#>     Attrib V12    1.3210665018046635
#>     Attrib V13    0.38978498677481677
#>     Attrib V14    -0.4015991624444333
#>     Attrib V15    -0.7651397525722031
#>     Attrib V16    -0.3514819119801441
#>     Attrib V17    -0.37242511084883295
#>     Attrib V18    -0.6387914144082192
#>     Attrib V19    -0.6101194122468429
#>     Attrib V2    0.1224006500668578
#>     Attrib V20    -0.4650680655297575
#>     Attrib V21    0.3079774863628405
#>     Attrib V22    0.028647243356185337
#>     Attrib V23    0.04923560535249683
#>     Attrib V24    0.6290916001886377
#>     Attrib V25    0.15606264800250078
#>     Attrib V26    1.2391492915459679
#>     Attrib V27    1.5399086148376693
#>     Attrib V28    1.1370566136869935
#>     Attrib V29    1.0731999240918833
#>     Attrib V3    -0.3091386879406154
#>     Attrib V30    0.6971632559509425
#>     Attrib V31    -0.7278150972013678
#>     Attrib V32    -0.2864769782634675
#>     Attrib V33    -0.7790730727514799
#>     Attrib V34    -0.34470110576713425
#>     Attrib V35    -0.13368684328279054
#>     Attrib V36    -0.44139049949412806
#>     Attrib V37    -0.07722605233437034
#>     Attrib V38    -0.12447177243809472
#>     Attrib V39    0.23503288833237532
#>     Attrib V4    1.3066540353461442
#>     Attrib V40    0.14534146005132317
#>     Attrib V41    0.779814804943336
#>     Attrib V42    -0.3352399430308605
#>     Attrib V43    0.006399155172969778
#>     Attrib V44    0.7764149943503177
#>     Attrib V45    0.5734129674009605
#>     Attrib V46    0.7869483006552376
#>     Attrib V47    0.5636473002291271
#>     Attrib V48    0.7334007278235708
#>     Attrib V49    0.7722306993176892
#>     Attrib V5    0.48766527007909605
#>     Attrib V50    -0.6906077321307589
#>     Attrib V51    0.5934940994456924
#>     Attrib V52    0.4981486243920317
#>     Attrib V53    0.5312158456104892
#>     Attrib V54    0.5736602555880198
#>     Attrib V55    -1.0689849147592876
#>     Attrib V56    -0.7099326460881267
#>     Attrib V57    -0.4995584089890165
#>     Attrib V58    0.1319471419822094
#>     Attrib V59    0.880849925956169
#>     Attrib V6    0.34562822045673186
#>     Attrib V60    0.3160142320595605
#>     Attrib V7    -0.5451692866264558
#>     Attrib V8    0.06616849504370503
#>     Attrib V9    0.860988791014188
#> Sigmoid Node 8
#>     Inputs    Weights
#>     Threshold    0.24138269254286074
#>     Attrib V1    0.12696151648828802
#>     Attrib V10    -0.03996603392451465
#>     Attrib V11    0.3050404646338893
#>     Attrib V12    0.2532593077705902
#>     Attrib V13    -0.05545084446924619
#>     Attrib V14    -0.20468453069796438
#>     Attrib V15    -0.09353671181507
#>     Attrib V16    0.09569094527418208
#>     Attrib V17    -0.021691781411916983
#>     Attrib V18    -0.12874778529350261
#>     Attrib V19    -0.06945538988346447
#>     Attrib V2    -0.015556970322399269
#>     Attrib V20    -0.09683373576187908
#>     Attrib V21    0.09487376616342591
#>     Attrib V22    -0.05384037417537498
#>     Attrib V23    -0.07753259974383032
#>     Attrib V24    0.20423890959897836
#>     Attrib V25    -0.059048206350885216
#>     Attrib V26    0.0379132607414527
#>     Attrib V27    0.17803116070117467
#>     Attrib V28    0.18117782465223256
#>     Attrib V29    0.1265258256437576
#>     Attrib V3    -0.2692102110308773
#>     Attrib V30    0.13002980094420633
#>     Attrib V31    -0.37844915084145764
#>     Attrib V32    0.15833752685722122
#>     Attrib V33    0.0887884385236898
#>     Attrib V34    0.005783352468220077
#>     Attrib V35    -0.09381770998813303
#>     Attrib V36    -0.24419877392352624
#>     Attrib V37    -0.4832469006674268
#>     Attrib V38    -0.2507223005778636
#>     Attrib V39    0.027525217897191784
#>     Attrib V4    0.2816035481499576
#>     Attrib V40    0.03656729515583967
#>     Attrib V41    0.17485741631734944
#>     Attrib V42    -0.008509139239940596
#>     Attrib V43    0.2003799731468312
#>     Attrib V44    0.4792333305171079
#>     Attrib V45    0.22107340438051373
#>     Attrib V46    0.17446428835820513
#>     Attrib V47    0.07309812748346069
#>     Attrib V48    0.23647087568824773
#>     Attrib V49    0.2600248215242242
#>     Attrib V5    -0.017957891547877428
#>     Attrib V50    -0.4107235406476174
#>     Attrib V51    -0.06035385447001555
#>     Attrib V52    0.12501751811709189
#>     Attrib V53    0.29526777463715065
#>     Attrib V54    0.2760514861716995
#>     Attrib V55    -0.4059501268982528
#>     Attrib V56    -0.2031195293294699
#>     Attrib V57    -0.05711747674777871
#>     Attrib V58    0.35723835701878026
#>     Attrib V59    0.5331745354931536
#>     Attrib V6    -0.10753749710088065
#>     Attrib V60    0.13535219398918863
#>     Attrib V7    -0.2445993223358333
#>     Attrib V8    0.05506954208981644
#>     Attrib V9    0.28105635895971065
#> Sigmoid Node 9
#>     Inputs    Weights
#>     Threshold    0.2808874279758431
#>     Attrib V1    0.15695015550473065
#>     Attrib V10    0.4354738174505755
#>     Attrib V11    0.9662651990163276
#>     Attrib V12    1.0497342480153053
#>     Attrib V13    0.2751371170357444
#>     Attrib V14    -0.42307725809703745
#>     Attrib V15    -0.5205445067425338
#>     Attrib V16    -0.12967185974962694
#>     Attrib V17    -0.1656617520680114
#>     Attrib V18    -0.38735739813888365
#>     Attrib V19    -0.4092378849973657
#>     Attrib V2    -0.009112363366283918
#>     Attrib V20    -0.441656172837604
#>     Attrib V21    0.06436155899897554
#>     Attrib V22    -0.08103597680010328
#>     Attrib V23    -0.07161349927154995
#>     Attrib V24    0.5303816333892463
#>     Attrib V25    0.21507024695977545
#>     Attrib V26    0.8721765960809809
#>     Attrib V27    1.1378726052396306
#>     Attrib V28    0.7401361006578272
#>     Attrib V29    0.5014783241597238
#>     Attrib V3    -0.4316516153083996
#>     Attrib V30    0.39981054246528
#>     Attrib V31    -0.4750083795101204
#>     Attrib V32    0.022730743391376266
#>     Attrib V33    -0.3629783207171701
#>     Attrib V34    -0.07153607691270572
#>     Attrib V35    -0.03769158718005785
#>     Attrib V36    -0.29488201209286086
#>     Attrib V37    -0.30368596575535567
#>     Attrib V38    -0.25156268539244325
#>     Attrib V39    0.17656063068591685
#>     Attrib V4    0.8272306348162347
#>     Attrib V40    0.08490421584980863
#>     Attrib V41    0.5040763141685717
#>     Attrib V42    -0.26598342779304224
#>     Attrib V43    0.15842146107340024
#>     Attrib V44    0.6346710052094641
#>     Attrib V45    0.4507080294999124
#>     Attrib V46    0.5944290349838256
#>     Attrib V47    0.39956060535619187
#>     Attrib V48    0.5116064741677686
#>     Attrib V49    0.5985553227274709
#>     Attrib V5    0.2702580883233415
#>     Attrib V50    -0.5895118571709064
#>     Attrib V51    0.31437253861738657
#>     Attrib V52    0.3334802310003112
#>     Attrib V53    0.4465904144031476
#>     Attrib V54    0.34774647637245176
#>     Attrib V55    -0.7218653612774197
#>     Attrib V56    -0.6184626414587983
#>     Attrib V57    -0.38990257148907226
#>     Attrib V58    0.27533661797073944
#>     Attrib V59    0.6828401533380004
#>     Attrib V6    0.1498418726825422
#>     Attrib V60    0.1255184737018891
#>     Attrib V7    -0.5000603805152172
#>     Attrib V8    0.11625190678415151
#>     Attrib V9    0.6376367984728177
#> Sigmoid Node 10
#>     Inputs    Weights
#>     Threshold    -0.14123696065546562
#>     Attrib V1    -0.040994068803313966
#>     Attrib V10    0.172771368638046
#>     Attrib V11    -0.14266554035071383
#>     Attrib V12    -0.1111949197241845
#>     Attrib V13    0.11077090200103575
#>     Attrib V14    0.30763118726983
#>     Attrib V15    0.12554587440031212
#>     Attrib V16    0.040128860459494695
#>     Attrib V17    0.005717290236918965
#>     Attrib V18    0.0693406872109973
#>     Attrib V19    -0.04143105442552032
#>     Attrib V2    0.09093177681136595
#>     Attrib V20    -0.14093638312064627
#>     Attrib V21    -0.28083298774324156
#>     Attrib V22    -0.23900396837483515
#>     Attrib V23    -0.05758204166715599
#>     Attrib V24    -0.20499109201220858
#>     Attrib V25    -0.0655260774517653
#>     Attrib V26    -0.16049710521365143
#>     Attrib V27    -0.19100205163238326
#>     Attrib V28    -0.09613845125882574
#>     Attrib V29    -0.09740473478180962
#>     Attrib V3    0.39499232051126165
#>     Attrib V30    0.028586276371604998
#>     Attrib V31    0.456892795429626
#>     Attrib V32    -0.040830140516322784
#>     Attrib V33    0.15626128097437825
#>     Attrib V34    0.17944885206062408
#>     Attrib V35    0.23102188476626834
#>     Attrib V36    0.3823512633421116
#>     Attrib V37    0.5946707815239273
#>     Attrib V38    0.44220096837816875
#>     Attrib V39    0.07313668725247863
#>     Attrib V4    -0.11303604249607167
#>     Attrib V40    0.18308222809367336
#>     Attrib V41    0.035156982450509536
#>     Attrib V42    0.08448988400582524
#>     Attrib V43    -0.08973061619178051
#>     Attrib V44    -0.2382844712497104
#>     Attrib V45    -0.12516614787843597
#>     Attrib V46    -0.15966291856985576
#>     Attrib V47    -0.07831991614177813
#>     Attrib V48    -0.14939785385221613
#>     Attrib V49    -0.18426688806104155
#>     Attrib V5    0.08029049560355753
#>     Attrib V50    0.3307790618381963
#>     Attrib V51    0.02263194079470768
#>     Attrib V52    -0.10085824688146572
#>     Attrib V53    -0.038314449164830996
#>     Attrib V54    -0.19378614556971027
#>     Attrib V55    0.2031976098322902
#>     Attrib V56    0.17937269053347205
#>     Attrib V57    0.24908476742389585
#>     Attrib V58    -0.28172580947542625
#>     Attrib V59    -0.33362611828049016
#>     Attrib V6    0.24341901669249766
#>     Attrib V60    -0.028562343895402523
#>     Attrib V7    0.356913638494532
#>     Attrib V8    0.2012743156830282
#>     Attrib V9    -0.05595682647923196
#> Sigmoid Node 11
#>     Inputs    Weights
#>     Threshold    0.0530775023377003
#>     Attrib V1    0.17662388386623193
#>     Attrib V10    -0.1573947541226054
#>     Attrib V11    0.07941516417108749
#>     Attrib V12    0.030360678619116944
#>     Attrib V13    -0.24609184197816408
#>     Attrib V14    -0.11219555338261887
#>     Attrib V15    0.09887983004861872
#>     Attrib V16    0.19472736751032127
#>     Attrib V17    0.15913717418280474
#>     Attrib V18    0.14192850953320882
#>     Attrib V19    0.1202468263802851
#>     Attrib V2    -0.012677530790302335
#>     Attrib V20    0.2422711591281373
#>     Attrib V21    0.24991264125379883
#>     Attrib V22    0.1184194518340831
#>     Attrib V23    0.05232540308991148
#>     Attrib V24    0.06429321498228645
#>     Attrib V25    -0.18450466897452492
#>     Attrib V26    -0.4043831333299957
#>     Attrib V27    -0.3213968902565327
#>     Attrib V28    -0.2688413711329071
#>     Attrib V29    -0.24226576340061828
#>     Attrib V3    -0.23729654236348352
#>     Attrib V30    -0.09023342685688526
#>     Attrib V31    -0.5109662622791133
#>     Attrib V32    0.15115006923339233
#>     Attrib V33    0.26197940738904163
#>     Attrib V34    0.09332815193834933
#>     Attrib V35    -0.09220856874846543
#>     Attrib V36    -0.2457867896140143
#>     Attrib V37    -0.5407615198068937
#>     Attrib V38    -0.24297675151117576
#>     Attrib V39    0.03471146260098406
#>     Attrib V4    0.007531407619749664
#>     Attrib V40    0.071855887149911
#>     Attrib V41    0.0648769674060237
#>     Attrib V42    0.14845557262419873
#>     Attrib V43    0.25511404466661797
#>     Attrib V44    0.4081225872240537
#>     Attrib V45    0.1784450024553495
#>     Attrib V46    0.030501120573105698
#>     Attrib V47    0.02139040555896404
#>     Attrib V48    0.13417944511900898
#>     Attrib V49    0.14417197977913393
#>     Attrib V5    -0.06982368175613181
#>     Attrib V50    -0.21176229050987633
#>     Attrib V51    -0.00959454879146656
#>     Attrib V52    0.12282905271264175
#>     Attrib V53    0.2373629352593836
#>     Attrib V54    0.3843862465222547
#>     Attrib V55    -0.24286341560863073
#>     Attrib V56    0.04493458830892471
#>     Attrib V57    0.012692001742275971
#>     Attrib V58    0.47221406040304015
#>     Attrib V59    0.4477024491327748
#>     Attrib V6    -0.09019951995677099
#>     Attrib V60    0.148790799317603
#>     Attrib V7    -0.15278714167028992
#>     Attrib V8    0.14680900806553476
#>     Attrib V9    0.23842696423101542
#> Sigmoid Node 12
#>     Inputs    Weights
#>     Threshold    0.2649090312196161
#>     Attrib V1    0.28224382820931554
#>     Attrib V10    -0.2497905527459491
#>     Attrib V11    0.19998504289358454
#>     Attrib V12    -0.03799286997200267
#>     Attrib V13    -0.3849465658033654
#>     Attrib V14    -0.2011800596369944
#>     Attrib V15    0.12838680132075725
#>     Attrib V16    0.3174630007010586
#>     Attrib V17    0.17805336681723863
#>     Attrib V18    0.18696486635974027
#>     Attrib V19    0.24999314347543425
#>     Attrib V2    0.04670310784250911
#>     Attrib V20    0.28749435763525605
#>     Attrib V21    0.41362352196395674
#>     Attrib V22    0.33036900244651357
#>     Attrib V23    0.18054568169061191
#>     Attrib V24    0.10809507721544048
#>     Attrib V25    -0.3754551283221055
#>     Attrib V26    -0.6847247975144334
#>     Attrib V27    -0.5375994366078481
#>     Attrib V28    -0.5003016965047304
#>     Attrib V29    -0.3433017710166801
#>     Attrib V3    -0.41649472434940227
#>     Attrib V30    -0.1276330062585597
#>     Attrib V31    -0.8266918615182235
#>     Attrib V32    0.27693395252241765
#>     Attrib V33    0.5275253494402818
#>     Attrib V34    0.08271866641649761
#>     Attrib V35    -0.26075946165530195
#>     Attrib V36    -0.4503850460524024
#>     Attrib V37    -0.9067980763321433
#>     Attrib V38    -0.47257542315705175
#>     Attrib V39    0.026175792027228383
#>     Attrib V4    0.011762272444690474
#>     Attrib V40    0.188399970035389
#>     Attrib V41    0.20594158490992437
#>     Attrib V42    0.2991815837879925
#>     Attrib V43    0.5229821379734798
#>     Attrib V44    0.6191328676926305
#>     Attrib V45    0.22149280203284244
#>     Attrib V46    0.08545786786440646
#>     Attrib V47    -0.009088304182085562
#>     Attrib V48    0.23882940270809042
#>     Attrib V49    0.24865162461115084
#>     Attrib V5    -0.20012929829096338
#>     Attrib V50    -0.45257256050974226
#>     Attrib V51    -0.16410317967199683
#>     Attrib V52    0.2522306194411558
#>     Attrib V53    0.3659738644949216
#>     Attrib V54    0.4712347349764645
#>     Attrib V55    -0.5678000686998026
#>     Attrib V56    0.034058009126788344
#>     Attrib V57    -0.01430399244452954
#>     Attrib V58    0.7190369997971962
#>     Attrib V59    0.7799726530546917
#>     Attrib V6    -0.2560587974036154
#>     Attrib V60    0.17566058515795313
#>     Attrib V7    -0.13947846673185235
#>     Attrib V8    0.3178137135498356
#>     Attrib V9    0.43407375216481026
#> Sigmoid Node 13
#>     Inputs    Weights
#>     Threshold    -0.043064062707985025
#>     Attrib V1    0.1651791683126503
#>     Attrib V10    -0.13545311311279126
#>     Attrib V11    0.0887278949081774
#>     Attrib V12    0.04698873954151423
#>     Attrib V13    -0.0374763160682637
#>     Attrib V14    -0.03288739073902096
#>     Attrib V15    0.049424499339956275
#>     Attrib V16    0.08614537492482256
#>     Attrib V17    0.07289401318517355
#>     Attrib V18    0.038728404671735286
#>     Attrib V19    0.014007173811407843
#>     Attrib V2    0.02357903008859279
#>     Attrib V20    0.10262244868395522
#>     Attrib V21    0.15881163797295034
#>     Attrib V22    -0.004972452174806846
#>     Attrib V23    -0.009931373735348132
#>     Attrib V24    0.052482007397912506
#>     Attrib V25    -0.08706226413457188
#>     Attrib V26    -0.18882013201274814
#>     Attrib V27    -0.05741982242480115
#>     Attrib V28    -0.1191560600430036
#>     Attrib V29    -0.07233939637889464
#>     Attrib V3    -0.05762919470628377
#>     Attrib V30    -0.022893441822930224
#>     Attrib V31    -0.3511806667415315
#>     Attrib V32    0.07480658608058784
#>     Attrib V33    0.09553226854301118
#>     Attrib V34    0.056385585191942394
#>     Attrib V35    -0.08349523374323463
#>     Attrib V36    -0.19443134574942209
#>     Attrib V37    -0.33327603208744044
#>     Attrib V38    -0.2007230970416357
#>     Attrib V39    0.08685615634501921
#>     Attrib V4    0.11905273571628856
#>     Attrib V40    0.0638039270836493
#>     Attrib V41    0.08939968562345696
#>     Attrib V42    0.0978506586767562
#>     Attrib V43    0.13163952064749557
#>     Attrib V44    0.2633863217888564
#>     Attrib V45    0.09171031094315293
#>     Attrib V46    0.09092310847796824
#>     Attrib V47    0.051839717581685124
#>     Attrib V48    0.08733988603086619
#>     Attrib V49    0.17271484793049988
#>     Attrib V5    -0.0021451891266482067
#>     Attrib V50    -0.1818536048271345
#>     Attrib V51    -0.03124844756129384
#>     Attrib V52    0.09347492061053007
#>     Attrib V53    0.2376630038026795
#>     Attrib V54    0.2505222181531134
#>     Attrib V55    -0.13349532372464215
#>     Attrib V56    0.03676254840996772
#>     Attrib V57    0.02833064574599501
#>     Attrib V58    0.32285687045499106
#>     Attrib V59    0.4484378391577056
#>     Attrib V6    -0.03737903696895059
#>     Attrib V60    0.1988410452634036
#>     Attrib V7    -0.06091398729583085
#>     Attrib V8    0.024751155030484338
#>     Attrib V9    0.14091041285006345
#> Sigmoid Node 14
#>     Inputs    Weights
#>     Threshold    0.20304482198922016
#>     Attrib V1    0.339017814677788
#>     Attrib V10    -0.17300830248769494
#>     Attrib V11    0.19946937554660898
#>     Attrib V12    0.030584801635130714
#>     Attrib V13    -0.382548510289043
#>     Attrib V14    -0.2556044533522664
#>     Attrib V15    0.1744356879666904
#>     Attrib V16    0.25606857069315575
#>     Attrib V17    0.17016863902228793
#>     Attrib V18    0.18214368308730736
#>     Attrib V19    0.18095027539522693
#>     Attrib V2    0.02540361602123023
#>     Attrib V20    0.2901377028171513
#>     Attrib V21    0.3817554505099633
#>     Attrib V22    0.28618584945727077
#>     Attrib V23    0.21849762293137445
#>     Attrib V24    0.12513703756430414
#>     Attrib V25    -0.31605605037784124
#>     Attrib V26    -0.6374733327853463
#>     Attrib V27    -0.6006905030344376
#>     Attrib V28    -0.5414622174265223
#>     Attrib V29    -0.4722853968823019
#>     Attrib V3    -0.4102803260368169
#>     Attrib V30    -0.16291341983493232
#>     Attrib V31    -0.7607328640347066
#>     Attrib V32    0.31469990148989985
#>     Attrib V33    0.5141608443291296
#>     Attrib V34    0.0840571195874532
#>     Attrib V35    -0.1842805692139961
#>     Attrib V36    -0.4363091772206168
#>     Attrib V37    -0.8368247083639346
#>     Attrib V38    -0.48726646186217587
#>     Attrib V39    0.057520204798340385
#>     Attrib V4    -0.03230218587426015
#>     Attrib V40    0.1461264014848066
#>     Attrib V41    0.17581054596714157
#>     Attrib V42    0.24505968426920643
#>     Attrib V43    0.4505365788711539
#>     Attrib V44    0.6832969019493101
#>     Attrib V45    0.13702932647598481
#>     Attrib V46    0.040253049042925856
#>     Attrib V47    -0.02589687513151528
#>     Attrib V48    0.2154779630478512
#>     Attrib V49    0.2947453330057635
#>     Attrib V5    -0.26066533933302793
#>     Attrib V50    -0.39268293722750025
#>     Attrib V51    -0.19609111413194272
#>     Attrib V52    0.20741734852947946
#>     Attrib V53    0.29040160144593513
#>     Attrib V54    0.5412769292929137
#>     Attrib V55    -0.4805801057782323
#>     Attrib V56    0.06576243155850914
#>     Attrib V57    -0.021073158217964613
#>     Attrib V58    0.7266736156714435
#>     Attrib V59    0.7103145704329275
#>     Attrib V6    -0.22513973059440848
#>     Attrib V60    0.20529173828469083
#>     Attrib V7    -0.14310886158516728
#>     Attrib V8    0.24684766463834507
#>     Attrib V9    0.42166494717167813
#> Sigmoid Node 15
#>     Inputs    Weights
#>     Threshold    -0.4747063649755981
#>     Attrib V1    -0.7587760384223768
#>     Attrib V10    -0.15720326646742944
#>     Attrib V11    -1.0713020069972794
#>     Attrib V12    -0.7100467975041488
#>     Attrib V13    0.12953438414418852
#>     Attrib V14    0.5510161739781136
#>     Attrib V15    0.11874182142140192
#>     Attrib V16    -0.19734460632032233
#>     Attrib V17    -0.07668134881530235
#>     Attrib V18    -0.10854719026858563
#>     Attrib V19    -0.14578757010037036
#>     Attrib V2    -0.0664138712736738
#>     Attrib V20    -0.32167182474776845
#>     Attrib V21    -0.723084277767635
#>     Attrib V22    -0.8642781888797871
#>     Attrib V23    -0.6787660428894503
#>     Attrib V24    -0.534451672472239
#>     Attrib V25    0.24989537940835732
#>     Attrib V26    0.5945107812342643
#>     Attrib V27    0.3251858524971556
#>     Attrib V28    0.2899155842282639
#>     Attrib V29    -0.0598582183190753
#>     Attrib V3    1.1507517950684056
#>     Attrib V30    -0.0652897823223797
#>     Attrib V31    1.7245870025719376
#>     Attrib V32    -0.41146680959976234
#>     Attrib V33    -0.4832209872373711
#>     Attrib V34    0.25452395087877455
#>     Attrib V35    0.35160261038397034
#>     Attrib V36    0.38810308049621006
#>     Attrib V37    1.0933290036763466
#>     Attrib V38    0.5798106663929418
#>     Attrib V39    -0.3610813173034893
#>     Attrib V4    9.245401844164076E-4
#>     Attrib V40    -0.2000533629155174
#>     Attrib V41    -0.5187928694870013
#>     Attrib V42    -0.3962007777483018
#>     Attrib V43    -1.0759503453088952
#>     Attrib V44    -1.8320379387843095
#>     Attrib V45    -0.5933329791558143
#>     Attrib V46    -0.2535762040855399
#>     Attrib V47    -0.1977012523322813
#>     Attrib V48    -0.283077792488034
#>     Attrib V49    -0.513233628595212
#>     Attrib V5    0.2900265276343844
#>     Attrib V50    1.100573812123014
#>     Attrib V51    0.26395866776229243
#>     Attrib V52    -0.530289701191993
#>     Attrib V53    -0.22765109399971153
#>     Attrib V54    -0.5482102138444902
#>     Attrib V55    1.5798359197620637
#>     Attrib V56    0.48903326290215815
#>     Attrib V57    0.6221120214761113
#>     Attrib V58    -1.0603754758904238
#>     Attrib V59    -1.1252948043524285
#>     Attrib V6    0.32203928087198797
#>     Attrib V60    0.11953693036140553
#>     Attrib V7    0.4426487399313723
#>     Attrib V8    -0.2414895489795291
#>     Attrib V9    -1.0205451771286222
#> Sigmoid Node 16
#>     Inputs    Weights
#>     Threshold    -0.1946218088091248
#>     Attrib V1    -0.22544631216999933
#>     Attrib V10    -0.02296080321388126
#>     Attrib V11    -0.40041357152269313
#>     Attrib V12    -0.3980336784104206
#>     Attrib V13    0.04344884771678212
#>     Attrib V14    0.23594635238782044
#>     Attrib V15    0.11933156598045645
#>     Attrib V16    0.050649119061984466
#>     Attrib V17    0.07028749251072934
#>     Attrib V18    0.0864186890332041
#>     Attrib V19    0.017379425161590478
#>     Attrib V2    -0.04434750335816917
#>     Attrib V20    -0.07410801575291383
#>     Attrib V21    -0.2496085765832742
#>     Attrib V22    -0.22083488247082902
#>     Attrib V23    -0.11152373464091596
#>     Attrib V24    -0.15356639655910306
#>     Attrib V25    0.11536544287663865
#>     Attrib V26    0.05570240250863761
#>     Attrib V27    -0.04955432950687876
#>     Attrib V28    -0.033296664184578995
#>     Attrib V29    -0.11349583025123695
#>     Attrib V3    0.44815215111526235
#>     Attrib V30    -0.06413650432353131
#>     Attrib V31    0.45356759264467333
#>     Attrib V32    -0.17785120857310596
#>     Attrib V33    -0.05779928277007697
#>     Attrib V34    0.11342739768188893
#>     Attrib V35    0.12858122820287002
#>     Attrib V36    0.30777350270054377
#>     Attrib V37    0.4651780505590135
#>     Attrib V38    0.2614198802522936
#>     Attrib V39    -0.05547503538176676
#>     Attrib V4    -0.13831956725218625
#>     Attrib V40    -0.07430452182507633
#>     Attrib V41    -0.2234925174440184
#>     Attrib V42    -0.031966434077681294
#>     Attrib V43    -0.2551419374038301
#>     Attrib V44    -0.46755741608957446
#>     Attrib V45    -0.2111917345184303
#>     Attrib V46    -0.24208941083977203
#>     Attrib V47    -0.1846009713093567
#>     Attrib V48    -0.24197144744625076
#>     Attrib V49    -0.2522604396637095
#>     Attrib V5    0.03212148931832208
#>     Attrib V50    0.41880273693831804
#>     Attrib V51    0.0551888555342688
#>     Attrib V52    -0.15647813136681657
#>     Attrib V53    -0.05043619822575282
#>     Attrib V54    -0.2238051878152053
#>     Attrib V55    0.4361365209664659
#>     Attrib V56    0.3009509693332994
#>     Attrib V57    0.21515043588502183
#>     Attrib V58    -0.345707074990875
#>     Attrib V59    -0.407355027795951
#>     Attrib V6    0.08643818493745746
#>     Attrib V60    -0.019390180215090445
#>     Attrib V7    0.2658256311317691
#>     Attrib V8    -0.06089074439110146
#>     Attrib V9    -0.2483101490493562
#> Sigmoid Node 17
#>     Inputs    Weights
#>     Threshold    -0.11610276249569329
#>     Attrib V1    0.09501481152427567
#>     Attrib V10    0.11595449316878051
#>     Attrib V11    0.0728774654976065
#>     Attrib V12    0.004290060991048089
#>     Attrib V13    -0.005462903360696385
#>     Attrib V14    0.03301967658878948
#>     Attrib V15    0.11252626904695354
#>     Attrib V16    0.03067597531876037
#>     Attrib V17    0.009936628813711696
#>     Attrib V18    -0.011990669702762602
#>     Attrib V19    -0.0029571191973262337
#>     Attrib V2    0.13091695370005085
#>     Attrib V20    -0.07598527049745474
#>     Attrib V21    -0.08784739443625644
#>     Attrib V22    -0.03856098060635577
#>     Attrib V23    -0.09416724835462856
#>     Attrib V24    -0.04449319001388716
#>     Attrib V25    -0.080658661599807
#>     Attrib V26    -0.10636578298130599
#>     Attrib V27    -0.07424716547404159
#>     Attrib V28    -0.05159177458099858
#>     Attrib V29    -0.061294760937773814
#>     Attrib V3    0.08304107781038876
#>     Attrib V30    0.016567625367589524
#>     Attrib V31    0.0773081556842101
#>     Attrib V32    -0.011086107476135412
#>     Attrib V33    0.08557284650799112
#>     Attrib V34    0.024201298413978892
#>     Attrib V35    0.11369794726102954
#>     Attrib V36    0.0580451027737468
#>     Attrib V37    0.07554446590297695
#>     Attrib V38    0.1379080752800598
#>     Attrib V39    0.13500246239055363
#>     Attrib V4    0.047410803262159684
#>     Attrib V40    0.06714714743183468
#>     Attrib V41    0.09268956822852917
#>     Attrib V42    0.053182982462774794
#>     Attrib V43    0.09505622669611276
#>     Attrib V44    0.07327572144773184
#>     Attrib V45    0.09714298176936893
#>     Attrib V46    0.03652658306361285
#>     Attrib V47    0.028283110611247535
#>     Attrib V48    0.08657194302982747
#>     Attrib V49    0.01005631692352756
#>     Attrib V5    0.07646170261011656
#>     Attrib V50    0.08201897169072896
#>     Attrib V51    0.07104474307956335
#>     Attrib V52    0.029996716421793912
#>     Attrib V53    0.04307737701162385
#>     Attrib V54    0.008599798131899736
#>     Attrib V55    0.1196582828349248
#>     Attrib V56    0.1184235150697368
#>     Attrib V57    0.14888450829888816
#>     Attrib V58    0.02697318328148133
#>     Attrib V59    0.030162109683466505
#>     Attrib V6    0.09831795095456161
#>     Attrib V60    0.10344204139715452
#>     Attrib V7    0.051036939534380134
#>     Attrib V8    0.11523195007641865
#>     Attrib V9    0.07835036319964395
#> Sigmoid Node 18
#>     Inputs    Weights
#>     Threshold    -0.20166434798421218
#>     Attrib V1    0.07499035967962196
#>     Attrib V10    0.051046758244483355
#>     Attrib V11    0.03322627687110176
#>     Attrib V12    -0.005447488040721511
#>     Attrib V13    0.00510514927658461
#>     Attrib V14    0.04159650074817465
#>     Attrib V15    0.025152362183219975
#>     Attrib V16    0.03329234962183721
#>     Attrib V17    -0.02589356321485312
#>     Attrib V18    0.030155651812535888
#>     Attrib V19    -0.07831603951265376
#>     Attrib V2    0.08295389054794529
#>     Attrib V20    -0.04481588218254942
#>     Attrib V21    -0.03495873918073352
#>     Attrib V22    -0.09676528322220478
#>     Attrib V23    -0.07776906330900683
#>     Attrib V24    -0.07909858986901644
#>     Attrib V25    -0.0373267112129322
#>     Attrib V26    -0.040057215720666464
#>     Attrib V27    -0.03998875807863558
#>     Attrib V28    -0.045313620994118856
#>     Attrib V29    -0.04190289085974164
#>     Attrib V3    0.1186713065502269
#>     Attrib V30    -0.05319823041738141
#>     Attrib V31    -0.025388678499456127
#>     Attrib V32    0.007648532288633951
#>     Attrib V33    0.04240721727070692
#>     Attrib V34    0.07513209173186113
#>     Attrib V35    0.04339457027103548
#>     Attrib V36    0.1189156443386869
#>     Attrib V37    0.03886486317898397
#>     Attrib V38    0.03184560079176637
#>     Attrib V39    0.12046785659578026
#>     Attrib V4    0.017617019652713155
#>     Attrib V40    0.056846245895340285
#>     Attrib V41    0.012453969715567998
#>     Attrib V42    0.0486167684357093
#>     Attrib V43    0.05038980083939568
#>     Attrib V44    0.0883930872029367
#>     Attrib V45    0.014233266552621884
#>     Attrib V46    0.04220746723914497
#>     Attrib V47    0.09938164364967701
#>     Attrib V48    0.06007408697111385
#>     Attrib V49    0.07852967128040626
#>     Attrib V5    0.06384754851126029
#>     Attrib V50    0.016602391717690835
#>     Attrib V51    0.12195422791186272
#>     Attrib V52    0.05769539889098954
#>     Attrib V53    0.09540106102264537
#>     Attrib V54    0.025355312161882613
#>     Attrib V55    0.10859988636219876
#>     Attrib V56    0.12011999125230904
#>     Attrib V57    0.04904756162797276
#>     Attrib V58    0.09225995390311632
#>     Attrib V59    0.12259095777997607
#>     Attrib V6    0.03758115942340714
#>     Attrib V60    0.14550993929802009
#>     Attrib V7    0.08435922482508079
#>     Attrib V8    0.09565297572207915
#>     Attrib V9    0.06823166826270677
#> Sigmoid Node 19
#>     Inputs    Weights
#>     Threshold    0.359174980395487
#>     Attrib V1    0.102079572395716
#>     Attrib V10    0.11569017186554587
#>     Attrib V11    0.645381273047124
#>     Attrib V12    0.7413257973047449
#>     Attrib V13    0.09467043833178446
#>     Attrib V14    -0.2191341118588266
#>     Attrib V15    -0.23852744469621776
#>     Attrib V16    -0.058780150456858415
#>     Attrib V17    -0.1253344891028218
#>     Attrib V18    -0.32296530010598395
#>     Attrib V19    -0.28282057330106836
#>     Attrib V2    -0.020249099871673136
#>     Attrib V20    -0.36091206802847725
#>     Attrib V21    -0.08507310163916963
#>     Attrib V22    -0.20471452008248858
#>     Attrib V23    -0.2502599720132744
#>     Attrib V24    0.30195219035970283
#>     Attrib V25    0.05104204288240134
#>     Attrib V26    0.42094445621972393
#>     Attrib V27    0.7260168575531248
#>     Attrib V28    0.5715880476234266
#>     Attrib V29    0.379736848266553
#>     Attrib V3    -0.39665601093674374
#>     Attrib V30    0.3018622447180133
#>     Attrib V31    -0.39164733375883803
#>     Attrib V32    0.05996850462477962
#>     Attrib V33    -0.11550474820022383
#>     Attrib V34    -0.02576846510275739
#>     Attrib V35    0.012579268387422059
#>     Attrib V36    -0.28779695166339025
#>     Attrib V37    -0.4396496258037358
#>     Attrib V38    -0.32425295925322867
#>     Attrib V39    0.05496174304367203
#>     Attrib V4    0.6594812270665549
#>     Attrib V40    0.07825458464791861
#>     Attrib V41    0.30224961725838617
#>     Attrib V42    -0.07816904083432355
#>     Attrib V43    0.11165599138204649
#>     Attrib V44    0.5019516315416253
#>     Attrib V45    0.3870850437197391
#>     Attrib V46    0.3926448983813086
#>     Attrib V47    0.15377918029693527
#>     Attrib V48    0.360687462620116
#>     Attrib V49    0.47142982321968574
#>     Attrib V5    0.14795106644968734
#>     Attrib V50    -0.601011194438313
#>     Attrib V51    0.04816217374350493
#>     Attrib V52    0.23105731944239383
#>     Attrib V53    0.3920328973781998
#>     Attrib V54    0.33566653974299127
#>     Attrib V55    -0.4940628537897575
#>     Attrib V56    -0.5049524349044997
#>     Attrib V57    -0.23094223641153225
#>     Attrib V58    0.4623851170398715
#>     Attrib V59    0.6447446380242311
#>     Attrib V6    -0.01789956089860655
#>     Attrib V60    0.10814861815733832
#>     Attrib V7    -0.4089665314022578
#>     Attrib V8    0.10429492777260783
#>     Attrib V9    0.43621265811484056
#> Sigmoid Node 20
#>     Inputs    Weights
#>     Threshold    0.32941584254021705
#>     Attrib V1    0.2892530768604737
#>     Attrib V10    0.3909635079536001
#>     Attrib V11    0.954510548718501
#>     Attrib V12    1.0700222778786945
#>     Attrib V13    0.25018196788364666
#>     Attrib V14    -0.31464606269177336
#>     Attrib V15    -0.5042462510807058
#>     Attrib V16    -0.20798911008941628
#>     Attrib V17    -0.23310844600957892
#>     Attrib V18    -0.46095236445629134
#>     Attrib V19    -0.4064135600976238
#>     Attrib V2    0.03572533236938743
#>     Attrib V20    -0.4038574770796353
#>     Attrib V21    0.1684692394798139
#>     Attrib V22    0.008061806673948622
#>     Attrib V23    -0.027347127827927687
#>     Attrib V24    0.516070835932796
#>     Attrib V25    0.11835668720841368
#>     Attrib V26    0.8715731739897417
#>     Attrib V27    1.2134469035951037
#>     Attrib V28    0.8685996878095987
#>     Attrib V29    0.7844489684101786
#>     Attrib V3    -0.46099850822122057
#>     Attrib V30    0.5941075051024575
#>     Attrib V31    -0.5387769138843078
#>     Attrib V32    -0.12845653796175782
#>     Attrib V33    -0.5266795109384454
#>     Attrib V34    -0.2524534790505942
#>     Attrib V35    -0.08407324147725853
#>     Attrib V36    -0.279906435017877
#>     Attrib V37    -0.22488645243753883
#>     Attrib V38    -0.19475565835820327
#>     Attrib V39    0.18278214134531676
#>     Attrib V4    0.9217242991112069
#>     Attrib V40    0.10621879766043578
#>     Attrib V41    0.5781194877713034
#>     Attrib V42    -0.26052615152939257
#>     Attrib V43    0.14370226420850093
#>     Attrib V44    0.7905177452460342
#>     Attrib V45    0.517765035628035
#>     Attrib V46    0.5677668016735324
#>     Attrib V47    0.3857409124020637
#>     Attrib V48    0.6058804740648505
#>     Attrib V49    0.6175190698356108
#>     Attrib V5    0.4050263248232617
#>     Attrib V50    -0.654578939567391
#>     Attrib V51    0.4271864317138297
#>     Attrib V52    0.36038411393825204
#>     Attrib V53    0.4105455658122507
#>     Attrib V54    0.44654295681723494
#>     Attrib V55    -0.8308390652427811
#>     Attrib V56    -0.6073554287276822
#>     Attrib V57    -0.4454380932222078
#>     Attrib V58    0.28158733251029416
#>     Attrib V59    0.8234593237091329
#>     Attrib V6    0.1850882598167981
#>     Attrib V60    0.21935665989325626
#>     Attrib V7    -0.5135474374910287
#>     Attrib V8    0.03421431417835629
#>     Attrib V9    0.6631724039260984
#> Sigmoid Node 21
#>     Inputs    Weights
#>     Threshold    -0.24792985348878788
#>     Attrib V1    -0.5299742565967188
#>     Attrib V10    0.07308281106789795
#>     Attrib V11    -0.5675890026752733
#>     Attrib V12    -0.3263927584372033
#>     Attrib V13    0.3303713470253626
#>     Attrib V14    0.396587761388569
#>     Attrib V15    -0.10162389519659136
#>     Attrib V16    -0.31575204730047707
#>     Attrib V17    -0.18550919376677266
#>     Attrib V18    -0.2967074771298004
#>     Attrib V19    -0.3278726304791455
#>     Attrib V2    0.017731156561184735
#>     Attrib V20    -0.3206243961443759
#>     Attrib V21    -0.41912002708815776
#>     Attrib V22    -0.571833955341595
#>     Attrib V23    -0.4431828658877621
#>     Attrib V24    -0.313791552019169
#>     Attrib V25    0.3261208215482103
#>     Attrib V26    0.8960678764110908
#>     Attrib V27    0.7648946385231677
#>     Attrib V28    0.607867049423368
#>     Attrib V29    0.48625948102716304
#>     Attrib V3    0.7893258206906155
#>     Attrib V30    0.29519799036065275
#>     Attrib V31    1.26360961937643
#>     Attrib V32    -0.49409153426637786
#>     Attrib V33    -0.6998871739525271
#>     Attrib V34    0.030702529137768046
#>     Attrib V35    0.4054120839354961
#>     Attrib V36    0.704237427110666
#>     Attrib V37    1.4112174771901387
#>     Attrib V38    0.759628166074917
#>     Attrib V39    -0.0820366292248733
#>     Attrib V4    0.16141410039078302
#>     Attrib V40    -0.17856169171130182
#>     Attrib V41    -0.32409769974769415
#>     Attrib V42    -0.5988742203690556
#>     Attrib V43    -0.846534306697629
#>     Attrib V44    -1.106091463874494
#>     Attrib V45    -0.38193048551759345
#>     Attrib V46    -0.20580753780355598
#>     Attrib V47    -0.2109317271625957
#>     Attrib V48    -0.29530488361768564
#>     Attrib V49    -0.44578089098831564
#>     Attrib V5    0.3283124239978101
#>     Attrib V50    0.6458869272495765
#>     Attrib V51    0.28935296059569937
#>     Attrib V52    -0.39818973994652385
#>     Attrib V53    -0.34582139637251563
#>     Attrib V54    -0.43594298254106156
#>     Attrib V55    0.847857664718415
#>     Attrib V56    0.12762413029095335
#>     Attrib V57    0.2340440299990755
#>     Attrib V58    -1.044423664443804
#>     Attrib V59    -0.8854301775271218
#>     Attrib V6    0.32187903690991626
#>     Attrib V60    0.0038794548422846084
#>     Attrib V7    0.23730334262795547
#>     Attrib V8    -0.4455926883303352
#>     Attrib V9    -0.6408225371576634
#> Sigmoid Node 22
#>     Inputs    Weights
#>     Threshold    0.0327979643499464
#>     Attrib V1    0.24782578178936054
#>     Attrib V10    -0.16737758372175005
#>     Attrib V11    0.027208881851834038
#>     Attrib V12    -0.04632839276700499
#>     Attrib V13    -0.22812284559786153
#>     Attrib V14    -0.04793654043094518
#>     Attrib V15    0.09767699731157278
#>     Attrib V16    0.228040955348454
#>     Attrib V17    0.11221389439401579
#>     Attrib V18    0.09992108752062141
#>     Attrib V19    0.07935096585106882
#>     Attrib V2    0.075813713989415
#>     Attrib V20    0.20050159934428533
#>     Attrib V21    0.2268255879767407
#>     Attrib V22    0.07833900280537634
#>     Attrib V23    -0.026028384520084612
#>     Attrib V24    0.0541357470979203
#>     Attrib V25    -0.26376608741276913
#>     Attrib V26    -0.4254715664136563
#>     Attrib V27    -0.3668349815484313
#>     Attrib V28    -0.3803725438057166
#>     Attrib V29    -0.236710559607423
#>     Attrib V3    -0.14409375110457434
#>     Attrib V30    -0.12435499404314326
#>     Attrib V31    -0.3717194586086658
#>     Attrib V32    0.13489545224268945
#>     Attrib V33    0.1945949925551582
#>     Attrib V34    0.019608877192942936
#>     Attrib V35    -0.13933339810973003
#>     Attrib V36    -0.25668770017709264
#>     Attrib V37    -0.4707977936983288
#>     Attrib V38    -0.2786334860764827
#>     Attrib V39    0.006913066749473462
#>     Attrib V4    0.05889167143435729
#>     Attrib V40    0.08618211862964682
#>     Attrib V41    0.03161521034590184
#>     Attrib V42    0.111267256641009
#>     Attrib V43    0.267442442643101
#>     Attrib V44    0.27687883197984914
#>     Attrib V45    0.033786770030197574
#>     Attrib V46    0.045690934332658494
#>     Attrib V47    -0.05529180554124054
#>     Attrib V48    0.12104382836375223
#>     Attrib V49    0.13995040958523058
#>     Attrib V5    -0.06309072560270657
#>     Attrib V50    -0.1831767536109637
#>     Attrib V51    -0.0683440882369364
#>     Attrib V52    0.1438462079279629
#>     Attrib V53    0.2316579375862227
#>     Attrib V54    0.3621853650640409
#>     Attrib V55    -0.14610822100163534
#>     Attrib V56    0.10898562051976081
#>     Attrib V57    0.05788790469384948
#>     Attrib V58    0.4831976771605857
#>     Attrib V59    0.4647105382120201
#>     Attrib V6    -0.08035121864143883
#>     Attrib V60    0.21586376542236374
#>     Attrib V7    -0.0795266086603157
#>     Attrib V8    0.04501601234849935
#>     Attrib V9    0.18384819987915033
#> Sigmoid Node 23
#>     Inputs    Weights
#>     Threshold    0.25071896772465996
#>     Attrib V1    0.36763356326680774
#>     Attrib V10    -0.2518087756172876
#>     Attrib V11    0.21321788917241308
#>     Attrib V12    -0.0015390143100773473
#>     Attrib V13    -0.42010418189090565
#>     Attrib V14    -0.26331138827571915
#>     Attrib V15    0.19802024364441365
#>     Attrib V16    0.32929275715900747
#>     Attrib V17    0.23386593926357704
#>     Attrib V18    0.2402146232067231
#>     Attrib V19    0.2817465596720103
#>     Attrib V2    -0.07516908327272456
#>     Attrib V20    0.3594033293566418
#>     Attrib V21    0.4731791463906285
#>     Attrib V22    0.4127095055346407
#>     Attrib V23    0.29469061745316594
#>     Attrib V24    0.1475776186438312
#>     Attrib V25    -0.3613203209720943
#>     Attrib V26    -0.7794317804550103
#>     Attrib V27    -0.7522533666054432
#>     Attrib V28    -0.6107858111455042
#>     Attrib V29    -0.5121473286902118
#>     Attrib V3    -0.49291392612296553
#>     Attrib V30    -0.22593418334529974
#>     Attrib V31    -0.9894279894816338
#>     Attrib V32    0.36700116509885905
#>     Attrib V33    0.6426698859700368
#>     Attrib V34    0.15266582235479167
#>     Attrib V35    -0.12779074886746125
#>     Attrib V36    -0.3919401232247231
#>     Attrib V37    -0.9843261972637556
#>     Attrib V38    -0.5621489138693653
#>     Attrib V39    0.08724463281585125
#>     Attrib V4    -0.14752644241922314
#>     Attrib V40    0.14066507878287535
#>     Attrib V41    0.17820184742420028
#>     Attrib V42    0.33006319866417083
#>     Attrib V43    0.6787447075201559
#>     Attrib V44    0.8676567846712488
#>     Attrib V45    0.30001158515654747
#>     Attrib V46    0.019699216630249088
#>     Attrib V47    0.019721157037495454
#>     Attrib V48    0.1574392438846649
#>     Attrib V49    0.27525932807646164
#>     Attrib V5    -0.3947536376055245
#>     Attrib V50    -0.4656768505398616
#>     Attrib V51    -0.2539663432789687
#>     Attrib V52    0.29817472723835137
#>     Attrib V53    0.3990927835933318
#>     Attrib V54    0.5806317142654784
#>     Attrib V55    -0.5839715681197355
#>     Attrib V56    0.14937320526637757
#>     Attrib V57    -0.08690921020203192
#>     Attrib V58    0.8741435884159063
#>     Attrib V59    0.8885166248760422
#>     Attrib V6    -0.2927410963120507
#>     Attrib V60    0.15958654422984006
#>     Attrib V7    -0.1304886380107685
#>     Attrib V8    0.32106404038150455
#>     Attrib V9    0.49440322163669104
#> Sigmoid Node 24
#>     Inputs    Weights
#>     Threshold    -0.24643121945520374
#>     Attrib V1    -0.479281412703648
#>     Attrib V10    -0.054713880370913875
#>     Attrib V11    -0.6269958148822242
#>     Attrib V12    -0.4415725135948895
#>     Attrib V13    0.17705503960498634
#>     Attrib V14    0.4068027808569357
#>     Attrib V15    0.053996675339307285
#>     Attrib V16    -0.22602932973471362
#>     Attrib V17    -0.0924664007048365
#>     Attrib V18    -0.1833314513795125
#>     Attrib V19    -0.1908286587405309
#>     Attrib V2    0.012554512791625077
#>     Attrib V20    -0.21615581584784707
#>     Attrib V21    -0.43040908368894476
#>     Attrib V22    -0.5413059788353174
#>     Attrib V23    -0.3363351642620948
#>     Attrib V24    -0.3346737283426263
#>     Attrib V25    0.2492796200755213
#>     Attrib V26    0.5827543514002915
#>     Attrib V27    0.4294531356697431
#>     Attrib V28    0.4077031737411633
#>     Attrib V29    0.1734942921116711
#>     Attrib V3    0.7651922489942624
#>     Attrib V30    0.07065658420846112
#>     Attrib V31    1.061917708953799
#>     Attrib V32    -0.3188581016121663
#>     Attrib V33    -0.46819077672637877
#>     Attrib V34    0.07735673561349411
#>     Attrib V35    0.3030872035715421
#>     Attrib V36    0.512463884575886
#>     Attrib V37    0.9211787352843979
#>     Attrib V38    0.5433753730237394
#>     Attrib V39    -0.15448017417847348
#>     Attrib V4    0.01716224644150762
#>     Attrib V40    -0.1257398360027093
#>     Attrib V41    -0.3380718499295164
#>     Attrib V42    -0.3550848706121074
#>     Attrib V43    -0.6164080209655963
#>     Attrib V44    -1.0416651851680365
#>     Attrib V45    -0.4103226133872832
#>     Attrib V46    -0.22749372846885837
#>     Attrib V47    -0.15348505831957843
#>     Attrib V48    -0.2852308293272098
#>     Attrib V49    -0.41046052283164486
#>     Attrib V5    0.17127809762753662
#>     Attrib V50    0.6856852069752327
#>     Attrib V51    0.16084252216953354
#>     Attrib V52    -0.31720233554099614
#>     Attrib V53    -0.25661084710589627
#>     Attrib V54    -0.3574169349317991
#>     Attrib V55    0.9001979253764582
#>     Attrib V56    0.3012908447624856
#>     Attrib V57    0.3462635047589347
#>     Attrib V58    -0.7900910401924601
#>     Attrib V59    -0.7717833053348007
#>     Attrib V6    0.2536181060210187
#>     Attrib V60    -0.05042228687095498
#>     Attrib V7    0.24603961029914023
#>     Attrib V8    -0.2432830104032572
#>     Attrib V9    -0.5846538288522644
#> Sigmoid Node 25
#>     Inputs    Weights
#>     Threshold    0.46847381703634916
#>     Attrib V1    0.3141659374400745
#>     Attrib V10    0.5412395990971514
#>     Attrib V11    1.2702155210040686
#>     Attrib V12    1.4233761863204528
#>     Attrib V13    0.3730273695749061
#>     Attrib V14    -0.373621030683007
#>     Attrib V15    -0.8572494838163333
#>     Attrib V16    -0.44227007241249733
#>     Attrib V17    -0.4718780876776294
#>     Attrib V18    -0.7933152001626552
#>     Attrib V19    -0.7893938913661527
#>     Attrib V2    0.12369929952978935
#>     Attrib V20    -0.5502311409683048
#>     Attrib V21    0.26889573453638654
#>     Attrib V22    -0.05155182682743148
#>     Attrib V23    -0.09113894830457894
#>     Attrib V24    0.5871050204454614
#>     Attrib V25    0.03759992628539308
#>     Attrib V26    1.292452875024677
#>     Attrib V27    1.7168946000810887
#>     Attrib V28    1.2054490700040643
#>     Attrib V29    1.0723270652364947
#>     Attrib V3    -0.19367611823659028
#>     Attrib V30    0.7815911384693723
#>     Attrib V31    -0.8268416214798161
#>     Attrib V32    -0.31306854189275257
#>     Attrib V33    -0.8161783189253281
#>     Attrib V34    -0.3051136374834909
#>     Attrib V35    -0.10705514651059712
#>     Attrib V36    -0.3784187755677577
#>     Attrib V37    -0.017539038077714075
#>     Attrib V38    -0.017457465197339175
#>     Attrib V39    0.327806662030109
#>     Attrib V4    1.5051514188895276
#>     Attrib V40    0.0932371251071848
#>     Attrib V41    0.7799364393473599
#>     Attrib V42    -0.395797153568746
#>     Attrib V43    -0.07761003975539801
#>     Attrib V44    0.7851745293550432
#>     Attrib V45    0.6393044015303911
#>     Attrib V46    0.7866002091375793
#>     Attrib V47    0.4603867475995098
#>     Attrib V48    0.7740731998040443
#>     Attrib V49    0.9195251576655668
#>     Attrib V5    0.5195120916380833
#>     Attrib V50    -0.8358137341449309
#>     Attrib V51    0.5712413405929551
#>     Attrib V52    0.5015987770937869
#>     Attrib V53    0.6208492916858478
#>     Attrib V54    0.6841655709568198
#>     Attrib V55    -1.015889372207727
#>     Attrib V56    -0.7827039997722978
#>     Attrib V57    -0.4179780366314229
#>     Attrib V58    0.13890853634337605
#>     Attrib V59    1.0074978858157784
#>     Attrib V6    0.3300954643614507
#>     Attrib V60    0.3171589517393625
#>     Attrib V7    -0.6030958180724246
#>     Attrib V8    0.14324724492630003
#>     Attrib V9    0.8477872065614722
#> Sigmoid Node 26
#>     Inputs    Weights
#>     Threshold    -0.13189800778223135
#>     Attrib V1    0.14491709218230303
#>     Attrib V10    -0.07319513682919891
#>     Attrib V11    0.030164511406065655
#>     Attrib V12    0.05753578635008183
#>     Attrib V13    -0.05572858182010395
#>     Attrib V14    0.0513672331067792
#>     Attrib V15    0.04764342413213195
#>     Attrib V16    0.07011984218665854
#>     Attrib V17    0.04992758474922205
#>     Attrib V18    -0.03352502890370869
#>     Attrib V19    0.045681449066672125
#>     Attrib V2    0.07550121978471339
#>     Attrib V20    0.03269578973553932
#>     Attrib V21    0.065460357676563
#>     Attrib V22    -0.053613192859744876
#>     Attrib V23    -0.07678456176982473
#>     Attrib V24    -0.024103991383011267
#>     Attrib V25    -0.09186011546539098
#>     Attrib V26    -0.10405091198703183
#>     Attrib V27    -0.016993588524224442
#>     Attrib V28    -0.027428449867072158
#>     Attrib V29    -0.037306081082107874
#>     Attrib V3    -0.045893790620142136
#>     Attrib V30    -0.028290942253606035
#>     Attrib V31    -0.2070888498668009
#>     Attrib V32    -0.005872303842461739
#>     Attrib V33    0.08299567053843576
#>     Attrib V34    0.01753926583490934
#>     Attrib V35    0.0413370589596672
#>     Attrib V36    -0.030937190393252822
#>     Attrib V37    -0.13324331222118405
#>     Attrib V38    -0.11167274576788846
#>     Attrib V39    0.07658010531981156
#>     Attrib V4    0.14371018737097996
#>     Attrib V40    0.027733115459714037
#>     Attrib V41    0.031815845956892096
#>     Attrib V42    0.06187306331905922
#>     Attrib V43    0.1156987369556722
#>     Attrib V44    0.17586250668827502
#>     Attrib V45    0.09991240098683829
#>     Attrib V46    0.04406797666770798
#>     Attrib V47    0.007629341214174695
#>     Attrib V48    0.11939603110728308
#>     Attrib V49    0.09324542472136949
#>     Attrib V5    -0.012960932227869513
#>     Attrib V50    -0.04086028832702472
#>     Attrib V51    0.020424637942273494
#>     Attrib V52    0.08491336471742462
#>     Attrib V53    0.17005615788418335
#>     Attrib V54    0.19374860122630294
#>     Attrib V55    0.012815388944177194
#>     Attrib V56    0.09791621656026021
#>     Attrib V57    0.07932613578998927
#>     Attrib V58    0.2454408056539639
#>     Attrib V59    0.3142047441827778
#>     Attrib V6    0.029156338967086196
#>     Attrib V60    0.21154818507055126
#>     Attrib V7    -0.07699656026130497
#>     Attrib V8    0.05416446182459047
#>     Attrib V9    0.0759007723851797
#> Sigmoid Node 27
#>     Inputs    Weights
#>     Threshold    0.39186431525550325
#>     Attrib V1    0.20551569083606125
#>     Attrib V10    0.3288969084157509
#>     Attrib V11    0.9006197449634065
#>     Attrib V12    0.9453834813310975
#>     Attrib V13    0.21001084232405817
#>     Attrib V14    -0.35898793400159923
#>     Attrib V15    -0.47114035740469495
#>     Attrib V16    -0.16333895085978883
#>     Attrib V17    -0.2699902169132684
#>     Attrib V18    -0.4309868754635397
#>     Attrib V19    -0.4451663309634487
#>     Attrib V2    0.0078067262657192625
#>     Attrib V20    -0.4708825728181777
#>     Attrib V21    0.05517376461907944
#>     Attrib V22    -0.13420076626410493
#>     Attrib V23    -0.18019203054177269
#>     Attrib V24    0.477959030521862
#>     Attrib V25    0.08386189620794744
#>     Attrib V26    0.8129883857802581
#>     Attrib V27    1.0742006451116681
#>     Attrib V28    0.7454936839067322
#>     Attrib V29    0.5916872517897847
#>     Attrib V3    -0.4083329194836572
#>     Attrib V30    0.4630957233480299
#>     Attrib V31    -0.5196473216879473
#>     Attrib V32    -0.04828319500612539
#>     Attrib V33    -0.41556115214092587
#>     Attrib V34    -0.09273615476475873
#>     Attrib V35    -0.0232380980142033
#>     Attrib V36    -0.2613750232810315
#>     Attrib V37    -0.2667239303452074
#>     Attrib V38    -0.2072971993175601
#>     Attrib V39    0.18383209738663842
#>     Attrib V4    0.8860258073142605
#>     Attrib V40    0.024822585621612714
#>     Attrib V41    0.471425564015177
#>     Attrib V42    -0.24731505904178636
#>     Attrib V43    0.05196395583455965
#>     Attrib V44    0.6837336589102176
#>     Attrib V45    0.5176047165985785
#>     Attrib V46    0.49582955954776353
#>     Attrib V47    0.2936107001302991
#>     Attrib V48    0.5602772636613582
#>     Attrib V49    0.5400553958769648
#>     Attrib V5    0.28177952920489513
#>     Attrib V50    -0.6041952220420892
#>     Attrib V51    0.2766199271944612
#>     Attrib V52    0.280550770984143
#>     Attrib V53    0.4320079211494118
#>     Attrib V54    0.4683899054901055
#>     Attrib V55    -0.6647658111552329
#>     Attrib V56    -0.6338444614276152
#>     Attrib V57    -0.2696756349473604
#>     Attrib V58    0.3338550216273488
#>     Attrib V59    0.7919405768939356
#>     Attrib V6    0.14249177520577844
#>     Attrib V60    0.15942732150793515
#>     Attrib V7    -0.5586736170842671
#>     Attrib V8    0.14750210251278287
#>     Attrib V9    0.6352029078018631
#> Sigmoid Node 28
#>     Inputs    Weights
#>     Threshold    -0.29678270947755164
#>     Attrib V1    -0.652693187501873
#>     Attrib V10    -0.057016099917241686
#>     Attrib V11    -0.8119815664842421
#>     Attrib V12    -0.7085725739029824
#>     Attrib V13    0.1710819721745051
#>     Attrib V14    0.4405669558279438
#>     Attrib V15    0.07712402623303886
#>     Attrib V16    -0.150145740684614
#>     Attrib V17    -0.1910645335765905
#>     Attrib V18    -0.172095807608963
#>     Attrib V19    -0.24814455209727057
#>     Attrib V2    -0.07301048875668664
#>     Attrib V20    -0.16487324264073977
#>     Attrib V21    -0.3415538064836345
#>     Attrib V22    -0.5425205422418468
#>     Attrib V23    -0.44406722266806986
#>     Attrib V24    -0.37448078584857225
#>     Attrib V25    0.2193066203231156
#>     Attrib V26    0.6050813682064959
#>     Attrib V27    0.4696308204927235
#>     Attrib V28    0.38606217703184464
#>     Attrib V29    0.126201748477403
#>     Attrib V3    0.9472753366153209
#>     Attrib V30    0.11072596127945247
#>     Attrib V31    1.1346467153889814
#>     Attrib V32    -0.4158938140531952
#>     Attrib V33    -0.4660404054438198
#>     Attrib V34    0.259676866196262
#>     Attrib V35    0.5214816943601842
#>     Attrib V36    0.7581162970112337
#>     Attrib V37    1.1496457289593505
#>     Attrib V38    0.7717645651240084
#>     Attrib V39    -0.11637911745609684
#>     Attrib V4    0.003995717789480105
#>     Attrib V40    -0.21142087242309796
#>     Attrib V41    -0.42627044683131093
#>     Attrib V42    -0.4623683261079296
#>     Attrib V43    -0.7835763274013188
#>     Attrib V44    -1.1782963421814898
#>     Attrib V45    -0.3785317215801963
#>     Attrib V46    -0.31906642628144677
#>     Attrib V47    -0.34115194871355226
#>     Attrib V48    -0.3259898420153216
#>     Attrib V49    -0.4645178741227008
#>     Attrib V5    0.11833669869178931
#>     Attrib V50    0.7609812971671234
#>     Attrib V51    0.15668588493134086
#>     Attrib V52    -0.41818825003407434
#>     Attrib V53    -0.27789557593934244
#>     Attrib V54    -0.2048443649227284
#>     Attrib V55    1.0564923201754965
#>     Attrib V56    0.46159952970531326
#>     Attrib V57    0.3509825586341149
#>     Attrib V58    -0.8844584837490184
#>     Attrib V59    -0.8093571461533744
#>     Attrib V6    0.2533422531297739
#>     Attrib V60    0.02107584301887153
#>     Attrib V7    0.39445902266238564
#>     Attrib V8    -0.166055613666991
#>     Attrib V9    -0.5867496826064225
#> Sigmoid Node 29
#>     Inputs    Weights
#>     Threshold    0.017034177905104222
#>     Attrib V1    0.147434757643388
#>     Attrib V10    -0.14152070113191687
#>     Attrib V11    0.12845252301249085
#>     Attrib V12    0.06930376850730728
#>     Attrib V13    -0.12239062165954132
#>     Attrib V14    -0.01040925638606669
#>     Attrib V15    0.07588251822955579
#>     Attrib V16    0.10610142456878147
#>     Attrib V17    0.05361299621242991
#>     Attrib V18    0.06059541455212592
#>     Attrib V19    0.03398029587217842
#>     Attrib V2    0.027614526865805608
#>     Attrib V20    0.16739458312586536
#>     Attrib V21    0.2238788251103643
#>     Attrib V22    0.11199132038019026
#>     Attrib V23    -0.018870346981217784
#>     Attrib V24    0.09369747597216958
#>     Attrib V25    -0.08767296768446237
#>     Attrib V26    -0.2360579177204082
#>     Attrib V27    -0.17387463566408717
#>     Attrib V28    -0.1854513576713546
#>     Attrib V29    -0.10150178956325201
#>     Attrib V3    -0.10093785563846752
#>     Attrib V30    -0.11810480733149742
#>     Attrib V31    -0.3396680333474793
#>     Attrib V32    0.10742382178710971
#>     Attrib V33    0.1499359119226084
#>     Attrib V34    0.04153160940645632
#>     Attrib V35    -0.053375467851287405
#>     Attrib V36    -0.19488807832147323
#>     Attrib V37    -0.35193121156956647
#>     Attrib V38    -0.21157939488154975
#>     Attrib V39    0.059113536080237186
#>     Attrib V4    0.059813097339999344
#>     Attrib V40    0.04843086819755362
#>     Attrib V41    0.09601455073081624
#>     Attrib V42    0.05895750937654573
#>     Attrib V43    0.23439592377088284
#>     Attrib V44    0.24462941574621377
#>     Attrib V45    0.15556956353785734
#>     Attrib V46    0.06543707259494358
#>     Attrib V47    0.03735643152992499
#>     Attrib V48    0.080799915039616
#>     Attrib V49    0.11517822608097157
#>     Attrib V5    -0.07477360509944747
#>     Attrib V50    -0.1234926423772199
#>     Attrib V51    0.00714959104051913
#>     Attrib V52    0.16874360678961478
#>     Attrib V53    0.21753625195650358
#>     Attrib V54    0.2726651132218834
#>     Attrib V55    -0.09811196154253178
#>     Attrib V56    0.06069444198416084
#>     Attrib V57    0.010411554898973836
#>     Attrib V58    0.3358209518889232
#>     Attrib V59    0.3833822674701853
#>     Attrib V6    -0.043599849231890496
#>     Attrib V60    0.16685887848160058
#>     Attrib V7    -0.11020423749720812
#>     Attrib V8    0.07317353707791173
#>     Attrib V9    0.16305196370246464
#> Sigmoid Node 30
#>     Inputs    Weights
#>     Threshold    -0.15371684699416788
#>     Attrib V1    0.06334797522038425
#>     Attrib V10    0.13319414836361834
#>     Attrib V11    0.01564769521143315
#>     Attrib V12    0.026668010358164726
#>     Attrib V13    0.07310763688156843
#>     Attrib V14    0.07987873069710835
#>     Attrib V15    0.09141782319825181
#>     Attrib V16    0.05208804309266892
#>     Attrib V17    0.08288821805231107
#>     Attrib V18    0.010478714207426123
#>     Attrib V19    -0.05345673858559469
#>     Attrib V2    0.10341575612167075
#>     Attrib V20    -0.10906502877836347
#>     Attrib V21    -0.08730512233909384
#>     Attrib V22    -0.09844546515416859
#>     Attrib V23    -0.07010234282224584
#>     Attrib V24    -0.11522328130336336
#>     Attrib V25    -0.01919683350722882
#>     Attrib V26    -0.06178081453670312
#>     Attrib V27    -0.11265820076417428
#>     Attrib V28    -0.04475070216112581
#>     Attrib V29    -0.07983999734729516
#>     Attrib V3    0.11538683648943317
#>     Attrib V30    0.0028587177275600515
#>     Attrib V31    0.13926044363967316
#>     Attrib V32    -0.0175520328281994
#>     Attrib V33    0.007898570784579742
#>     Attrib V34    0.02990005058140667
#>     Attrib V35    0.12495830093018678
#>     Attrib V36    0.13362078456932597
#>     Attrib V37    0.23957114529738346
#>     Attrib V38    0.11855815801013596
#>     Attrib V39    0.1594096485899606
#>     Attrib V4    0.03295025858481627
#>     Attrib V40    0.12900859273903026
#>     Attrib V41    0.06779641177634244
#>     Attrib V42    0.0972922834030613
#>     Attrib V43    -0.0026656481776439617
#>     Attrib V44    -0.06490538175340174
#>     Attrib V45    0.017952995422076
#>     Attrib V46    0.02557885414990926
#>     Attrib V47    0.025858832321351995
#>     Attrib V48    0.04032846739094594
#>     Attrib V49    -0.021150950061323746
#>     Attrib V5    0.026700416686498734
#>     Attrib V50    0.08871171334818129
#>     Attrib V51    0.03852896938863919
#>     Attrib V52    0.030803448180126515
#>     Attrib V53    0.035203021272149124
#>     Attrib V54    -0.02404367521401265
#>     Attrib V55    0.09108122286727097
#>     Attrib V56    0.14899699999165997
#>     Attrib V57    0.10304867980317436
#>     Attrib V58    0.027126113349807704
#>     Attrib V59    0.027254254913369018
#>     Attrib V6    0.10976116422714338
#>     Attrib V60    0.09401306298090287
#>     Attrib V7    0.08111466314735637
#>     Attrib V8    0.07268255218287346
#>     Attrib V9    0.02342350497039459
#> Sigmoid Node 31
#>     Inputs    Weights
#>     Threshold    0.09934840823942774
#>     Attrib V1    0.32828688294294683
#>     Attrib V10    -0.27989474273082166
#>     Attrib V11    0.059405621084459834
#>     Attrib V12    -0.17495294045240228
#>     Attrib V13    -0.39553928159125773
#>     Attrib V14    -0.15982205592309648
#>     Attrib V15    0.25500622271427215
#>     Attrib V16    0.32263209003166077
#>     Attrib V17    0.19753066889810117
#>     Attrib V18    0.24028318315048847
#>     Attrib V19    0.22942405428083812
#>     Attrib V2    0.06051391249631051
#>     Attrib V20    0.4146623136000705
#>     Attrib V21    0.41520810099944616
#>     Attrib V22    0.3641464140494763
#>     Attrib V23    0.22638120616404933
#>     Attrib V24    0.11250060914676012
#>     Attrib V25    -0.4032129226041389
#>     Attrib V26    -0.8163993398781721
#>     Attrib V27    -0.8287615443528381
#>     Attrib V28    -0.6711353148026363
#>     Attrib V29    -0.5382134901556922
#>     Attrib V3    -0.378977755073016
#>     Attrib V30    -0.29601270151879844
#>     Attrib V31    -0.7921443702545199
#>     Attrib V32    0.3129222600458786
#>     Attrib V33    0.6195771160207059
#>     Attrib V34    0.19830034445740452
#>     Attrib V35    -0.11133336285085697
#>     Attrib V36    -0.39751651757854534
#>     Attrib V37    -0.9071361537327642
#>     Attrib V38    -0.4546195326294365
#>     Attrib V39    0.028210511277504076
#>     Attrib V4    -0.17888934881839386
#>     Attrib V40    0.14894530371488793
#>     Attrib V41    0.08886129309534371
#>     Attrib V42    0.3164984989286366
#>     Attrib V43    0.5716168342916574
#>     Attrib V44    0.6620553426898816
#>     Attrib V45    0.1423080694987059
#>     Attrib V46    -0.00793976790151512
#>     Attrib V47    -0.04075589689431096
#>     Attrib V48    0.13679728676500233
#>     Attrib V49    0.18639163179579205
#>     Attrib V5    -0.3664996573803153
#>     Attrib V50    -0.3211791622451243
#>     Attrib V51    -0.21134745491119197
#>     Attrib V52    0.21059226451303173
#>     Attrib V53    0.3734210076673953
#>     Attrib V54    0.5983175886695713
#>     Attrib V55    -0.3500752212798077
#>     Attrib V56    0.14660920955787965
#>     Attrib V57    0.06779972128541097
#>     Attrib V58    0.764916943717461
#>     Attrib V59    0.7250455248471948
#>     Attrib V6    -0.2476134128058013
#>     Attrib V60    0.2381985626842264
#>     Attrib V7    -0.06999891664541409
#>     Attrib V8    0.30367261321429057
#>     Attrib V9    0.3812192832680372
#> Sigmoid Node 32
#>     Inputs    Weights
#>     Threshold    -0.030274662588017656
#>     Attrib V1    0.18893637455622272
#>     Attrib V10    -0.16097631893801956
#>     Attrib V11    0.05953047467065123
#>     Attrib V12    0.009138513587240604
#>     Attrib V13    -0.14019851883661466
#>     Attrib V14    0.02246126032587855
#>     Attrib V15    0.10913720766768462
#>     Attrib V16    0.15226832482869615
#>     Attrib V17    0.038358851102020274
#>     Attrib V18    0.10952327257667398
#>     Attrib V19    0.00942027480271847
#>     Attrib V2    0.038415228859795474
#>     Attrib V20    0.11664931265078295
#>     Attrib V21    0.17513790323672151
#>     Attrib V22    0.02767201167990189
#>     Attrib V23    -0.007998351438752351
#>     Attrib V24    -0.005683238827639444
#>     Attrib V25    -0.20689846681204013
#>     Attrib V26    -0.22889098218244636
#>     Attrib V27    -0.16780465381124163
#>     Attrib V28    -0.13831404176487097
#>     Attrib V29    -0.12793595315867634
#>     Attrib V3    -0.05385836297918129
#>     Attrib V30    -0.03225695073143205
#>     Attrib V31    -0.3385259597454431
#>     Attrib V32    0.04372564136918354
#>     Attrib V33    0.1384414648571889
#>     Attrib V34    0.025015327566857225
#>     Attrib V35    -0.06549527754788456
#>     Attrib V36    -0.11728440069523226
#>     Attrib V37    -0.3141765451338322
#>     Attrib V38    -0.20763712552901165
#>     Attrib V39    0.06084832968715779
#>     Attrib V4    0.052395780314377645
#>     Attrib V40    0.02204522841331729
#>     Attrib V41    0.01643906585177201
#>     Attrib V42    0.10455744740869187
#>     Attrib V43    0.11893845049156945
#>     Attrib V44    0.2427542321462543
#>     Attrib V45    0.1344111976186832
#>     Attrib V46    0.054493014509459814
#>     Attrib V47    7.230591941289048E-4
#>     Attrib V48    0.04774680841598229
#>     Attrib V49    0.14906987665341226
#>     Attrib V5    -0.02283103639370371
#>     Attrib V50    -0.14486802341430718
#>     Attrib V51    0.009337378349389469
#>     Attrib V52    0.1480232211285835
#>     Attrib V53    0.2192949222678554
#>     Attrib V54    0.2247505137620531
#>     Attrib V55    -0.09694708780475614
#>     Attrib V56    0.05407622465170399
#>     Attrib V57    0.025036358449170737
#>     Attrib V58    0.3779313040859982
#>     Attrib V59    0.3512725752980404
#>     Attrib V6    -0.02640785762370623
#>     Attrib V60    0.15815145882013718
#>     Attrib V7    -0.07380530922003911
#>     Attrib V8    0.09037802699460962
#>     Attrib V9    0.14720149428134272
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
#>  0.2028986 
```
