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
#>     Threshold    0.47293108294232283
#>     Node 2    1.9625722828018848
#>     Node 3    1.2814942181308313
#>     Node 4    0.7490963744217557
#>     Node 5    -2.2370560285743557
#>     Node 6    0.37009032009163007
#>     Node 7    3.5346764883650814
#>     Node 8    1.366329393418629
#>     Node 9    3.2682731542641843
#>     Node 10    -2.508177263488677
#>     Node 11    1.1081725206155675
#>     Node 12    2.0704410117092356
#>     Node 13    0.7020681092846569
#>     Node 14    1.7807856919600114
#>     Node 15    -1.7005221995324995
#>     Node 16    0.14051042793792998
#>     Node 17    -0.5248004494216939
#>     Node 18    -0.007159784962789703
#>     Node 19    1.9318856026516824
#>     Node 20    1.9146742020557754
#>     Node 21    -2.240101437692331
#>     Node 22    0.4458252481658894
#>     Node 23    1.4970475488335155
#>     Node 24    -1.095086153874931
#>     Node 25    4.085268875031108
#>     Node 26    -1.2642038910124846
#>     Node 27    1.6678043004613978
#>     Node 28    -3.9443643452339527
#>     Node 29    1.2249915480843196
#>     Node 30    -0.5732425917290401
#>     Node 31    1.3295478221731991
#>     Node 32    0.2775463191401653
#> Sigmoid Node 1
#>     Inputs    Weights
#>     Threshold    -0.45687358551509116
#>     Node 2    -1.9902742959386912
#>     Node 3    -1.2569606909991042
#>     Node 4    -0.713575901285223
#>     Node 5    2.2663819024275442
#>     Node 6    -0.363826388833118
#>     Node 7    -3.540132490011868
#>     Node 8    -1.4059223051498788
#>     Node 9    -3.2799510782643746
#>     Node 10    2.475329814909763
#>     Node 11    -1.0775112469384056
#>     Node 12    -2.121529323225759
#>     Node 13    -0.6579358447245867
#>     Node 14    -1.7021366445218522
#>     Node 15    1.6994555042320245
#>     Node 16    -0.1698563112443406
#>     Node 17    0.5309747432478091
#>     Node 18    0.03228021754796275
#>     Node 19    -1.937665229050248
#>     Node 20    -1.8790881013913578
#>     Node 21    2.295710288284013
#>     Node 22    -0.505252148300632
#>     Node 23    -1.531753661826721
#>     Node 24    1.0779970666688834
#>     Node 25    -4.082246750091876
#>     Node 26    1.182499534783825
#>     Node 27    -1.694111669581024
#>     Node 28    3.9294704011914927
#>     Node 29    -1.263931943023792
#>     Node 30    0.6291744791790519
#>     Node 31    -1.268351000198233
#>     Node 32    -0.3049965774014321
#> Sigmoid Node 2
#>     Inputs    Weights
#>     Threshold    -0.3193822579886552
#>     Attrib V1    0.2797630967595866
#>     Attrib V10    -0.28381247045110913
#>     Attrib V11    -0.27930550434710455
#>     Attrib V12    -0.7457947976931255
#>     Attrib V13    -0.2519603052563584
#>     Attrib V14    0.38699696485315843
#>     Attrib V15    0.6084072133115803
#>     Attrib V16    0.5430043264459372
#>     Attrib V17    0.23126898320391157
#>     Attrib V18    0.12690828930776377
#>     Attrib V19    0.1730362790474084
#>     Attrib V2    0.23076983763711156
#>     Attrib V20    0.24836141717726973
#>     Attrib V21    0.1853984707489112
#>     Attrib V22    0.291613554844866
#>     Attrib V23    0.20156254784018574
#>     Attrib V24    -0.2520447185572794
#>     Attrib V25    -0.7863975092262622
#>     Attrib V26    -1.3515861446851873
#>     Attrib V27    -0.7494277616616789
#>     Attrib V28    -0.3403843126641399
#>     Attrib V29    0.15937323424799013
#>     Attrib V3    0.008272961431302512
#>     Attrib V30    -0.10068860437169273
#>     Attrib V31    -1.4307518076611097
#>     Attrib V32    0.13191085602318992
#>     Attrib V33    0.5336490416225395
#>     Attrib V34    -0.4088191797829813
#>     Attrib V35    -0.4022026767948636
#>     Attrib V36    -0.6921541679006631
#>     Attrib V37    -0.26396867415812925
#>     Attrib V38    0.5488595123419101
#>     Attrib V39    -0.22756036442765656
#>     Attrib V4    0.2819514597212208
#>     Attrib V40    -0.5727916770069666
#>     Attrib V41    -0.17458954656395897
#>     Attrib V42    0.40883840231889906
#>     Attrib V43    0.3347812238263051
#>     Attrib V44    0.5086434605507254
#>     Attrib V45    0.30625406193425303
#>     Attrib V46    0.002538620825308128
#>     Attrib V47    -0.020601749122559736
#>     Attrib V48    0.1909042879541837
#>     Attrib V49    0.1254263746528806
#>     Attrib V5    0.010568644787309808
#>     Attrib V50    -0.5717022671413624
#>     Attrib V51    0.02272086746346555
#>     Attrib V52    0.2712255773086178
#>     Attrib V53    0.19929471091993187
#>     Attrib V54    0.7743608807882738
#>     Attrib V55    0.38112863605552183
#>     Attrib V56    0.29926108585453043
#>     Attrib V57    -0.09695261614071404
#>     Attrib V58    0.4383394362287232
#>     Attrib V59    0.6012063586490951
#>     Attrib V6    -0.5858015267157953
#>     Attrib V60    0.25111617746288367
#>     Attrib V7    -0.29111098792283563
#>     Attrib V8    -0.043699641350878594
#>     Attrib V9    -0.13985837577070187
#> Sigmoid Node 3
#>     Inputs    Weights
#>     Threshold    -0.22340250902902667
#>     Attrib V1    0.15125626118428961
#>     Attrib V10    -0.17769110728883636
#>     Attrib V11    -0.10324984478843913
#>     Attrib V12    -0.3226908399739921
#>     Attrib V13    -0.10110519558010735
#>     Attrib V14    0.1880577062950812
#>     Attrib V15    0.35177603860813356
#>     Attrib V16    0.24501206505730647
#>     Attrib V17    0.12976098459928
#>     Attrib V18    0.0276860770222357
#>     Attrib V19    0.17897560742532737
#>     Attrib V2    0.17131560087435202
#>     Attrib V20    0.09414514165287145
#>     Attrib V21    -0.05676545536384096
#>     Attrib V22    0.11699516378903393
#>     Attrib V23    0.12898176856287
#>     Attrib V24    -0.011335371267924272
#>     Attrib V25    -0.250336697644467
#>     Attrib V26    -0.7056863301697013
#>     Attrib V27    -0.559047946114355
#>     Attrib V28    -0.514768810373361
#>     Attrib V29    -0.29928371115930874
#>     Attrib V3    0.005190882973313366
#>     Attrib V30    -0.15331352875637272
#>     Attrib V31    -0.8204917359155112
#>     Attrib V32    0.22312974414787182
#>     Attrib V33    0.5323038845555121
#>     Attrib V34    -0.14249367400589047
#>     Attrib V35    -0.16620817959188153
#>     Attrib V36    -0.5145738337814898
#>     Attrib V37    -0.26895133149572686
#>     Attrib V38    0.26759601696949303
#>     Attrib V39    -0.18233127152214965
#>     Attrib V4    0.17511376859406158
#>     Attrib V40    -0.37646904199398723
#>     Attrib V41    -0.1318211290503023
#>     Attrib V42    0.21164378232201564
#>     Attrib V43    0.16642187033385172
#>     Attrib V44    0.258083149112881
#>     Attrib V45    0.11892997577861801
#>     Attrib V46    -0.05846394273358303
#>     Attrib V47    0.040868424829449856
#>     Attrib V48    0.21906751215863332
#>     Attrib V49    0.15788756550053282
#>     Attrib V5    -0.03306619610076445
#>     Attrib V50    -0.3806453401405172
#>     Attrib V51    0.0693474045723836
#>     Attrib V52    0.21708048534714758
#>     Attrib V53    0.1748725648131579
#>     Attrib V54    0.6707052478740821
#>     Attrib V55    0.43754946301433006
#>     Attrib V56    0.3144060479143517
#>     Attrib V57    0.016207495861823427
#>     Attrib V58    0.3844290640421958
#>     Attrib V59    0.4494863727232619
#>     Attrib V6    -0.46349622482360037
#>     Attrib V60    0.14371454121844027
#>     Attrib V7    -0.30759500224788394
#>     Attrib V8    -0.06822637617987085
#>     Attrib V9    -0.09224534263681629
#> Sigmoid Node 4
#>     Inputs    Weights
#>     Threshold    -0.15358454296726826
#>     Attrib V1    -0.04262641516680076
#>     Attrib V10    -0.047637883026011664
#>     Attrib V11    0.011101767366446974
#>     Attrib V12    -0.1139145178572422
#>     Attrib V13    -0.027325395385798493
#>     Attrib V14    0.027607516580399557
#>     Attrib V15    0.062352455681235736
#>     Attrib V16    0.03699481384239248
#>     Attrib V17    0.03775756243214384
#>     Attrib V18    0.00731655181549435
#>     Attrib V19    0.14032948991545185
#>     Attrib V2    -0.021655096537929675
#>     Attrib V20    0.05268750460636336
#>     Attrib V21    8.679249115194337E-4
#>     Attrib V22    0.0208819588898763
#>     Attrib V23    0.12360252552485268
#>     Attrib V24    0.10223340697721706
#>     Attrib V25    -0.025457843862228473
#>     Attrib V26    -0.26369886308089535
#>     Attrib V27    -0.29495735451967237
#>     Attrib V28    -0.24420978904783092
#>     Attrib V29    -0.1986851040295192
#>     Attrib V3    -0.040964482428018305
#>     Attrib V30    -0.1135453292814067
#>     Attrib V31    -0.41982118103654903
#>     Attrib V32    0.23503952596070915
#>     Attrib V33    0.44651929820502134
#>     Attrib V34    0.074450645795976
#>     Attrib V35    -0.004555973452664548
#>     Attrib V36    -0.3673940828909573
#>     Attrib V37    -0.3060819018557796
#>     Attrib V38    0.03182384671921437
#>     Attrib V39    -0.1823282350898552
#>     Attrib V4    0.03912857391095156
#>     Attrib V40    -0.22194568450121055
#>     Attrib V41    -0.09663077707565336
#>     Attrib V42    0.0677390148402472
#>     Attrib V43    -0.012692621924935598
#>     Attrib V44    0.07706215097463508
#>     Attrib V45    0.07317344947884594
#>     Attrib V46    -0.05139680850161728
#>     Attrib V47    0.03020975195424781
#>     Attrib V48    0.2258154003570979
#>     Attrib V49    0.20123964127358057
#>     Attrib V5    -0.003271328499401887
#>     Attrib V50    -0.26083660352790716
#>     Attrib V51    0.12868699222014815
#>     Attrib V52    0.11856441936597448
#>     Attrib V53    0.11898044945701046
#>     Attrib V54    0.20673398538280682
#>     Attrib V55    0.17274148718912588
#>     Attrib V56    0.09010736155663984
#>     Attrib V57    -0.06901446633889961
#>     Attrib V58    0.14127088540911725
#>     Attrib V59    0.1705356168581634
#>     Attrib V6    -0.3043246413241082
#>     Attrib V60    -0.03693032270261978
#>     Attrib V7    -0.21189076539463672
#>     Attrib V8    -0.10295758731728452
#>     Attrib V9    0.0559984944309078
#> Sigmoid Node 5
#>     Inputs    Weights
#>     Threshold    -0.047480397820951106
#>     Attrib V1    0.08455710452416139
#>     Attrib V10    -0.3811313565361718
#>     Attrib V11    -0.3948559890717232
#>     Attrib V12    -0.11438248564272699
#>     Attrib V13    -0.24302951118804608
#>     Attrib V14    0.39304586690538634
#>     Attrib V15    0.5395674431506599
#>     Attrib V16    0.380283055429584
#>     Attrib V17    0.3585187393485981
#>     Attrib V18    0.21216957688685495
#>     Attrib V19    -0.04939609490846611
#>     Attrib V2    0.15606522028714603
#>     Attrib V20    0.08971442796107246
#>     Attrib V21    -0.028803852510189198
#>     Attrib V22    -0.5549531134313688
#>     Attrib V23    -0.7150476810950246
#>     Attrib V24    -0.664516253150887
#>     Attrib V25    -0.09166850556190496
#>     Attrib V26    0.48357906973775205
#>     Attrib V27    0.19504102281219365
#>     Attrib V28    -0.04174822797592162
#>     Attrib V29    -0.206892630016538
#>     Attrib V3    0.4136494499069876
#>     Attrib V30    -0.05164118468807131
#>     Attrib V31    1.5655302641638131
#>     Attrib V32    -0.5828046683232273
#>     Attrib V33    -1.0359689925538818
#>     Attrib V34    0.09236258186708245
#>     Attrib V35    -0.12081343167958962
#>     Attrib V36    0.8294925177813367
#>     Attrib V37    0.1412386767574997
#>     Attrib V38    -0.8596546129922551
#>     Attrib V39    0.4188373106049383
#>     Attrib V4    -0.05917060812275927
#>     Attrib V40    0.6200004837648485
#>     Attrib V41    -0.5716331580952899
#>     Attrib V42    -0.5084548406045271
#>     Attrib V43    -0.47631314069122277
#>     Attrib V44    -0.746760947572515
#>     Attrib V45    -0.7043125848542711
#>     Attrib V46    -0.682581024447844
#>     Attrib V47    -0.5110023842959929
#>     Attrib V48    -0.7618814039729682
#>     Attrib V49    -0.57276029404461
#>     Attrib V5    0.20386612028042334
#>     Attrib V50    1.1600038828743926
#>     Attrib V51    -0.33372942793924015
#>     Attrib V52    -0.31549108397197123
#>     Attrib V53    0.22734316259398635
#>     Attrib V54    -0.538174262364706
#>     Attrib V55    0.1468042630871402
#>     Attrib V56    0.5418170282716711
#>     Attrib V57    0.5958008516425317
#>     Attrib V58    -0.155714306183352
#>     Attrib V59    -0.19338238832737348
#>     Attrib V6    0.7273325617689472
#>     Attrib V60    0.24034828643888645
#>     Attrib V7    0.7318781310046415
#>     Attrib V8    0.3299009866955681
#>     Attrib V9    -0.6449759216938631
#> Sigmoid Node 6
#>     Inputs    Weights
#>     Threshold    -0.07585638207650755
#>     Attrib V1    0.06341353883942692
#>     Attrib V10    -0.04610912319898161
#>     Attrib V11    0.03334469945185404
#>     Attrib V12    0.02780791954769798
#>     Attrib V13    -0.04076111659267809
#>     Attrib V14    0.0023087067828081636
#>     Attrib V15    -0.003017062331990354
#>     Attrib V16    0.06045487088911719
#>     Attrib V17    0.007453311272245675
#>     Attrib V18    0.04763770772173203
#>     Attrib V19    0.047439960500439096
#>     Attrib V2    0.04723926805886208
#>     Attrib V20    0.02602794199951594
#>     Attrib V21    -0.018689901900536262
#>     Attrib V22    -0.04261459487456721
#>     Attrib V23    0.03746436473969742
#>     Attrib V24    0.10310268030818091
#>     Attrib V25    0.07056502628143166
#>     Attrib V26    -0.10747772141487319
#>     Attrib V27    -0.09549753877732804
#>     Attrib V28    -0.15945472482557194
#>     Attrib V29    -0.14686767223710676
#>     Attrib V3    0.026295006657363906
#>     Attrib V30    -0.06484821719351024
#>     Attrib V31    -0.2204960124082069
#>     Attrib V32    0.1482921055093613
#>     Attrib V33    0.24411668943275025
#>     Attrib V34    0.04823811454228201
#>     Attrib V35    0.03943015998952913
#>     Attrib V36    -0.18843661050395263
#>     Attrib V37    -0.12563184527669663
#>     Attrib V38    0.008631990967707068
#>     Attrib V39    -0.13319315654032463
#>     Attrib V4    0.10176934111139636
#>     Attrib V40    -0.15790824961919817
#>     Attrib V41    -0.007829413750725996
#>     Attrib V42    0.039728126593171015
#>     Attrib V43    -0.007495902548774511
#>     Attrib V44    0.023528454779668948
#>     Attrib V45    0.020844206217115586
#>     Attrib V46    -0.006677252269846166
#>     Attrib V47    0.008876491991226794
#>     Attrib V48    0.07137001255703643
#>     Attrib V49    0.061078234591386615
#>     Attrib V5    0.01644624655272024
#>     Attrib V50    -0.11344343210036754
#>     Attrib V51    0.0812121526749559
#>     Attrib V52    0.05834299099936035
#>     Attrib V53    0.10285224878033414
#>     Attrib V54    0.11715251263315347
#>     Attrib V55    0.10020778794411597
#>     Attrib V56    0.08093187160906262
#>     Attrib V57    0.02623270520846928
#>     Attrib V58    0.11581299450397722
#>     Attrib V59    0.1496416183135278
#>     Attrib V6    -0.07374684930366156
#>     Attrib V60    0.02725163033157299
#>     Attrib V7    -0.10177447510209325
#>     Attrib V8    -0.002723888685959082
#>     Attrib V9    0.05275465740980155
#> Sigmoid Node 7
#>     Inputs    Weights
#>     Threshold    0.3061413060291314
#>     Attrib V1    0.3045029659039137
#>     Attrib V10    1.1088748322992272
#>     Attrib V11    1.0318644275624
#>     Attrib V12    0.7087395314750164
#>     Attrib V13    0.7026465364337329
#>     Attrib V14    -0.21034533894775612
#>     Attrib V15    -0.2857879089930885
#>     Attrib V16    -0.2500779775704564
#>     Attrib V17    -0.457138785748573
#>     Attrib V18    -0.263860855368939
#>     Attrib V19    -0.13548019854101753
#>     Attrib V2    0.15066209652906187
#>     Attrib V20    0.02491339018109529
#>     Attrib V21    0.5592187829384079
#>     Attrib V22    0.49334750370131425
#>     Attrib V23    0.46645748258700637
#>     Attrib V24    0.39240802064832575
#>     Attrib V25    0.051201223036213626
#>     Attrib V26    0.27101083729315717
#>     Attrib V27    1.2477390923611276
#>     Attrib V28    2.1574448945846925
#>     Attrib V29    1.885471623207723
#>     Attrib V3    -0.17614647941675934
#>     Attrib V30    0.46448317430768243
#>     Attrib V31    -1.3512964516009902
#>     Attrib V32    0.10991662922210818
#>     Attrib V33    -0.06007603883492838
#>     Attrib V34    -0.6227552283976213
#>     Attrib V35    0.24608389283749196
#>     Attrib V36    -0.8356743394995211
#>     Attrib V37    0.31971880982548573
#>     Attrib V38    0.38353288599259205
#>     Attrib V39    -0.6222928130301025
#>     Attrib V4    0.12272010805196866
#>     Attrib V40    -0.17867376701065965
#>     Attrib V41    0.9999405169565749
#>     Attrib V42    -0.14595184655204896
#>     Attrib V43    -0.17350861636700987
#>     Attrib V44    0.7539593447541655
#>     Attrib V45    0.8725322361568479
#>     Attrib V46    1.2479717621220232
#>     Attrib V47    0.9817605091213165
#>     Attrib V48    0.6708273851687374
#>     Attrib V49    0.5641635813484449
#>     Attrib V5    0.24160427933509035
#>     Attrib V50    -0.6763367890264342
#>     Attrib V51    0.7522615365986958
#>     Attrib V52    1.0914633774081244
#>     Attrib V53    0.8623504128583677
#>     Attrib V54    0.6738010841885742
#>     Attrib V55    -0.21745566915096484
#>     Attrib V56    -1.1480095284813023
#>     Attrib V57    -0.4643754893305292
#>     Attrib V58    0.0589653196676216
#>     Attrib V59    -0.36929279964746753
#>     Attrib V6    0.3483494825478919
#>     Attrib V60    0.019473305953656456
#>     Attrib V7    0.0717844469725657
#>     Attrib V8    -0.1665734614186187
#>     Attrib V9    0.8717631110374279
#> Sigmoid Node 8
#>     Inputs    Weights
#>     Threshold    -0.1617235538285026
#>     Attrib V1    -0.06416783708541778
#>     Attrib V10    0.08767396407035793
#>     Attrib V11    0.09957734088154688
#>     Attrib V12    -0.2342082092070131
#>     Attrib V13    -0.08130233711016958
#>     Attrib V14    -0.11074304084195519
#>     Attrib V15    0.00844450565861838
#>     Attrib V16    0.15168211718252178
#>     Attrib V17    0.06264077389142807
#>     Attrib V18    0.010173618044536484
#>     Attrib V19    0.3061216446224668
#>     Attrib V2    0.01658384739811344
#>     Attrib V20    0.021484372103059424
#>     Attrib V21    -0.033079138364872286
#>     Attrib V22    0.1586457621223212
#>     Attrib V23    0.2735201543168531
#>     Attrib V24    0.3253497795154901
#>     Attrib V25    0.09566018809284584
#>     Attrib V26    -0.36723197853689793
#>     Attrib V27    -0.38365746760694736
#>     Attrib V28    -0.39024445870724955
#>     Attrib V29    -0.3437482760769357
#>     Attrib V3    -0.14002743022279782
#>     Attrib V30    -0.10008046994952409
#>     Attrib V31    -0.683848582509496
#>     Attrib V32    0.4874208222271444
#>     Attrib V33    0.746148814769761
#>     Attrib V34    0.01652589688541361
#>     Attrib V35    -0.07675442155400053
#>     Attrib V36    -0.644892990781711
#>     Attrib V37    -0.5749004569808206
#>     Attrib V38    0.17456902466133042
#>     Attrib V39    -0.344951440877811
#>     Attrib V4    0.12169725869366947
#>     Attrib V40    -0.42762578908155746
#>     Attrib V41    -0.11544807093897999
#>     Attrib V42    -0.014842787210293423
#>     Attrib V43    -0.014594722580771389
#>     Attrib V44    0.21104817746569351
#>     Attrib V45    0.11401400798114845
#>     Attrib V46    0.06292812523314181
#>     Attrib V47    0.19364829052193896
#>     Attrib V48    0.47331097689319646
#>     Attrib V49    0.40892235097985424
#>     Attrib V5    -0.0540688356058043
#>     Attrib V50    -0.5436035322694308
#>     Attrib V51    0.19521719878934052
#>     Attrib V52    0.23194500253598926
#>     Attrib V53    0.15366179001766583
#>     Attrib V54    0.4307859674653719
#>     Attrib V55    0.17962196552764684
#>     Attrib V56    0.028309249367824703
#>     Attrib V57    -0.1984244611353497
#>     Attrib V58    0.23819895836680294
#>     Attrib V59    0.3035360705035292
#>     Attrib V6    -0.44679458026511953
#>     Attrib V60    0.012750793713462051
#>     Attrib V7    -0.2818157002956748
#>     Attrib V8    -0.10866846177245364
#>     Attrib V9    0.21984254417035545
#> Sigmoid Node 9
#>     Inputs    Weights
#>     Threshold    0.2713778640573997
#>     Attrib V1    0.22147242110994228
#>     Attrib V10    1.132012722140168
#>     Attrib V11    1.1306693119133084
#>     Attrib V12    1.0373981837881985
#>     Attrib V13    0.7881255833211092
#>     Attrib V14    -0.3024788595270641
#>     Attrib V15    -0.4111593094786362
#>     Attrib V16    -0.4034052519123241
#>     Attrib V17    -0.4175337890403504
#>     Attrib V18    -0.2717842456232135
#>     Attrib V19    -0.20716128512461174
#>     Attrib V2    0.08963718119023349
#>     Attrib V20    -0.12153102744181357
#>     Attrib V21    0.3196364484605992
#>     Attrib V22    0.3030648954767398
#>     Attrib V23    0.35400450119600324
#>     Attrib V24    0.5841794464340366
#>     Attrib V25    0.435997027671399
#>     Attrib V26    0.6177924287596485
#>     Attrib V27    1.2569633045583049
#>     Attrib V28    1.7851213555266807
#>     Attrib V29    1.3953398596093702
#>     Attrib V3    -0.19425435303388022
#>     Attrib V30    0.36824127830928755
#>     Attrib V31    -1.149625896314831
#>     Attrib V32    0.17647985728055823
#>     Attrib V33    0.029463493536601208
#>     Attrib V34    -0.3508927377119841
#>     Attrib V35    0.32197495089822714
#>     Attrib V36    -0.7125356424663443
#>     Attrib V37    0.27260009801601276
#>     Attrib V38    0.39173955471857386
#>     Attrib V39    -0.4712154045918802
#>     Attrib V4    0.08404008340834107
#>     Attrib V40    -0.1907578974246955
#>     Attrib V41    0.8568107910060727
#>     Attrib V42    -0.27769022477984584
#>     Attrib V43    -0.12207098859524795
#>     Attrib V44    0.5819664052122161
#>     Attrib V45    0.7267930201879486
#>     Attrib V46    1.1063795371694436
#>     Attrib V47    0.9263407043493664
#>     Attrib V48    0.778541450639962
#>     Attrib V49    0.7031566842730383
#>     Attrib V5    0.17441919845215578
#>     Attrib V50    -0.5571158268677454
#>     Attrib V51    0.8529666229609771
#>     Attrib V52    1.0781900542120004
#>     Attrib V53    0.9959181337235544
#>     Attrib V54    0.6752767979449283
#>     Attrib V55    -0.05312016480405465
#>     Attrib V56    -0.9953965653300915
#>     Attrib V57    -0.41416999375875635
#>     Attrib V58    0.038995491236691694
#>     Attrib V59    -0.3005818656224641
#>     Attrib V6    0.26658777848895937
#>     Attrib V60    -0.09481788477209441
#>     Attrib V7    -0.08224679518250534
#>     Attrib V8    -0.2038607761165577
#>     Attrib V9    0.7989358714559613
#> Sigmoid Node 10
#>     Inputs    Weights
#>     Threshold    0.06468433230218812
#>     Attrib V1    -0.024833941660122406
#>     Attrib V10    -0.622859148864943
#>     Attrib V11    -0.46571651081748733
#>     Attrib V12    -0.03259442647961078
#>     Attrib V13    -0.19075182711843466
#>     Attrib V14    0.5576811746057284
#>     Attrib V15    0.6183487800546711
#>     Attrib V16    0.5205018399321335
#>     Attrib V17    0.3385466100806822
#>     Attrib V18    0.30201978231985493
#>     Attrib V19    0.029768560350518437
#>     Attrib V2    -0.012798421986566975
#>     Attrib V20    0.08599772556255852
#>     Attrib V21    -0.13336305192975315
#>     Attrib V22    -0.6707321911252268
#>     Attrib V23    -0.9065993838900449
#>     Attrib V24    -0.7302613429238214
#>     Attrib V25    -0.09986507426046656
#>     Attrib V26    0.503836663140431
#>     Attrib V27    0.06981499830249518
#>     Attrib V28    -0.21994828573984923
#>     Attrib V29    -0.3512133191325403
#>     Attrib V3    0.322038420499945
#>     Attrib V30    -0.10169197289054904
#>     Attrib V31    1.5552794890912476
#>     Attrib V32    -0.7246460773455479
#>     Attrib V33    -1.030685794764315
#>     Attrib V34    0.17228874938053487
#>     Attrib V35    -0.10017271644627139
#>     Attrib V36    0.8757310467501764
#>     Attrib V37    0.05363743818088477
#>     Attrib V38    -0.8240283010254733
#>     Attrib V39    0.5055239456322953
#>     Attrib V4    -0.0857772311286887
#>     Attrib V40    0.6253349168708886
#>     Attrib V41    -0.7084522852371726
#>     Attrib V42    -0.6086491179992769
#>     Attrib V43    -0.47559283264286706
#>     Attrib V44    -0.7817910372255084
#>     Attrib V45    -0.7141507125142114
#>     Attrib V46    -0.7990075526236783
#>     Attrib V47    -0.7003779249455372
#>     Attrib V48    -0.8736434645710456
#>     Attrib V49    -0.5782243761237356
#>     Attrib V5    0.0882290238532598
#>     Attrib V50    1.1100290495081568
#>     Attrib V51    -0.5213879331361402
#>     Attrib V52    -0.3365577481830911
#>     Attrib V53    0.480769959160412
#>     Attrib V54    -0.5306307151462334
#>     Attrib V55    0.3773776567081481
#>     Attrib V56    0.7872030306603552
#>     Attrib V57    0.7133938595023772
#>     Attrib V58    0.03150517688691565
#>     Attrib V59    0.005531306066777047
#>     Attrib V6    0.5565111596531654
#>     Attrib V60    0.33026465001359884
#>     Attrib V7    0.5896085459521165
#>     Attrib V8    0.31556200449220556
#>     Attrib V9    -0.8942883167384562
#> Sigmoid Node 11
#>     Inputs    Weights
#>     Threshold    -0.21040717657791852
#>     Attrib V1    -0.017892346650557393
#>     Attrib V10    -0.048901452935166664
#>     Attrib V11    0.0163729468614982
#>     Attrib V12    -0.17384245062833018
#>     Attrib V13    -0.15806914763995059
#>     Attrib V14    -0.03962784518897134
#>     Attrib V15    0.032381445214394
#>     Attrib V16    0.08984807740495641
#>     Attrib V17    0.08762931143325363
#>     Attrib V18    0.04442362463688655
#>     Attrib V19    0.18743705087084656
#>     Attrib V2    -0.006632014816467368
#>     Attrib V20    0.09962463465987975
#>     Attrib V21    -0.07872681748605102
#>     Attrib V22    0.05084223324892389
#>     Attrib V23    0.17164928366375448
#>     Attrib V24    0.1592579340569505
#>     Attrib V25    0.019563938853110398
#>     Attrib V26    -0.45882018642096484
#>     Attrib V27    -0.44015146615564515
#>     Attrib V28    -0.46099418516961516
#>     Attrib V29    -0.4129465960525957
#>     Attrib V3    -0.13319658855204788
#>     Attrib V30    -0.1494450218050064
#>     Attrib V31    -0.61824522304439
#>     Attrib V32    0.33687213555616313
#>     Attrib V33    0.627036385449197
#>     Attrib V34    0.13647353231888942
#>     Attrib V35    0.03002654209964159
#>     Attrib V36    -0.4353413778478824
#>     Attrib V37    -0.41094193331036627
#>     Attrib V38    0.20310655283759269
#>     Attrib V39    -0.23718590541461293
#>     Attrib V4    0.07116082371784437
#>     Attrib V40    -0.3410570574442446
#>     Attrib V41    -0.17385427281139462
#>     Attrib V42    0.08579149753293366
#>     Attrib V43    0.04434959665042798
#>     Attrib V44    0.15673749639419246
#>     Attrib V45    0.11362863897601724
#>     Attrib V46    -0.03531990170541058
#>     Attrib V47    0.09888290989030074
#>     Attrib V48    0.32103325134053756
#>     Attrib V49    0.23979706122335187
#>     Attrib V5    -0.03353145643000245
#>     Attrib V50    -0.3725563767217231
#>     Attrib V51    0.17589922038265654
#>     Attrib V52    0.1159345293054378
#>     Attrib V53    0.05081588165336087
#>     Attrib V54    0.4258093765471188
#>     Attrib V55    0.2573811808729758
#>     Attrib V56    0.13783114820072698
#>     Attrib V57    -0.1253178878538912
#>     Attrib V58    0.2281792877285858
#>     Attrib V59    0.21556387252678894
#>     Attrib V6    -0.3793666072734156
#>     Attrib V60    -5.6689035762539145E-6
#>     Attrib V7    -0.29283564636265197
#>     Attrib V8    -0.055457437610757554
#>     Attrib V9    0.09648192773450315
#> Sigmoid Node 12
#>     Inputs    Weights
#>     Threshold    -0.18191798421258326
#>     Attrib V1    0.21843920110955362
#>     Attrib V10    -0.28336550062332566
#>     Attrib V11    -0.18942088354331107
#>     Attrib V12    -0.7963960834074639
#>     Attrib V13    -0.22947930362680516
#>     Attrib V14    0.36931199010820326
#>     Attrib V15    0.5965194935686547
#>     Attrib V16    0.5615856182219736
#>     Attrib V17    0.206359269126874
#>     Attrib V18    0.09778646229552851
#>     Attrib V19    0.23523377256840025
#>     Attrib V2    0.25166903886377373
#>     Attrib V20    0.20231170431678686
#>     Attrib V21    0.1823989268591667
#>     Attrib V22    0.4023427841619154
#>     Attrib V23    0.2800224739629133
#>     Attrib V24    -0.26471227190636143
#>     Attrib V25    -0.819447924763183
#>     Attrib V26    -1.4101424505907891
#>     Attrib V27    -0.6527935344062545
#>     Attrib V28    -0.24339284272357706
#>     Attrib V29    0.3078477352226294
#>     Attrib V3    -0.11832019614690537
#>     Attrib V30    -0.08912128789674553
#>     Attrib V31    -1.5591389663189905
#>     Attrib V32    0.16874359662984137
#>     Attrib V33    0.6438481319914632
#>     Attrib V34    -0.4840607100523444
#>     Attrib V35    -0.44247674575879203
#>     Attrib V36    -0.7860449264538579
#>     Attrib V37    -0.29842826388290555
#>     Attrib V38    0.5583530406160174
#>     Attrib V39    -0.31857444354389525
#>     Attrib V4    0.34072365297941704
#>     Attrib V40    -0.5974638572591673
#>     Attrib V41    -0.12331874702243369
#>     Attrib V42    0.4144719560767378
#>     Attrib V43    0.38124221832987853
#>     Attrib V44    0.5413538099793143
#>     Attrib V45    0.4142065705514423
#>     Attrib V46    0.10991951991124803
#>     Attrib V47    0.030280666087673384
#>     Attrib V48    0.29915063572238004
#>     Attrib V49    0.19135177348601828
#>     Attrib V5    0.032615209027400886
#>     Attrib V50    -0.6824182913648795
#>     Attrib V51    0.026120334423368204
#>     Attrib V52    0.3677629053875859
#>     Attrib V53    0.2850398564798939
#>     Attrib V54    0.857207293321246
#>     Attrib V55    0.30274095572630255
#>     Attrib V56    0.2769882496366319
#>     Attrib V57    -0.05961814593393565
#>     Attrib V58    0.4895511956065714
#>     Attrib V59    0.600288377868716
#>     Attrib V6    -0.6037027902539324
#>     Attrib V60    0.21289299796601854
#>     Attrib V7    -0.2859975252908664
#>     Attrib V8    -0.05865831656229093
#>     Attrib V9    -0.07247352524073393
#> Sigmoid Node 13
#>     Inputs    Weights
#>     Threshold    -0.17047404496689209
#>     Attrib V1    -0.02659192762669352
#>     Attrib V10    -0.044420085739295
#>     Attrib V11    0.030598811880619695
#>     Attrib V12    -0.07122312409481947
#>     Attrib V13    0.023361200485607723
#>     Attrib V14    -0.025617217567137567
#>     Attrib V15    -0.037981175654799776
#>     Attrib V16    -0.014206400484469863
#>     Attrib V17    0.049597257241729246
#>     Attrib V18    0.03730539355384181
#>     Attrib V19    0.14120252131093808
#>     Attrib V2    -0.017832592923847757
#>     Attrib V20    0.07875592166834354
#>     Attrib V21    -0.012367120251180424
#>     Attrib V22    0.02243430245903609
#>     Attrib V23    0.1677734929902574
#>     Attrib V24    0.17858449822808242
#>     Attrib V25    0.10491796862027043
#>     Attrib V26    -0.20812624277760597
#>     Attrib V27    -0.15398707889790464
#>     Attrib V28    -0.2475013946219946
#>     Attrib V29    -0.2048456749812663
#>     Attrib V3    -0.0034988758219913815
#>     Attrib V30    -0.10529650723055735
#>     Attrib V31    -0.41682525501471646
#>     Attrib V32    0.21103069731887675
#>     Attrib V33    0.3469317822152673
#>     Attrib V34    0.0953184920207313
#>     Attrib V35    -5.553651929989956E-4
#>     Attrib V36    -0.31839450082672005
#>     Attrib V37    -0.248312199126247
#>     Attrib V38    0.05142978787031588
#>     Attrib V39    -0.13853503224128794
#>     Attrib V4    0.06064616607915537
#>     Attrib V40    -0.20323543803050836
#>     Attrib V41    -0.07746560206525535
#>     Attrib V42    0.011967137210039011
#>     Attrib V43    -0.05428338085274578
#>     Attrib V44    0.03809694931275296
#>     Attrib V45    -0.030890464101026367
#>     Attrib V46    7.698317742168021E-4
#>     Attrib V47    0.08202255818465282
#>     Attrib V48    0.15943929858253872
#>     Attrib V49    0.18408544955377337
#>     Attrib V5    -0.007694870479391937
#>     Attrib V50    -0.279866932493488
#>     Attrib V51    0.08172872908443381
#>     Attrib V52    0.07518061398052336
#>     Attrib V53    0.06996587430987027
#>     Attrib V54    0.18977692932120926
#>     Attrib V55    0.13555939771699324
#>     Attrib V56    0.0484883050315994
#>     Attrib V57    -0.078756718830965
#>     Attrib V58    0.12882692384838024
#>     Attrib V59    0.18895613862160185
#>     Attrib V6    -0.2068676498158374
#>     Attrib V60    0.020905653518741258
#>     Attrib V7    -0.15967808876185827
#>     Attrib V8    -0.11653943149639973
#>     Attrib V9    0.03977772605723184
#> Sigmoid Node 14
#>     Inputs    Weights
#>     Threshold    -0.2034026330779864
#>     Attrib V1    0.3163106509947569
#>     Attrib V10    -0.2697426563976911
#>     Attrib V11    -0.08037523337995665
#>     Attrib V12    -0.47414885213052715
#>     Attrib V13    -0.23807893080452128
#>     Attrib V14    0.20931205859732605
#>     Attrib V15    0.5222377427313586
#>     Attrib V16    0.38951080678962546
#>     Attrib V17    0.20271814417233638
#>     Attrib V18    0.06892750131815503
#>     Attrib V19    0.12174581342081511
#>     Attrib V2    0.2350134651620512
#>     Attrib V20    0.14615837823804362
#>     Attrib V21    0.0017845186934790655
#>     Attrib V22    0.1543484168000272
#>     Attrib V23    0.19024181064334453
#>     Attrib V24    -0.1178442472185327
#>     Attrib V25    -0.47545349334559833
#>     Attrib V26    -0.9872123731967294
#>     Attrib V27    -0.7631642220625899
#>     Attrib V28    -0.6924898375358183
#>     Attrib V29    -0.2531443303975569
#>     Attrib V3    -0.0869065228989598
#>     Attrib V30    -0.2085816049959791
#>     Attrib V31    -1.132088956289785
#>     Attrib V32    0.14063948373356006
#>     Attrib V33    0.5986510180257096
#>     Attrib V34    -0.22630781527237842
#>     Attrib V35    -0.2447466285342489
#>     Attrib V36    -0.6190875100952706
#>     Attrib V37    -0.16977652423617778
#>     Attrib V38    0.4582612044934745
#>     Attrib V39    -0.16855394840076648
#>     Attrib V4    0.20445037662704396
#>     Attrib V40    -0.5057504857710262
#>     Attrib V41    -0.23606917371380728
#>     Attrib V42    0.22212710622637297
#>     Attrib V43    0.24288100753292488
#>     Attrib V44    0.3933907954203951
#>     Attrib V45    0.1715925188535828
#>     Attrib V46    -0.03523663572295084
#>     Attrib V47    -0.032538020221805325
#>     Attrib V48    0.2929639756280331
#>     Attrib V49    0.20922201511739474
#>     Attrib V5    -0.07175586667861261
#>     Attrib V50    -0.4705194365656542
#>     Attrib V51    0.04931653184852081
#>     Attrib V52    0.228736078776125
#>     Attrib V53    0.24629036929470596
#>     Attrib V54    0.9234307748630833
#>     Attrib V55    0.5382159722280707
#>     Attrib V56    0.4065782029978329
#>     Attrib V57    0.028713905217761643
#>     Attrib V58    0.44744228741652503
#>     Attrib V59    0.5370286509857071
#>     Attrib V6    -0.5563215576390771
#>     Attrib V60    0.2651110742181922
#>     Attrib V7    -0.31161458498279543
#>     Attrib V8    -0.14787622214884347
#>     Attrib V9    -0.12076829309687465
#> Sigmoid Node 15
#>     Inputs    Weights
#>     Threshold    -0.04091993115311051
#>     Attrib V1    0.12265037474559579
#>     Attrib V10    -0.38989526291562393
#>     Attrib V11    -0.5185723713812145
#>     Attrib V12    -0.11202524758957857
#>     Attrib V13    -0.18261729592795917
#>     Attrib V14    0.18938867100060333
#>     Attrib V15    0.32043062818233065
#>     Attrib V16    0.20445581042162353
#>     Attrib V17    0.1725662507160524
#>     Attrib V18    0.09300287967275167
#>     Attrib V19    -0.17196138593399432
#>     Attrib V2    0.1013464741838295
#>     Attrib V20    0.044691005461846345
#>     Attrib V21    0.06804357882739459
#>     Attrib V22    -0.21331072907768353
#>     Attrib V23    -0.40532941513036286
#>     Attrib V24    -0.43267767534221413
#>     Attrib V25    -0.15196898810740297
#>     Attrib V26    0.36087549918203393
#>     Attrib V27    0.1350894872884661
#>     Attrib V28    0.031514414076476045
#>     Attrib V29    -0.017714794850224955
#>     Attrib V3    0.33583241703441036
#>     Attrib V30    0.01362679880626271
#>     Attrib V31    1.1783765195858091
#>     Attrib V32    -0.5151995757253074
#>     Attrib V33    -0.8156521126477223
#>     Attrib V34    0.11179862142589679
#>     Attrib V35    -0.07543165694421777
#>     Attrib V36    0.8230253422009721
#>     Attrib V37    0.49800175265462393
#>     Attrib V38    -0.4531276654462683
#>     Attrib V39    0.4244765309626419
#>     Attrib V4    -0.041458959231002596
#>     Attrib V40    0.5934104866065735
#>     Attrib V41    -0.09166318382479334
#>     Attrib V42    -0.11765727121136257
#>     Attrib V43    -0.1304734790228316
#>     Attrib V44    -0.41949621509239765
#>     Attrib V45    -0.28267874173735885
#>     Attrib V46    -0.3166016552752948
#>     Attrib V47    -0.334239135710294
#>     Attrib V48    -0.615021873063806
#>     Attrib V49    -0.5554359158489784
#>     Attrib V5    0.15341204954687043
#>     Attrib V50    0.9233743995524337
#>     Attrib V51    -0.3142397660957855
#>     Attrib V52    -0.5113848750459509
#>     Attrib V53    -0.10487943757992937
#>     Attrib V54    -0.49563890211484135
#>     Attrib V55    -0.16316120219878466
#>     Attrib V56    0.35165015217538276
#>     Attrib V57    0.4620142150158622
#>     Attrib V58    -0.3277114806877338
#>     Attrib V59    -0.22069740122864767
#>     Attrib V6    0.5669415131499047
#>     Attrib V60    0.11995532452903385
#>     Attrib V7    0.5089511747252573
#>     Attrib V8    0.1628025448260914
#>     Attrib V9    -0.5285527229364774
#> Sigmoid Node 16
#>     Inputs    Weights
#>     Threshold    -0.18998856383153412
#>     Attrib V1    0.06698914952370934
#>     Attrib V10    7.176649774551069E-4
#>     Attrib V11    0.009809611322752251
#>     Attrib V12    0.001455366817603603
#>     Attrib V13    0.03547444064071086
#>     Attrib V14    0.01920983747001708
#>     Attrib V15    0.015340237205261847
#>     Attrib V16    0.07995591136518689
#>     Attrib V17    0.07837348258216474
#>     Attrib V18    0.05668558451447761
#>     Attrib V19    0.031102450475015635
#>     Attrib V2    0.0378044428673099
#>     Attrib V20    -0.04266509744444566
#>     Attrib V21    -0.09049608815318218
#>     Attrib V22    -0.08641365585378284
#>     Attrib V23    -0.07171764822039645
#>     Attrib V24    0.003376480735291274
#>     Attrib V25    -0.012814676058566279
#>     Attrib V26    -0.11675987480481238
#>     Attrib V27    -0.10930473858444666
#>     Attrib V28    -0.07870907096251493
#>     Attrib V29    -0.0881949277068113
#>     Attrib V3    0.09900823433071151
#>     Attrib V30    -0.07911903449702946
#>     Attrib V31    -0.1446223372005129
#>     Attrib V32    0.05765331427296209
#>     Attrib V33    0.10204753340514199
#>     Attrib V34    0.07601213372541751
#>     Attrib V35    0.02412382796422525
#>     Attrib V36    -0.05315341411210702
#>     Attrib V37    0.01717802636221569
#>     Attrib V38    0.058325517276012366
#>     Attrib V39    -0.029790302143563013
#>     Attrib V4    0.11883407710602333
#>     Attrib V40    -0.06661629059030835
#>     Attrib V41    0.008570426669011385
#>     Attrib V42    0.05572573175267615
#>     Attrib V43    -0.0014134700015776898
#>     Attrib V44    -0.005292006757629933
#>     Attrib V45    0.03910912481957227
#>     Attrib V46    0.02594084537550668
#>     Attrib V47    0.030502007178049885
#>     Attrib V48    0.05516998897333228
#>     Attrib V49    0.021904375373783348
#>     Attrib V5    0.07259954313122323
#>     Attrib V50    0.014234226239770336
#>     Attrib V51    0.13386172415994102
#>     Attrib V52    0.09382710911059954
#>     Attrib V53    0.11376239086001282
#>     Attrib V54    0.08811064179721975
#>     Attrib V55    0.13230796697007763
#>     Attrib V56    0.09974284055184837
#>     Attrib V57    0.10568978361611854
#>     Attrib V58    0.1272288683981805
#>     Attrib V59    0.07298092312660319
#>     Attrib V6    0.006634185570008604
#>     Attrib V60    0.06065714865957123
#>     Attrib V7    -0.03585723557220098
#>     Attrib V8    -0.03113028259430405
#>     Attrib V9    0.023802146105362226
#> Sigmoid Node 17
#>     Inputs    Weights
#>     Threshold    -0.09232931377447015
#>     Attrib V1    0.09647358857949895
#>     Attrib V10    0.02815240649343814
#>     Attrib V11    -0.061671433179167894
#>     Attrib V12    -0.0021875199249630868
#>     Attrib V13    -0.00784564429045448
#>     Attrib V14    0.044103364969883145
#>     Attrib V15    0.09592074458593833
#>     Attrib V16    0.045288116389202916
#>     Attrib V17    0.057212189436633636
#>     Attrib V18    0.05595614462006215
#>     Attrib V19    -0.07545533769378357
#>     Attrib V2    0.14780379456761758
#>     Attrib V20    -0.09025246942535306
#>     Attrib V21    0.02806474994121285
#>     Attrib V22    0.029324323860559318
#>     Attrib V23    -0.1221428589241368
#>     Attrib V24    -0.09576480850804327
#>     Attrib V25    -0.09048501498572094
#>     Attrib V26    -0.06221852070485136
#>     Attrib V27    -0.046929140959305345
#>     Attrib V28    -0.06788240938354229
#>     Attrib V29    -0.08506322800862928
#>     Attrib V3    0.14045712317087136
#>     Attrib V30    -0.004449989728627272
#>     Attrib V31    0.27691646715642165
#>     Attrib V32    -0.10651286268243809
#>     Attrib V33    -0.0671674567796892
#>     Attrib V34    0.024809803494494048
#>     Attrib V35    0.12107782035536648
#>     Attrib V36    0.23866450846177745
#>     Attrib V37    0.18081617290082672
#>     Attrib V38    0.023135882487221916
#>     Attrib V39    0.1781428425261663
#>     Attrib V4    0.06811630021847107
#>     Attrib V40    0.25676934614837277
#>     Attrib V41    0.2722632817913437
#>     Attrib V42    0.17538604266151184
#>     Attrib V43    0.2057491902096166
#>     Attrib V44    0.10679566834165383
#>     Attrib V45    0.07067257761987392
#>     Attrib V46    3.7734371743615387E-4
#>     Attrib V47    -0.03516401825642644
#>     Attrib V48    -0.047471987835069944
#>     Attrib V49    -0.14647948827256232
#>     Attrib V5    0.13804693724539033
#>     Attrib V50    0.21670744696466737
#>     Attrib V51    -0.05809509702174054
#>     Attrib V52    -0.20550505722935417
#>     Attrib V53    -0.09256467298313427
#>     Attrib V54    -0.12748852119214163
#>     Attrib V55    -0.05334629397966412
#>     Attrib V56    0.15058202713583127
#>     Attrib V57    0.2705759134450328
#>     Attrib V58    -0.05575927995658156
#>     Attrib V59    0.024175972289490505
#>     Attrib V6    0.26985755705849074
#>     Attrib V60    0.10406428054317762
#>     Attrib V7    0.1552158710350725
#>     Attrib V8    0.1379518047005795
#>     Attrib V9    -0.056210326606443026
#> Sigmoid Node 18
#>     Inputs    Weights
#>     Threshold    -0.22018450525320624
#>     Attrib V1    0.08131311634377612
#>     Attrib V10    0.012190081888966864
#>     Attrib V11    1.037192788302926E-4
#>     Attrib V12    -0.006180199154827746
#>     Attrib V13    0.0034017560389838757
#>     Attrib V14    0.055743207109805085
#>     Attrib V15    0.005035223886249039
#>     Attrib V16    0.03276611334744862
#>     Attrib V17    0.007202639023555377
#>     Attrib V18    0.06421048166630394
#>     Attrib V19    -0.047085839358813074
#>     Attrib V2    0.1065332462901383
#>     Attrib V20    0.004676788253557562
#>     Attrib V21    -0.001284979472785558
#>     Attrib V22    -0.06436289864119484
#>     Attrib V23    -0.04369861323296977
#>     Attrib V24    -0.07408436468757501
#>     Attrib V25    -0.04134939129109856
#>     Attrib V26    -0.05425583623860528
#>     Attrib V27    -0.053692490197904126
#>     Attrib V28    -0.06912359674322076
#>     Attrib V29    -0.06437214514201953
#>     Attrib V3    0.16542319010399756
#>     Attrib V30    -0.06926898003966757
#>     Attrib V31    -0.05363026667129671
#>     Attrib V32    -0.012389715544236055
#>     Attrib V33    0.037108437062801945
#>     Attrib V34    0.07061107845843889
#>     Attrib V35    0.02682984466428636
#>     Attrib V36    0.10200376786367485
#>     Attrib V37    0.044629016748801806
#>     Attrib V38    0.022351555082074204
#>     Attrib V39    0.0436885651988076
#>     Attrib V4    0.08361436401372242
#>     Attrib V40    0.009083773985110961
#>     Attrib V41    0.004037199823475757
#>     Attrib V42    0.03875915275579289
#>     Attrib V43    0.03333934090174148
#>     Attrib V44    0.08275569833629871
#>     Attrib V45    -0.0034579416375309854
#>     Attrib V46    0.0014113685061518098
#>     Attrib V47    0.06750261668892557
#>     Attrib V48    0.037502665135689485
#>     Attrib V49    0.043939388461165005
#>     Attrib V5    0.1050118104571105
#>     Attrib V50    -0.0023769196679630776
#>     Attrib V51    0.12108400725692452
#>     Attrib V52    0.01905861803546324
#>     Attrib V53    0.04899335581913172
#>     Attrib V54    0.021728920064087553
#>     Attrib V55    0.09592111230819904
#>     Attrib V56    0.11988252880714433
#>     Attrib V57    0.07571759830459986
#>     Attrib V58    0.06382207417999201
#>     Attrib V59    0.12460242430296666
#>     Attrib V6    0.04305941659292791
#>     Attrib V60    0.09381040591867944
#>     Attrib V7    0.056022282536034904
#>     Attrib V8    0.06419668005514859
#>     Attrib V9    -0.005450752827179754
#> Sigmoid Node 19
#>     Inputs    Weights
#>     Threshold    -0.07884310190408492
#>     Attrib V1    -0.11654702721427493
#>     Attrib V10    0.1520189631033694
#>     Attrib V11    0.18279762914928754
#>     Attrib V12    -0.11581274262303298
#>     Attrib V13    -0.02937789041436111
#>     Attrib V14    -0.10204339258672308
#>     Attrib V15    -0.007606220908090519
#>     Attrib V16    0.027576564779765448
#>     Attrib V17    0.023251729114426974
#>     Attrib V18    0.004281435487450425
#>     Attrib V19    0.3353743013294431
#>     Attrib V2    -0.0027903754344234173
#>     Attrib V20    -0.09017096629409486
#>     Attrib V21    -0.13369487612549696
#>     Attrib V22    0.23827280199969297
#>     Attrib V23    0.3615800867698318
#>     Attrib V24    0.4810269623784039
#>     Attrib V25    0.20973719668392302
#>     Attrib V26    -0.42395972880726884
#>     Attrib V27    -0.2541392034911594
#>     Attrib V28    -0.24475137250709111
#>     Attrib V29    -0.233780661782796
#>     Attrib V3    -0.2895503025612074
#>     Attrib V30    -0.07638489836986392
#>     Attrib V31    -0.8917067658932926
#>     Attrib V32    0.6725849936776463
#>     Attrib V33    0.9486426332330461
#>     Attrib V34    -0.10783510826239337
#>     Attrib V35    -0.12845680276370963
#>     Attrib V36    -1.1165370223109332
#>     Attrib V37    -0.8895401430258176
#>     Attrib V38    0.09829181122273715
#>     Attrib V39    -0.54470147006493
#>     Attrib V4    0.09924432197350207
#>     Attrib V40    -0.5612413839540362
#>     Attrib V41    -0.017975739320358047
#>     Attrib V42    0.14392706652279294
#>     Attrib V43    0.001130369555753651
#>     Attrib V44    0.2640603370531439
#>     Attrib V45    0.2109579962190252
#>     Attrib V46    0.1654172428682832
#>     Attrib V47    0.32920946846649474
#>     Attrib V48    0.75077972506409
#>     Attrib V49    0.6624190685070714
#>     Attrib V5    0.026763053666065493
#>     Attrib V50    -0.8235495243189003
#>     Attrib V51    0.2964820753149604
#>     Attrib V52    0.43223788310651284
#>     Attrib V53    0.31219875145362175
#>     Attrib V54    0.6709071296974607
#>     Attrib V55    0.21121424536429245
#>     Attrib V56    -0.05297330192078764
#>     Attrib V57    -0.413213109694779
#>     Attrib V58    0.41047523193991875
#>     Attrib V59    0.3352284682874962
#>     Attrib V6    -0.4550377444186205
#>     Attrib V60    -0.03882470722646065
#>     Attrib V7    -0.37061338431511226
#>     Attrib V8    -0.2113068785439143
#>     Attrib V9    0.2977393605579159
#> Sigmoid Node 20
#>     Inputs    Weights
#>     Threshold    -0.22388141143740906
#>     Attrib V1    0.2762524136594937
#>     Attrib V10    -0.29723608684821784
#>     Attrib V11    -0.2394171609525039
#>     Attrib V12    -0.6394843244112427
#>     Attrib V13    -0.22180396844405875
#>     Attrib V14    0.3660628956289318
#>     Attrib V15    0.5903479550429777
#>     Attrib V16    0.4801260192928656
#>     Attrib V17    0.22154965187750758
#>     Attrib V18    0.14204743132554554
#>     Attrib V19    0.19592086666324776
#>     Attrib V2    0.22504775450895106
#>     Attrib V20    0.19594103935276377
#>     Attrib V21    0.18302786196934234
#>     Attrib V22    0.33703269543733855
#>     Attrib V23    0.2471546237700912
#>     Attrib V24    -0.20949316358253536
#>     Attrib V25    -0.7430104529843767
#>     Attrib V26    -1.2507838161460907
#>     Attrib V27    -0.6074588427715317
#>     Attrib V28    -0.3276500036102958
#>     Attrib V29    0.2307159730600144
#>     Attrib V3    -0.08648740884557347
#>     Attrib V30    -0.0793656790217658
#>     Attrib V31    -1.394796773529925
#>     Attrib V32    0.07703264963911269
#>     Attrib V33    0.5134562532768826
#>     Attrib V34    -0.4953452287234064
#>     Attrib V35    -0.41935058989722174
#>     Attrib V36    -0.6453544688755262
#>     Attrib V37    -0.20492532341148822
#>     Attrib V38    0.539767131659741
#>     Attrib V39    -0.28186751031694557
#>     Attrib V4    0.26015932282227494
#>     Attrib V40    -0.5887863225250586
#>     Attrib V41    -0.14869777210506954
#>     Attrib V42    0.34241806773473515
#>     Attrib V43    0.37747162597039935
#>     Attrib V44    0.5688885531786192
#>     Attrib V45    0.3408597821472278
#>     Attrib V46    -0.008624395791782011
#>     Attrib V47    -0.05607170883184311
#>     Attrib V48    0.2222357784028686
#>     Attrib V49    0.1598129307458679
#>     Attrib V5    0.02690301162779154
#>     Attrib V50    -0.5864122566268464
#>     Attrib V51    0.06469815253580624
#>     Attrib V52    0.3225083308774731
#>     Attrib V53    0.25885307697459076
#>     Attrib V54    0.8501198558271877
#>     Attrib V55    0.4157878471025555
#>     Attrib V56    0.2908312799689326
#>     Attrib V57    -0.06648086152468868
#>     Attrib V58    0.48612839888538556
#>     Attrib V59    0.5985269266727734
#>     Attrib V6    -0.5302912424283317
#>     Attrib V60    0.2515469387145757
#>     Attrib V7    -0.26443531473646176
#>     Attrib V8    -0.15507926324124807
#>     Attrib V9    -0.11435275711507908
#> Sigmoid Node 21
#>     Inputs    Weights
#>     Threshold    0.28022867942333757
#>     Attrib V1    0.17633925166991746
#>     Attrib V10    -0.6149248112939301
#>     Attrib V11    -0.5581672102570169
#>     Attrib V12    0.025559896677038216
#>     Attrib V13    -0.16042879518101344
#>     Attrib V14    0.23102865756504506
#>     Attrib V15    0.33217795536853434
#>     Attrib V16    0.2391822573091368
#>     Attrib V17    0.16863993185956225
#>     Attrib V18    0.03123322241716199
#>     Attrib V19    -0.591418962870413
#>     Attrib V2    0.03845895624643085
#>     Attrib V20    -0.2932993190886931
#>     Attrib V21    -0.0964802733465227
#>     Attrib V22    -0.6509923388947999
#>     Attrib V23    -0.7410095656897953
#>     Attrib V24    -0.52536296979464
#>     Attrib V25    -0.15197374547214565
#>     Attrib V26    0.46221352418985756
#>     Attrib V27    0.27670360276602673
#>     Attrib V28    0.05558911981573934
#>     Attrib V29    8.349789806103653E-4
#>     Attrib V3    0.2508409274511087
#>     Attrib V30    -0.010396850885388711
#>     Attrib V31    1.57510012548743
#>     Attrib V32    -0.6530872608060958
#>     Attrib V33    -0.9951659403408728
#>     Attrib V34    0.0699477682229901
#>     Attrib V35    -0.27892608714328776
#>     Attrib V36    0.5951977837121173
#>     Attrib V37    0.24422677456248862
#>     Attrib V38    -0.9112126127038351
#>     Attrib V39    0.3236506391559032
#>     Attrib V4    -0.15348368876697918
#>     Attrib V40    0.8155736640030544
#>     Attrib V41    0.13414765819051744
#>     Attrib V42    -0.07057605578919726
#>     Attrib V43    -0.12004899115594025
#>     Attrib V44    -0.6370414720926324
#>     Attrib V45    -0.5289899352080067
#>     Attrib V46    -0.4493354974388257
#>     Attrib V47    -0.48612749695503216
#>     Attrib V48    -0.7164557722834702
#>     Attrib V49    -0.7967116151289887
#>     Attrib V5    0.1095539446490718
#>     Attrib V50    1.1114156794518537
#>     Attrib V51    -0.44057944291899953
#>     Attrib V52    -0.5286340133334487
#>     Attrib V53    0.10927442488383762
#>     Attrib V54    -0.668830446975747
#>     Attrib V55    -0.13534406742108754
#>     Attrib V56    0.21974425208945367
#>     Attrib V57    0.9019549822700854
#>     Attrib V58    -0.29966185835881487
#>     Attrib V59    -0.22863468374363535
#>     Attrib V6    0.7904850169057612
#>     Attrib V60    0.2981725071955976
#>     Attrib V7    0.7150378763418256
#>     Attrib V8    0.3212279791186862
#>     Attrib V9    -0.7145982246511758
#> Sigmoid Node 22
#>     Inputs    Weights
#>     Threshold    -0.16003529932282598
#>     Attrib V1    0.13145431194067297
#>     Attrib V10    -0.038207531823913336
#>     Attrib V11    0.04886309120925379
#>     Attrib V12    -0.030465570441053948
#>     Attrib V13    -0.03212344016579348
#>     Attrib V14    0.07823049823495422
#>     Attrib V15    0.0480279146412167
#>     Attrib V16    0.12195720877222513
#>     Attrib V17    0.060893325564710256
#>     Attrib V18    0.01333656119174429
#>     Attrib V19    0.016309910143164286
#>     Attrib V2    0.10591387101323983
#>     Attrib V20    7.139385196449944E-4
#>     Attrib V21    -0.10697622265741329
#>     Attrib V22    -0.09844483336528813
#>     Attrib V23    -0.054989539496715825
#>     Attrib V24    0.05419114544565482
#>     Attrib V25    -0.03974446263441193
#>     Attrib V26    -0.21661128479107805
#>     Attrib V27    -0.21553794945329632
#>     Attrib V28    -0.28107138319265357
#>     Attrib V29    -0.1595712820194717
#>     Attrib V3    0.010999540569359203
#>     Attrib V30    -0.12179997018143927
#>     Attrib V31    -0.24963771979801774
#>     Attrib V32    0.10241044653864217
#>     Attrib V33    0.21100071910539153
#>     Attrib V34    0.020174741907696452
#>     Attrib V35    -0.003464613424596975
#>     Attrib V36    -0.19355295477781764
#>     Attrib V37    -0.11901428980900115
#>     Attrib V38    0.04895058156841493
#>     Attrib V39    -0.13787027601452367
#>     Attrib V4    0.1203973675096778
#>     Attrib V40    -0.1430629624505398
#>     Attrib V41    -0.1258385849016541
#>     Attrib V42    -0.00518275202812074
#>     Attrib V43    0.07188634686620869
#>     Attrib V44    0.049870799679719004
#>     Attrib V45    -0.015009073823129427
#>     Attrib V46    0.008988675078715012
#>     Attrib V47    -0.014810541579695757
#>     Attrib V48    0.16892669899790977
#>     Attrib V49    0.1056363690126866
#>     Attrib V5    0.04476985509436019
#>     Attrib V50    -0.13796997034438652
#>     Attrib V51    0.08566566622381001
#>     Attrib V52    0.11843081670378418
#>     Attrib V53    0.12682940903950363
#>     Attrib V54    0.28706308716873147
#>     Attrib V55    0.255178124878378
#>     Attrib V56    0.17357530296893423
#>     Attrib V57    0.0748799421910477
#>     Attrib V58    0.21749282246693238
#>     Attrib V59    0.18425810252924482
#>     Attrib V6    -0.13127670868439328
#>     Attrib V60    0.09749361731143716
#>     Attrib V7    -0.11072666611419205
#>     Attrib V8    -0.10189655059724077
#>     Attrib V9    -0.006057339570342542
#> Sigmoid Node 23
#>     Inputs    Weights
#>     Threshold    -0.21585446491576654
#>     Attrib V1    0.2887219860660891
#>     Attrib V10    -0.35912027620836184
#>     Attrib V11    -0.12172456841307236
#>     Attrib V12    -0.37620951349696524
#>     Attrib V13    -0.15124047712916436
#>     Attrib V14    0.26841611494973194
#>     Attrib V15    0.43749498772738854
#>     Attrib V16    0.3358262849752955
#>     Attrib V17    0.24290100260846514
#>     Attrib V18    0.10935457860372823
#>     Attrib V19    0.15137650918423223
#>     Attrib V2    0.20170839932464088
#>     Attrib V20    0.12224205854602506
#>     Attrib V21    -0.02954761542285484
#>     Attrib V22    0.1031632807659197
#>     Attrib V23    0.12320682256913171
#>     Attrib V24    -0.10004017658508708
#>     Attrib V25    -0.41663666460588206
#>     Attrib V26    -0.855745665320513
#>     Attrib V27    -0.7283574112462817
#>     Attrib V28    -0.6908867144647687
#>     Attrib V29    -0.26537456863837733
#>     Attrib V3    0.04113405856615882
#>     Attrib V30    -0.23534709597472606
#>     Attrib V31    -0.9900412975487463
#>     Attrib V32    0.07538571193329402
#>     Attrib V33    0.473412560055637
#>     Attrib V34    -0.18169301511620434
#>     Attrib V35    -0.1737310812727313
#>     Attrib V36    -0.4471080018131752
#>     Attrib V37    -0.09301253168194654
#>     Attrib V38    0.4224890168433551
#>     Attrib V39    -0.1730701223749152
#>     Attrib V4    0.2612945873116367
#>     Attrib V40    -0.4914900101618533
#>     Attrib V41    -0.22770329375286605
#>     Attrib V42    0.198990376546625
#>     Attrib V43    0.27655288796026994
#>     Attrib V44    0.2758288753599449
#>     Attrib V45    0.19338991795844138
#>     Attrib V46    -0.0797649000272152
#>     Attrib V47    -0.019945829345220562
#>     Attrib V48    0.1538367562096343
#>     Attrib V49    0.12578059918817197
#>     Attrib V5    -0.02898066897948903
#>     Attrib V50    -0.39272140948464007
#>     Attrib V51    0.06055679947738276
#>     Attrib V52    0.216235311854205
#>     Attrib V53    0.28373047423093833
#>     Attrib V54    0.7925267056999139
#>     Attrib V55    0.5318070405054125
#>     Attrib V56    0.4245198566569993
#>     Attrib V57    0.06464336167774952
#>     Attrib V58    0.4031233190535727
#>     Attrib V59    0.5759414813253875
#>     Attrib V6    -0.45516685073811447
#>     Attrib V60    0.20243562314605332
#>     Attrib V7    -0.2907366813046292
#>     Attrib V8    -0.1289511143489329
#>     Attrib V9    -0.16726074277828004
#> Sigmoid Node 24
#>     Inputs    Weights
#>     Threshold    -0.024451617657065033
#>     Attrib V1    0.08845336819182446
#>     Attrib V10    -0.2838533980149937
#>     Attrib V11    -0.3854980912472676
#>     Attrib V12    -0.16553054287656785
#>     Attrib V13    -0.15476675603124787
#>     Attrib V14    0.12043745518580362
#>     Attrib V15    0.20223144205902183
#>     Attrib V16    0.0948834700488588
#>     Attrib V17    0.14310120024167103
#>     Attrib V18    0.06230731666084393
#>     Attrib V19    -0.17458539092623246
#>     Attrib V2    0.07353592116355702
#>     Attrib V20    0.009182140060870475
#>     Attrib V21    0.09360525309577321
#>     Attrib V22    -0.1459505207699395
#>     Attrib V23    -0.19103917226590994
#>     Attrib V24    -0.31877168621678936
#>     Attrib V25    -0.1518476166832619
#>     Attrib V26    0.13547558995970146
#>     Attrib V27    0.05194061334130303
#>     Attrib V28    0.06774162947339206
#>     Attrib V29    0.02121815062888557
#>     Attrib V3    0.20048460647543673
#>     Attrib V30    0.02387252233398136
#>     Attrib V31    0.6864532844759679
#>     Attrib V32    -0.2707444917318668
#>     Attrib V33    -0.5327124662450096
#>     Attrib V34    -0.005580725170692706
#>     Attrib V35    -0.050861150754891365
#>     Attrib V36    0.5943183187157394
#>     Attrib V37    0.33013076800349417
#>     Attrib V38    -0.23686882916784116
#>     Attrib V39    0.2445449353080204
#>     Attrib V4    0.004094076237195075
#>     Attrib V40    0.3949041594655866
#>     Attrib V41    0.016901686855738257
#>     Attrib V42    -0.019639803367001062
#>     Attrib V43    0.04426685940340958
#>     Attrib V44    -0.20580305722120482
#>     Attrib V45    -0.22649132268160244
#>     Attrib V46    -0.23105244960638702
#>     Attrib V47    -0.21821106669005835
#>     Attrib V48    -0.42620222476095576
#>     Attrib V49    -0.41724431266356204
#>     Attrib V5    0.015411204066316764
#>     Attrib V50    0.5845849470750198
#>     Attrib V51    -0.23589151298182234
#>     Attrib V52    -0.2974825689069711
#>     Attrib V53    -0.17137842164205236
#>     Attrib V54    -0.31234475881386925
#>     Attrib V55    -0.14301946015457898
#>     Attrib V56    0.2772060237782342
#>     Attrib V57    0.41110978538993015
#>     Attrib V58    -0.17146110917954394
#>     Attrib V59    -0.10072103974470606
#>     Attrib V6    0.3801041057421915
#>     Attrib V60    0.052831755933673875
#>     Attrib V7    0.336211908820236
#>     Attrib V8    0.11501063314313953
#>     Attrib V9    -0.2794036296102325
#> Sigmoid Node 25
#>     Inputs    Weights
#>     Threshold    0.2112013902727066
#>     Attrib V1    0.010779586682560679
#>     Attrib V10    1.08656660250867
#>     Attrib V11    1.13589511423748
#>     Attrib V12    1.2264172430028535
#>     Attrib V13    0.9590365712325654
#>     Attrib V14    -0.1277854792401564
#>     Attrib V15    -0.6299905805064755
#>     Attrib V16    -0.577435848797964
#>     Attrib V17    -0.26635002023981363
#>     Attrib V18    -0.0587289107647677
#>     Attrib V19    -0.20841647655014062
#>     Attrib V2    0.11512107854297436
#>     Attrib V20    -0.2524276986017479
#>     Attrib V21    0.3052255983171362
#>     Attrib V22    0.5524165947850933
#>     Attrib V23    0.6837778655737009
#>     Attrib V24    0.7021495951221406
#>     Attrib V25    0.3453224925001759
#>     Attrib V26    0.6699392112975008
#>     Attrib V27    1.6751871973414758
#>     Attrib V28    2.219454831095617
#>     Attrib V29    1.837971403881153
#>     Attrib V3    0.04593452459187289
#>     Attrib V30    0.3571921988573091
#>     Attrib V31    -1.3474404557813406
#>     Attrib V32    0.12018832425642864
#>     Attrib V33    -0.3506386813101789
#>     Attrib V34    -0.6803358456811283
#>     Attrib V35    0.18023853163707185
#>     Attrib V36    -0.9419524739775333
#>     Attrib V37    0.23051607929830328
#>     Attrib V38    0.29616142228303477
#>     Attrib V39    -0.6041804709773965
#>     Attrib V4    0.2625694702663234
#>     Attrib V40    -0.144545005828826
#>     Attrib V41    1.2925029312271947
#>     Attrib V42    -0.12895754696232972
#>     Attrib V43    -0.05879113979279235
#>     Attrib V44    0.9255282475858303
#>     Attrib V45    0.8597830777377852
#>     Attrib V46    1.261459071047126
#>     Attrib V47    0.9621482452612551
#>     Attrib V48    0.8691478951073124
#>     Attrib V49    0.8735502338683891
#>     Attrib V5    0.48244263532580883
#>     Attrib V50    -0.6063286078886714
#>     Attrib V51    1.005052648285426
#>     Attrib V52    1.3065776018297393
#>     Attrib V53    1.1084145714031555
#>     Attrib V54    0.7130301046061285
#>     Attrib V55    -0.22487251837397523
#>     Attrib V56    -1.0179755097003198
#>     Attrib V57    -0.2826192725695823
#>     Attrib V58    0.14970656452634895
#>     Attrib V59    -0.22144003220272138
#>     Attrib V6    0.5863783358524166
#>     Attrib V60    -0.1880670771085674
#>     Attrib V7    -0.2541230094913393
#>     Attrib V8    -0.5599627334417985
#>     Attrib V9    0.6696143141611854
#> Sigmoid Node 26
#>     Inputs    Weights
#>     Threshold    -0.10557182317809716
#>     Attrib V1    0.12035673785759811
#>     Attrib V10    -0.32087923270446406
#>     Attrib V11    -0.4624872407223469
#>     Attrib V12    -0.18665773888512802
#>     Attrib V13    -0.17168537915068396
#>     Attrib V14    0.18476837097263818
#>     Attrib V15    0.1653248484122869
#>     Attrib V16    0.09990549743173327
#>     Attrib V17    0.1059441193505533
#>     Attrib V18    0.03271099265822071
#>     Attrib V19    -0.15611839175977893
#>     Attrib V2    0.1276843665690157
#>     Attrib V20    0.020260817948651224
#>     Attrib V21    0.11533296705581202
#>     Attrib V22    -0.12990789071136316
#>     Attrib V23    -0.22902011305800585
#>     Attrib V24    -0.31532823075868865
#>     Attrib V25    -0.12550314802537502
#>     Attrib V26    0.11395547497449492
#>     Attrib V27    0.13133421912299845
#>     Attrib V28    0.09136140178752568
#>     Attrib V29    0.054610814359278094
#>     Attrib V3    0.2169316369190312
#>     Attrib V30    0.023083284320856486
#>     Attrib V31    0.7716128408342131
#>     Attrib V32    -0.3612439692687837
#>     Attrib V33    -0.5218146480957042
#>     Attrib V34    -0.012257267528336554
#>     Attrib V35    -0.0024954442595393075
#>     Attrib V36    0.6711029444132738
#>     Attrib V37    0.4465060270787261
#>     Attrib V38    -0.28717980056065123
#>     Attrib V39    0.29505551994395174
#>     Attrib V4    0.0027014108456335163
#>     Attrib V40    0.39602122895895914
#>     Attrib V41    -0.03699872665005175
#>     Attrib V42    0.027265406958710173
#>     Attrib V43    0.011534291839307894
#>     Attrib V44    -0.20476714342726715
#>     Attrib V45    -0.2085077870415229
#>     Attrib V46    -0.30009688018353875
#>     Attrib V47    -0.31177153312693906
#>     Attrib V48    -0.43983862392071443
#>     Attrib V49    -0.448731300989832
#>     Attrib V5    -0.0024000069466420617
#>     Attrib V50    0.6395965484909241
#>     Attrib V51    -0.30874504614967474
#>     Attrib V52    -0.3964379036951784
#>     Attrib V53    -0.14588281185261415
#>     Attrib V54    -0.34094463275560616
#>     Attrib V55    -0.17493745445737177
#>     Attrib V56    0.3082725137956001
#>     Attrib V57    0.4186804474045641
#>     Attrib V58    -0.19794599404153926
#>     Attrib V59    -0.11300928698057569
#>     Attrib V6    0.404778820874239
#>     Attrib V60    0.12871219360075586
#>     Attrib V7    0.3595175157798719
#>     Attrib V8    0.11066772768113048
#>     Attrib V9    -0.40632245845514586
#> Sigmoid Node 27
#>     Inputs    Weights
#>     Threshold    -0.1424506998925502
#>     Attrib V1    0.288954852899467
#>     Attrib V10    -0.22363416582000123
#>     Attrib V11    -0.12316182703289519
#>     Attrib V12    -0.5407927618049584
#>     Attrib V13    -0.17611416831178683
#>     Attrib V14    0.20951893117058468
#>     Attrib V15    0.4779005833972959
#>     Attrib V16    0.40020955412005943
#>     Attrib V17    0.14681160829416523
#>     Attrib V18    0.12927870983450487
#>     Attrib V19    0.16852920040125302
#>     Attrib V2    0.2041780864222286
#>     Attrib V20    0.11391115459268958
#>     Attrib V21    0.09698314687737362
#>     Attrib V22    0.2378725453336453
#>     Attrib V23    0.16845930151176422
#>     Attrib V24    -0.09302182085833352
#>     Attrib V25    -0.5626470806254446
#>     Attrib V26    -1.0189672815879276
#>     Attrib V27    -0.6590150120970635
#>     Attrib V28    -0.48130142412591864
#>     Attrib V29    0.0049173261301487525
#>     Attrib V3    -0.08560767199197988
#>     Attrib V30    -0.1444681919896389
#>     Attrib V31    -1.2190512041706263
#>     Attrib V32    0.17471527300591774
#>     Attrib V33    0.5576569162656776
#>     Attrib V34    -0.29562276447882935
#>     Attrib V35    -0.31844701578578544
#>     Attrib V36    -0.6529499575051078
#>     Attrib V37    -0.228396108358875
#>     Attrib V38    0.4791933874325323
#>     Attrib V39    -0.21456364913686615
#>     Attrib V4    0.22921350267225515
#>     Attrib V40    -0.605928345739452
#>     Attrib V41    -0.1826976177335455
#>     Attrib V42    0.29243984987446947
#>     Attrib V43    0.23722496234170215
#>     Attrib V44    0.46438565791213043
#>     Attrib V45    0.3392504989827018
#>     Attrib V46    -0.015488959996668992
#>     Attrib V47    -0.02003741866333434
#>     Attrib V48    0.30699741853733703
#>     Attrib V49    0.17255042764283565
#>     Attrib V5    -0.027391290647635423
#>     Attrib V50    -0.5147081038881585
#>     Attrib V51    0.06562326699926832
#>     Attrib V52    0.27862436726846196
#>     Attrib V53    0.2629175643083946
#>     Attrib V54    0.8496754324550764
#>     Attrib V55    0.4608942841654043
#>     Attrib V56    0.24642165722003026
#>     Attrib V57    -0.04466289908979037
#>     Attrib V58    0.4360659247313183
#>     Attrib V59    0.5298188944934343
#>     Attrib V6    -0.505141446339968
#>     Attrib V60    0.21270284213402915
#>     Attrib V7    -0.3319734801831402
#>     Attrib V8    -0.11941285526993549
#>     Attrib V9    -0.05862958773815342
#> Sigmoid Node 28
#>     Inputs    Weights
#>     Threshold    0.5358219384733693
#>     Attrib V1    0.5229104934988077
#>     Attrib V10    -1.6904326358706026
#>     Attrib V11    -1.0923084370440552
#>     Attrib V12    -0.369053785435688
#>     Attrib V13    -0.4804795216313128
#>     Attrib V14    0.5520403545580692
#>     Attrib V15    1.0084381650755527
#>     Attrib V16    0.7529102372683779
#>     Attrib V17    0.5525370231137117
#>     Attrib V18    0.27064394112334234
#>     Attrib V19    -0.6516086784777768
#>     Attrib V2    0.03613211639583716
#>     Attrib V20    -0.08233195787474103
#>     Attrib V21    -0.26761617381009745
#>     Attrib V22    -0.7125146862337837
#>     Attrib V23    -1.0751319684494236
#>     Attrib V24    -1.059132729312124
#>     Attrib V25    -0.7339188516149868
#>     Attrib V26    -0.47045893354447477
#>     Attrib V27    -0.9723856190641456
#>     Attrib V28    -1.4989140012885938
#>     Attrib V29    -0.49102719313096926
#>     Attrib V3    0.29567471448345156
#>     Attrib V30    -0.2621459969299345
#>     Attrib V31    1.2228269061290638
#>     Attrib V32    -0.9498552420371764
#>     Attrib V33    -0.8281849009489787
#>     Attrib V34    0.14263569443941054
#>     Attrib V35    -0.6152273701728499
#>     Attrib V36    0.9269110718484318
#>     Attrib V37    0.6905480533027001
#>     Attrib V38    -0.16258779879002297
#>     Attrib V39    0.8200635356344541
#>     Attrib V4    -0.17873890522401337
#>     Attrib V40    0.443222454962118
#>     Attrib V41    -0.55344020277148
#>     Attrib V42    0.14045676994886244
#>     Attrib V43    0.23159818528993556
#>     Attrib V44    -0.9099438157479096
#>     Attrib V45    -0.9069938577237933
#>     Attrib V46    -1.3140491540757433
#>     Attrib V47    -1.4489530653262463
#>     Attrib V48    -1.4335419892950663
#>     Attrib V49    -1.5311990994271152
#>     Attrib V5    -0.2330349590641385
#>     Attrib V50    1.0625604675499054
#>     Attrib V51    -1.181207646645816
#>     Attrib V52    -1.1938043222157388
#>     Attrib V53    -0.2319411233620484
#>     Attrib V54    -0.22833956122490454
#>     Attrib V55    0.21386622145606038
#>     Attrib V56    1.1038194181089989
#>     Attrib V57    1.2987862008571422
#>     Attrib V58    -0.1640398338550159
#>     Attrib V59    0.5578036387507084
#>     Attrib V6    0.1902391633995098
#>     Attrib V60    0.36910208948891465
#>     Attrib V7    0.11095524656085809
#>     Attrib V8    0.17275913949648466
#>     Attrib V9    -1.6217453732881617
#> Sigmoid Node 29
#>     Inputs    Weights
#>     Threshold    -0.20430174732390427
#>     Attrib V1    -0.06471241911350525
#>     Attrib V10    -0.006679983344794947
#>     Attrib V11    0.10333867388488444
#>     Attrib V12    -0.18010122658471886
#>     Attrib V13    -0.1090941332063816
#>     Attrib V14    -8.036559680839571E-4
#>     Attrib V15    0.026877013251714
#>     Attrib V16    0.06175282689612817
#>     Attrib V17    0.030372939596039115
#>     Attrib V18    0.026512473617178633
#>     Attrib V19    0.21995202538138464
#>     Attrib V2    8.825141751207443E-4
#>     Attrib V20    0.0856540666443343
#>     Attrib V21    -0.02305672962199402
#>     Attrib V22    0.17263333364868436
#>     Attrib V23    0.20581059538502694
#>     Attrib V24    0.2822977350736922
#>     Attrib V25    0.09953727523830763
#>     Attrib V26    -0.4302192237257323
#>     Attrib V27    -0.4062246450602905
#>     Attrib V28    -0.4713419203288301
#>     Attrib V29    -0.3497741701083928
#>     Attrib V3    -0.09979746294376347
#>     Attrib V30    -0.19674545813048808
#>     Attrib V31    -0.6262762112321979
#>     Attrib V32    0.4619566672437844
#>     Attrib V33    0.700969718730624
#>     Attrib V34    0.04777977781918465
#>     Attrib V35    -0.03323461410322669
#>     Attrib V36    -0.5914481474835506
#>     Attrib V37    -0.47581804613705925
#>     Attrib V38    0.14857723244382404
#>     Attrib V39    -0.2735395163141541
#>     Attrib V4    0.051214183179751384
#>     Attrib V40    -0.39004641448305744
#>     Attrib V41    -0.12785222052962905
#>     Attrib V42    0.031227437244209778
#>     Attrib V43    0.07304023784490223
#>     Attrib V44    0.11309374384327842
#>     Attrib V45    0.11754809101974906
#>     Attrib V46    0.017953728284888535
#>     Attrib V47    0.17048030882887338
#>     Attrib V48    0.38988016236402
#>     Attrib V49    0.32912633356930554
#>     Attrib V5    -0.07878578975954298
#>     Attrib V50    -0.4286281714044517
#>     Attrib V51    0.1957321251482355
#>     Attrib V52    0.23248616327035893
#>     Attrib V53    0.07281058823907326
#>     Attrib V54    0.40044729936241935
#>     Attrib V55    0.29415194172791376
#>     Attrib V56    0.11455112136302115
#>     Attrib V57    -0.19525002159661167
#>     Attrib V58    0.2347619704009105
#>     Attrib V59    0.2521412479303692
#>     Attrib V6    -0.39742676027633006
#>     Attrib V60    0.013801433866217636
#>     Attrib V7    -0.28640588572405573
#>     Attrib V8    -0.07650293383529523
#>     Attrib V9    0.1686710002891435
#> Sigmoid Node 30
#>     Inputs    Weights
#>     Threshold    -0.10810192909778861
#>     Attrib V1    0.09920472293823318
#>     Attrib V10    0.03401766044315905
#>     Attrib V11    -0.07706707951704547
#>     Attrib V12    0.06836875282504341
#>     Attrib V13    0.06933933895576012
#>     Attrib V14    0.0826783223997679
#>     Attrib V15    0.10370003988887598
#>     Attrib V16    0.12863837119244687
#>     Attrib V17    0.19380644797021163
#>     Attrib V18    0.13614480667758352
#>     Attrib V19    -0.07104568429971818
#>     Attrib V2    0.11829619336535721
#>     Attrib V20    -0.050680304615813895
#>     Attrib V21    0.11783641687406063
#>     Attrib V22    0.005156497088349176
#>     Attrib V23    -0.1402841286110014
#>     Attrib V24    -0.20297022557005046
#>     Attrib V25    -0.052352499205195586
#>     Attrib V26    0.036549372936678835
#>     Attrib V27    -0.03834850063838999
#>     Attrib V28    -0.06174880025362452
#>     Attrib V29    -0.09603517592891858
#>     Attrib V3    0.13415685194543647
#>     Attrib V30    0.0018865644433256248
#>     Attrib V31    0.3316838274886815
#>     Attrib V32    -0.14408940303399828
#>     Attrib V33    -0.19246980809459527
#>     Attrib V34    0.012428008124584802
#>     Attrib V35    0.060887641930337924
#>     Attrib V36    0.25797897422019334
#>     Attrib V37    0.2513653047716451
#>     Attrib V38    -0.10997314220813365
#>     Attrib V39    0.19456166661477364
#>     Attrib V4    0.07904071384493422
#>     Attrib V40    0.31184227557172134
#>     Attrib V41    0.23092943836067661
#>     Attrib V42    0.2012141719787834
#>     Attrib V43    0.11054363675194488
#>     Attrib V44    0.004963329444509694
#>     Attrib V45    0.027474445794112064
#>     Attrib V46    0.02209425341865815
#>     Attrib V47    -0.02250102927848626
#>     Attrib V48    -0.06386619792201483
#>     Attrib V49    -0.14305543556716155
#>     Attrib V5    0.10263923138557351
#>     Attrib V50    0.21949362751866228
#>     Attrib V51    -0.11839995023617354
#>     Attrib V52    -0.23891126546251218
#>     Attrib V53    -0.12703142762086736
#>     Attrib V54    -0.12555425314805102
#>     Attrib V55    -0.10575485152894436
#>     Attrib V56    0.15154500567871332
#>     Attrib V57    0.20817510766799685
#>     Attrib V58    -0.034921430815879735
#>     Attrib V59    0.0669591504490505
#>     Attrib V6    0.28234691029399733
#>     Attrib V60    0.09596984377069981
#>     Attrib V7    0.15800805456110337
#>     Attrib V8    0.08334521781757868
#>     Attrib V9    -0.0875778691767552
#> Sigmoid Node 31
#>     Inputs    Weights
#>     Threshold    -0.25088806763384763
#>     Attrib V1    0.21180047258416088
#>     Attrib V10    -0.2486235351602818
#>     Attrib V11    -0.06848196119526197
#>     Attrib V12    -0.382083403653815
#>     Attrib V13    -0.12887758980656844
#>     Attrib V14    0.19440304113996398
#>     Attrib V15    0.3420281431991373
#>     Attrib V16    0.27757509430061994
#>     Attrib V17    0.16467474860071615
#>     Attrib V18    0.06713040459340942
#>     Attrib V19    0.12070558958450897
#>     Attrib V2    0.22912839885096226
#>     Attrib V20    0.12288141192029055
#>     Attrib V21    -0.1020788218412991
#>     Attrib V22    0.06269035657163334
#>     Attrib V23    0.09822043063348705
#>     Attrib V24    0.006610858917159699
#>     Attrib V25    -0.3138659284623945
#>     Attrib V26    -0.7022294032817946
#>     Attrib V27    -0.6587044834900581
#>     Attrib V28    -0.6879572200413188
#>     Attrib V29    -0.3663661202261585
#>     Attrib V3    -0.03630876257611423
#>     Attrib V30    -0.24676548185415134
#>     Attrib V31    -0.7857802231240135
#>     Attrib V32    0.11260723932919954
#>     Attrib V33    0.5140403723626418
#>     Attrib V34    -0.023673386140487897
#>     Attrib V35    -0.0714302331140111
#>     Attrib V36    -0.41585005205703407
#>     Attrib V37    -0.14621144711571282
#>     Attrib V38    0.39165426519777985
#>     Attrib V39    -0.20563102610611672
#>     Attrib V4    0.19843335322729666
#>     Attrib V40    -0.40514590838905656
#>     Attrib V41    -0.22927437970962872
#>     Attrib V42    0.15680974472377449
#>     Attrib V43    0.19687191259612896
#>     Attrib V44    0.2340189491173893
#>     Attrib V45    0.0997874557705527
#>     Attrib V46    -0.06919859620042958
#>     Attrib V47    -0.023962090663128318
#>     Attrib V48    0.2147925635884184
#>     Attrib V49    0.13203486435766207
#>     Attrib V5    -0.06985653622838818
#>     Attrib V50    -0.3736599252708982
#>     Attrib V51    0.07081517557762194
#>     Attrib V52    0.1489255314677973
#>     Attrib V53    0.2102119359171153
#>     Attrib V54    0.6950085635263439
#>     Attrib V55    0.4861364110284484
#>     Attrib V56    0.3077370356662709
#>     Attrib V57    0.0414970339063725
#>     Attrib V58    0.31094195460490864
#>     Attrib V59    0.43948251303250047
#>     Attrib V6    -0.4354727010377715
#>     Attrib V60    0.19027329417223876
#>     Attrib V7    -0.24616675160703447
#>     Attrib V8    -0.08505130268298368
#>     Attrib V9    -0.06357741173767364
#> Sigmoid Node 32
#>     Inputs    Weights
#>     Threshold    -0.16221551808137008
#>     Attrib V1    0.10835232550242349
#>     Attrib V10    -0.08119658984179444
#>     Attrib V11    0.028634526364026004
#>     Attrib V12    -0.02826573218972339
#>     Attrib V13    -0.041082331404542614
#>     Attrib V14    0.09736962646633829
#>     Attrib V15    0.07022529631097613
#>     Attrib V16    0.08074519273972564
#>     Attrib V17    0.01982861151922003
#>     Attrib V18    0.0809222751983014
#>     Attrib V19    0.011532362697413827
#>     Attrib V2    0.059271187938547513
#>     Attrib V20    0.0276885503031599
#>     Attrib V21    -0.02344786851136572
#>     Attrib V22    -0.04493481800157109
#>     Attrib V23    0.02866378323729096
#>     Attrib V24    0.0012185460301754538
#>     Attrib V25    -0.0777674072139154
#>     Attrib V26    -0.17723607095571106
#>     Attrib V27    -0.15849379877743908
#>     Attrib V28    -0.12456664193918364
#>     Attrib V29    -0.10625542931567349
#>     Attrib V3    0.07443452149166895
#>     Attrib V30    -0.030107675262729602
#>     Attrib V31    -0.25649081745278146
#>     Attrib V32    0.05498359820018161
#>     Attrib V33    0.2090378724040321
#>     Attrib V34    0.0559034251398566
#>     Attrib V35    0.04036528188633877
#>     Attrib V36    -0.06636864856618814
#>     Attrib V37    -0.0661284460504036
#>     Attrib V38    0.035028169489423444
#>     Attrib V39    -0.07327302843006782
#>     Attrib V4    0.0859679006888631
#>     Attrib V40    -0.13669507509361295
#>     Attrib V41    -0.0770705064384801
#>     Attrib V42    0.04360881865375596
#>     Attrib V43    -0.022367515758798587
#>     Attrib V44    0.06973488666661136
#>     Attrib V45    0.07058233218474834
#>     Attrib V46    -0.0017379582712297816
#>     Attrib V47    0.012907978543757508
#>     Attrib V48    0.063731323574387
#>     Attrib V49    0.10475698630787023
#>     Attrib V5    0.047129900866733465
#>     Attrib V50    -0.12878399751338573
#>     Attrib V51    0.09777020094329068
#>     Attrib V52    0.10185554470920913
#>     Attrib V53    0.08795190665315097
#>     Attrib V54    0.1336597229896993
#>     Attrib V55    0.1373139523897293
#>     Attrib V56    0.09384204675634693
#>     Attrib V57    0.03864346970002321
#>     Attrib V58    0.16514189104310234
#>     Attrib V59    0.12534315272761914
#>     Attrib V6    -0.05812118986286031
#>     Attrib V60    0.03542679558565531
#>     Attrib V7    -0.07182621041741567
#>     Attrib V8    0.010965858898103005
#>     Attrib V9    0.01239458634786001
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
#>  0.2753623 
```
