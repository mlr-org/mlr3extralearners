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
#>     Threshold    -0.048349135978528426
#>     Node 2    2.221525672602496
#>     Node 3    1.6664905973058315
#>     Node 4    0.863320160327432
#>     Node 5    -1.0425419181442972
#>     Node 6    1.4472591186895565
#>     Node 7    3.2615697396214176
#>     Node 8    0.9639111604948751
#>     Node 9    2.1079657922176023
#>     Node 10    -2.0498565477497146
#>     Node 11    1.0949066170842328
#>     Node 12    1.503500450129972
#>     Node 13    0.020600864483644683
#>     Node 14    1.384009880658828
#>     Node 15    -2.484580106562437
#>     Node 16    -0.3187300306692164
#>     Node 17    0.5579945492048474
#>     Node 18    -0.5380356906226224
#>     Node 19    2.134873729075197
#>     Node 20    2.0361229231508564
#>     Node 21    -2.3203575429295755
#>     Node 22    0.5722054709870729
#>     Node 23    1.1313593329965033
#>     Node 24    -1.4876155466903267
#>     Node 25    5.126893362206801
#>     Node 26    3.9914536000023644E-4
#>     Node 27    1.8560992197976107
#>     Node 28    -2.0938349945607984
#>     Node 29    0.4768116684221405
#>     Node 30    -0.7373269137544689
#>     Node 31    1.1688683895533634
#>     Node 32    0.630165782335493
#> Sigmoid Node 1
#>     Inputs    Weights
#>     Threshold    0.07505111776526006
#>     Node 2    -2.278876914474901
#>     Node 3    -1.6555404263873013
#>     Node 4    -0.8215861517996492
#>     Node 5    1.0466139414347448
#>     Node 6    -1.4349209370177907
#>     Node 7    -3.246350544924402
#>     Node 8    -0.9869760096607346
#>     Node 9    -2.080822504850703
#>     Node 10    1.992773469532695
#>     Node 11    -1.0546947962747322
#>     Node 12    -1.5719822236058176
#>     Node 13    0.022574615887033297
#>     Node 14    -1.3166672310698793
#>     Node 15    2.482375733701076
#>     Node 16    0.28655722964888863
#>     Node 17    -0.5269213526476726
#>     Node 18    0.5638078938136
#>     Node 19    -2.1168261518072438
#>     Node 20    -2.022310390562212
#>     Node 21    2.3854028538702288
#>     Node 22    -0.626313912584698
#>     Node 23    -1.184731054420821
#>     Node 24    1.4852913008698247
#>     Node 25    -5.133746009713598
#>     Node 26    -0.09388463068812163
#>     Node 27    -1.8801291763973056
#>     Node 28    2.0558374619527653
#>     Node 29    -0.5106412408603261
#>     Node 30    0.7926754141505767
#>     Node 31    -1.1181705632140595
#>     Node 32    -0.6508659608299598
#> Sigmoid Node 2
#>     Inputs    Weights
#>     Threshold    0.12103288199518794
#>     Attrib V1    0.6954379641647191
#>     Attrib V10    -0.20161694328259452
#>     Attrib V11    0.2654505398789241
#>     Attrib V12    -0.19673855906925253
#>     Attrib V13    -0.5443038928423329
#>     Attrib V14    -0.30704296884001353
#>     Attrib V15    0.17892712058001004
#>     Attrib V16    0.4386311280046622
#>     Attrib V17    0.24692578933313955
#>     Attrib V18    0.04524413035542784
#>     Attrib V19    -0.038661940773711975
#>     Attrib V2    0.27739521258940125
#>     Attrib V20    0.3313583356834335
#>     Attrib V21    0.5121466570996076
#>     Attrib V22    0.250899065440748
#>     Attrib V23    0.2968990348712704
#>     Attrib V24    -0.1807531333995439
#>     Attrib V25    -1.0763040878088053
#>     Attrib V26    -0.6554284377063042
#>     Attrib V27    -0.8583609247677836
#>     Attrib V28    -0.44769196466894173
#>     Attrib V29    -0.430042670946788
#>     Attrib V3    -0.15723009327834594
#>     Attrib V30    0.2769413618427843
#>     Attrib V31    -1.181742628984177
#>     Attrib V32    0.04217066182318381
#>     Attrib V33    0.5705139200475556
#>     Attrib V34    -0.436472573032829
#>     Attrib V35    -0.9195118635830131
#>     Attrib V36    -0.9471075049648132
#>     Attrib V37    -0.9294417260512469
#>     Attrib V38    0.18740375917564323
#>     Attrib V39    0.4642797716981617
#>     Attrib V4    0.5296128375167672
#>     Attrib V40    -0.3893975815452228
#>     Attrib V41    -0.10530919323256138
#>     Attrib V42    0.5248772808122033
#>     Attrib V43    0.41742329989646954
#>     Attrib V44    0.480423867118284
#>     Attrib V45    0.25182603008607723
#>     Attrib V46    -0.07763663332104877
#>     Attrib V47    -0.3592740370260516
#>     Attrib V48    0.11170519068950265
#>     Attrib V49    0.4080221177227758
#>     Attrib V5    0.3813668308829694
#>     Attrib V50    -0.288179321101239
#>     Attrib V51    0.16477990946877447
#>     Attrib V52    0.25192682167771785
#>     Attrib V53    -0.24813125399109293
#>     Attrib V54    0.39067584863507704
#>     Attrib V55    0.21305790586883339
#>     Attrib V56    0.14769991650062222
#>     Attrib V57    0.46543929422864133
#>     Attrib V58    0.5022983649818348
#>     Attrib V59    0.4698833760499906
#>     Attrib V6    -0.47380264763153074
#>     Attrib V60    0.16008851409292685
#>     Attrib V7    -0.15546420535252267
#>     Attrib V8    0.19966514270921218
#>     Attrib V9    0.3118596792737116
#> Sigmoid Node 3
#>     Inputs    Weights
#>     Threshold    0.07101267798536882
#>     Attrib V1    0.47473461047821347
#>     Attrib V10    -0.21414353007928413
#>     Attrib V11    0.14725113480396668
#>     Attrib V12    -0.10906866865789674
#>     Attrib V13    -0.35698413770081283
#>     Attrib V14    -0.2029458968380262
#>     Attrib V15    0.21454536460603657
#>     Attrib V16    0.32067458565881335
#>     Attrib V17    0.20534737319454216
#>     Attrib V18    0.023667105984812
#>     Attrib V19    0.008801343775104054
#>     Attrib V2    0.23203059560954625
#>     Attrib V20    0.18053301244813214
#>     Attrib V21    0.27108107675555126
#>     Attrib V22    0.17709007825609402
#>     Attrib V23    0.256623248998643
#>     Attrib V24    -0.045662192654994986
#>     Attrib V25    -0.6494741421825273
#>     Attrib V26    -0.4291395227822637
#>     Attrib V27    -0.6355802671581156
#>     Attrib V28    -0.3662529722046966
#>     Attrib V29    -0.4017577858139064
#>     Attrib V3    -0.11570138075838647
#>     Attrib V30    0.18715324314259335
#>     Attrib V31    -0.7988471485078197
#>     Attrib V32    0.11413837069844461
#>     Attrib V33    0.47170726650257366
#>     Attrib V34    -0.3822343681766223
#>     Attrib V35    -0.6988087785446672
#>     Attrib V36    -0.762932493174838
#>     Attrib V37    -0.7412188434627675
#>     Attrib V38    0.006173663565475385
#>     Attrib V39    0.3150420500144725
#>     Attrib V4    0.3976064315164385
#>     Attrib V40    -0.2869211823940437
#>     Attrib V41    -0.0337345796205016
#>     Attrib V42    0.3996911762325771
#>     Attrib V43    0.2740808102488834
#>     Attrib V44    0.35490040061150524
#>     Attrib V45    0.15200381517665093
#>     Attrib V46    -0.08499678695166189
#>     Attrib V47    -0.23697508788736713
#>     Attrib V48    0.0242177649739321
#>     Attrib V49    0.25973571921676
#>     Attrib V5    0.29910099149044733
#>     Attrib V50    -0.1931987345416618
#>     Attrib V51    0.10265275318979256
#>     Attrib V52    0.2359468732991118
#>     Attrib V53    -0.13354781928157686
#>     Attrib V54    0.3939284270830028
#>     Attrib V55    0.23532251882603367
#>     Attrib V56    0.15449768540586406
#>     Attrib V57    0.4225485974750046
#>     Attrib V58    0.47716751333628327
#>     Attrib V59    0.389530014786538
#>     Attrib V6    -0.2980026258282612
#>     Attrib V60    0.1400959259546045
#>     Attrib V7    -0.16026012791702393
#>     Attrib V8    0.13312408147063154
#>     Attrib V9    0.17099190100100164
#> Sigmoid Node 4
#>     Inputs    Weights
#>     Threshold    0.01827465185766668
#>     Attrib V1    0.19854937943410134
#>     Attrib V10    -0.12978396542055884
#>     Attrib V11    0.1670845036630944
#>     Attrib V12    0.010322821890462972
#>     Attrib V13    -0.1956098416447099
#>     Attrib V14    -0.1509785964890344
#>     Attrib V15    0.035394231306053334
#>     Attrib V16    0.054775267343073065
#>     Attrib V17    0.061431338894644666
#>     Attrib V18    -0.022009349422661986
#>     Attrib V19    -0.0805119789617659
#>     Attrib V2    0.09187486041603295
#>     Attrib V20    0.04200164231910453
#>     Attrib V21    0.1221657471007384
#>     Attrib V22    -0.07997581234943421
#>     Attrib V23    0.08987704897586199
#>     Attrib V24    -0.014121316465859202
#>     Attrib V25    -0.3458484687153917
#>     Attrib V26    -0.15231317623536095
#>     Attrib V27    -0.2721198715848345
#>     Attrib V28    0.028692308595076682
#>     Attrib V29    0.024239067238792312
#>     Attrib V3    -0.10340131423884846
#>     Attrib V30    0.155605827575761
#>     Attrib V31    -0.46728295919748236
#>     Attrib V32    0.06914940749731041
#>     Attrib V33    0.2983160692647048
#>     Attrib V34    -0.1068117103384276
#>     Attrib V35    -0.22929268661987898
#>     Attrib V36    -0.38594208623310405
#>     Attrib V37    -0.34779841388777705
#>     Attrib V38    -0.022091434274427363
#>     Attrib V39    0.1792936341664692
#>     Attrib V4    0.22457839270915148
#>     Attrib V40    -0.19844648781054716
#>     Attrib V41    -0.03388446427407936
#>     Attrib V42    0.21173818888216697
#>     Attrib V43    0.09177866956546821
#>     Attrib V44    0.26543989995702877
#>     Attrib V45    0.2811571728794509
#>     Attrib V46    5.850775545206216E-4
#>     Attrib V47    -0.11266478953154412
#>     Attrib V48    0.13362135736143724
#>     Attrib V49    0.19117469982248786
#>     Attrib V5    0.2293290141759725
#>     Attrib V50    -0.13835852042959693
#>     Attrib V51    0.12346538834050796
#>     Attrib V52    0.15560566819889565
#>     Attrib V53    -0.03811309310998511
#>     Attrib V54    0.11152434880761997
#>     Attrib V55    0.11411955490196755
#>     Attrib V56    -0.03564944605510837
#>     Attrib V57    0.20826376813780845
#>     Attrib V58    0.1850836420136449
#>     Attrib V59    0.0748837742030773
#>     Attrib V6    -0.1806299868433654
#>     Attrib V60    -0.06261092635752281
#>     Attrib V7    -0.15987850242610402
#>     Attrib V8    -0.08656787514297566
#>     Attrib V9    0.18180701102110447
#> Sigmoid Node 5
#>     Inputs    Weights
#>     Threshold    -0.32559725405577533
#>     Attrib V1    -0.20287725215102112
#>     Attrib V10    0.10335041158570692
#>     Attrib V11    -0.3521880848007184
#>     Attrib V12    -0.17922610915418416
#>     Attrib V13    0.18503749903232147
#>     Attrib V14    0.39926628646169987
#>     Attrib V15    0.15308268187037888
#>     Attrib V16    -0.010950802112071707
#>     Attrib V17    0.0076485502481849306
#>     Attrib V18    -0.005607446851463235
#>     Attrib V19    -0.02038222468411569
#>     Attrib V2    0.0035431092897453553
#>     Attrib V20    -0.1958356735398102
#>     Attrib V21    -0.16558816728189027
#>     Attrib V22    0.0034251058865237354
#>     Attrib V23    -0.2310157543142865
#>     Attrib V24    -0.1777360280264201
#>     Attrib V25    0.4009943731598555
#>     Attrib V26    0.016706474547503486
#>     Attrib V27    0.167281497329166
#>     Attrib V28    -0.1865972940019738
#>     Attrib V29    0.010908321384441904
#>     Attrib V3    0.3493407462754307
#>     Attrib V30    -0.06513532609199181
#>     Attrib V31    0.862648667066084
#>     Attrib V32    -0.028813170410023795
#>     Attrib V33    -0.41708220549691244
#>     Attrib V34    0.1399192294572621
#>     Attrib V35    0.35481250551531
#>     Attrib V36    0.6133255910747507
#>     Attrib V37    0.44553274243846264
#>     Attrib V38    -0.07855414819331707
#>     Attrib V39    -0.24681599183842906
#>     Attrib V4    -0.3928253863094227
#>     Attrib V40    0.3137855444275647
#>     Attrib V41    -0.1738173256810308
#>     Attrib V42    -0.3727524531792478
#>     Attrib V43    -0.24091478916985376
#>     Attrib V44    -0.3294442910996931
#>     Attrib V45    -0.41022748373026513
#>     Attrib V46    -0.09364114692737727
#>     Attrib V47    0.14313915488595638
#>     Attrib V48    -0.1981419836911074
#>     Attrib V49    -0.2844045425645462
#>     Attrib V5    -0.4091651778376819
#>     Attrib V50    0.32853432557188283
#>     Attrib V51    -0.10533561879273441
#>     Attrib V52    -0.2283399791124249
#>     Attrib V53    0.13028860650797858
#>     Attrib V54    -0.17853563160371136
#>     Attrib V55    -0.08846971566192827
#>     Attrib V56    0.1665186419879587
#>     Attrib V57    -0.23039355189959793
#>     Attrib V58    -0.25540020093434407
#>     Attrib V59    -0.09450457051228915
#>     Attrib V6    0.2615964477608438
#>     Attrib V60    0.12291013552601246
#>     Attrib V7    0.2514267144200504
#>     Attrib V8    0.09867900489843287
#>     Attrib V9    -0.2989030329245067
#> Sigmoid Node 6
#>     Inputs    Weights
#>     Threshold    0.12127757978787515
#>     Attrib V1    0.4138908141703547
#>     Attrib V10    -0.2573299675108419
#>     Attrib V11    0.1477723769368498
#>     Attrib V12    -0.03288282579005015
#>     Attrib V13    -0.3569563488977703
#>     Attrib V14    -0.21779191047811983
#>     Attrib V15    0.11705658337065718
#>     Attrib V16    0.33516670871425563
#>     Attrib V17    0.18584597460477925
#>     Attrib V18    0.12081128663433748
#>     Attrib V19    -0.03496280164290308
#>     Attrib V2    0.1570072979016808
#>     Attrib V20    0.13663718313391784
#>     Attrib V21    0.27240156632676366
#>     Attrib V22    0.09951571874525457
#>     Attrib V23    0.2438739106719344
#>     Attrib V24    0.09683419427915964
#>     Attrib V25    -0.4328636081588904
#>     Attrib V26    -0.2937329206514799
#>     Attrib V27    -0.4599102202445122
#>     Attrib V28    -0.29243787352164174
#>     Attrib V29    -0.28716225122471795
#>     Attrib V3    -0.1380088488475012
#>     Attrib V30    0.13280928050618412
#>     Attrib V31    -0.7270005919134629
#>     Attrib V32    0.12845938081057656
#>     Attrib V33    0.4098873274605986
#>     Attrib V34    -0.3442028928475442
#>     Attrib V35    -0.6090761543048373
#>     Attrib V36    -0.7269470063564879
#>     Attrib V37    -0.661361980471341
#>     Attrib V38    -0.009660379703693794
#>     Attrib V39    0.21728156396617065
#>     Attrib V4    0.3559712020774735
#>     Attrib V40    -0.3105310619577677
#>     Attrib V41    0.03784308402637478
#>     Attrib V42    0.38306793225737185
#>     Attrib V43    0.2442546390274911
#>     Attrib V44    0.29860933179941
#>     Attrib V45    0.15744824243588676
#>     Attrib V46    -0.05794446577871678
#>     Attrib V47    -0.23199565462028635
#>     Attrib V48    0.042495747820017644
#>     Attrib V49    0.23013372390747946
#>     Attrib V5    0.278523891615259
#>     Attrib V50    -0.13762170210675245
#>     Attrib V51    0.13000598813858463
#>     Attrib V52    0.19199287184224623
#>     Attrib V53    0.020570642146320043
#>     Attrib V54    0.3065271120939318
#>     Attrib V55    0.14089416983879352
#>     Attrib V56    0.13250533598196593
#>     Attrib V57    0.40927350894044023
#>     Attrib V58    0.40542869990064456
#>     Attrib V59    0.3702559724360314
#>     Attrib V6    -0.17202330534573518
#>     Attrib V60    0.1766253247601867
#>     Attrib V7    -0.1301205414783998
#>     Attrib V8    0.08925180209642818
#>     Attrib V9    0.2092992104869734
#> Sigmoid Node 7
#>     Inputs    Weights
#>     Threshold    0.5489872757075467
#>     Attrib V1    0.7275705944000626
#>     Attrib V10    0.6529327869972282
#>     Attrib V11    1.184212034456142
#>     Attrib V12    0.5100347746805381
#>     Attrib V13    0.0022587759943987944
#>     Attrib V14    -0.5270288114088073
#>     Attrib V15    -0.38841348172014306
#>     Attrib V16    -0.5364890915663368
#>     Attrib V17    -0.2978184523687056
#>     Attrib V18    -0.04619669225054417
#>     Attrib V19    -0.17632200390764588
#>     Attrib V2    0.5438449149867481
#>     Attrib V20    0.4955284501265368
#>     Attrib V21    0.7668183102957121
#>     Attrib V22    -0.055664535173861086
#>     Attrib V23    0.6541164339247918
#>     Attrib V24    0.6342696823588831
#>     Attrib V25    0.07822151618993772
#>     Attrib V26    0.8792878526839816
#>     Attrib V27    0.7047868298836607
#>     Attrib V28    1.9092245480700563
#>     Attrib V29    1.874094608057203
#>     Attrib V3    -0.4560540008733601
#>     Attrib V30    0.6812594383666085
#>     Attrib V31    -1.0005124272242312
#>     Attrib V32    -0.05554777771095419
#>     Attrib V33    0.1447617455169017
#>     Attrib V34    -0.14757757967368396
#>     Attrib V35    0.41738513104162406
#>     Attrib V36    -0.3935688827477791
#>     Attrib V37    -0.19763396986917897
#>     Attrib V38    -0.22386027290852162
#>     Attrib V39    0.4115760621246197
#>     Attrib V4    0.5836906782554413
#>     Attrib V40    -0.33534435495957093
#>     Attrib V41    0.2492099943737977
#>     Attrib V42    0.012796977420854025
#>     Attrib V43    -0.17520056569855688
#>     Attrib V44    0.6476605794661474
#>     Attrib V45    1.226047114369348
#>     Attrib V46    0.7332030982085432
#>     Attrib V47    0.6066451551865507
#>     Attrib V48    0.8767822876146626
#>     Attrib V49    0.6567846058330259
#>     Attrib V5    0.8140273378681829
#>     Attrib V50    0.20813206598421022
#>     Attrib V51    0.6828885307586112
#>     Attrib V52    0.611752838316346
#>     Attrib V53    0.42729977615883
#>     Attrib V54    0.08694115930467454
#>     Attrib V55    -0.2686106577969404
#>     Attrib V56    -1.0969966019661235
#>     Attrib V57    -0.08058074548995468
#>     Attrib V58    0.10429036113137953
#>     Attrib V59    -0.4628897434953954
#>     Attrib V6    0.3299561042440956
#>     Attrib V60    -0.22923233038021304
#>     Attrib V7    0.10852118297664667
#>     Attrib V8    -0.07075628715476052
#>     Attrib V9    1.0136123762580724
#> Sigmoid Node 8
#>     Inputs    Weights
#>     Threshold    0.1121909200426168
#>     Attrib V1    0.21164266419498043
#>     Attrib V10    -0.004544205734738235
#>     Attrib V11    0.3251411999337723
#>     Attrib V12    0.0831394587039479
#>     Attrib V13    -0.20556195976770403
#>     Attrib V14    -0.2917402792945449
#>     Attrib V15    -0.14818685934426737
#>     Attrib V16    -0.08271166172331458
#>     Attrib V17    -0.13170895704803237
#>     Attrib V18    -0.17401267973326398
#>     Attrib V19    -0.21065949741789927
#>     Attrib V2    0.14522539510179244
#>     Attrib V20    -0.09535002077268134
#>     Attrib V21    -2.4594122115074025E-4
#>     Attrib V22    -0.22032960440894184
#>     Attrib V23    0.0010247111605277913
#>     Attrib V24    0.015129655701972168
#>     Attrib V25    -0.255309275315785
#>     Attrib V26    0.10092508048400192
#>     Attrib V27    0.03425229331620529
#>     Attrib V28    0.33162573578340837
#>     Attrib V29    0.31533069549835224
#>     Attrib V3    -0.20350012559391406
#>     Attrib V30    0.28538074453376877
#>     Attrib V31    -0.4928469846366339
#>     Attrib V32    0.08001754421759542
#>     Attrib V33    0.3384298618879227
#>     Attrib V34    -0.020613115419725315
#>     Attrib V35    -0.07334777998469459
#>     Attrib V36    -0.2818516966944383
#>     Attrib V37    -0.30174466093068825
#>     Attrib V38    0.0020127238967449558
#>     Attrib V39    0.165795039784131
#>     Attrib V4    0.3353429182342016
#>     Attrib V40    -0.265084367353564
#>     Attrib V41    -0.05997049412214256
#>     Attrib V42    0.04428258823445074
#>     Attrib V43    0.058517089526735906
#>     Attrib V44    0.3521096458329402
#>     Attrib V45    0.44884433305272325
#>     Attrib V46    0.20426945417325867
#>     Attrib V47    0.06267762178798353
#>     Attrib V48    0.33175607603819957
#>     Attrib V49    0.2815985897694113
#>     Attrib V5    0.2048562963312768
#>     Attrib V50    -0.13090787285892946
#>     Attrib V51    0.14802629532432732
#>     Attrib V52    0.19738032055988786
#>     Attrib V53    0.006277197188901699
#>     Attrib V54    0.1290792573892732
#>     Attrib V55    0.03941621326914758
#>     Attrib V56    -0.3198210690616325
#>     Attrib V57    0.19960258740073836
#>     Attrib V58    0.12337901156334274
#>     Attrib V59    -0.05279661068104121
#>     Attrib V6    -0.16263139693446999
#>     Attrib V60    -0.11131200713274998
#>     Attrib V7    -0.1778178116674958
#>     Attrib V8    -0.09936280014916539
#>     Attrib V9    0.2746277122746755
#> Sigmoid Node 9
#>     Inputs    Weights
#>     Threshold    0.07088262783970631
#>     Attrib V1    0.5533051752644037
#>     Attrib V10    0.5205176386610485
#>     Attrib V11    0.8883448017438499
#>     Attrib V12    0.5571995796927662
#>     Attrib V13    0.09748486504510286
#>     Attrib V14    -0.32874680015254437
#>     Attrib V15    -0.38533733788826346
#>     Attrib V16    -0.5870483821037095
#>     Attrib V17    -0.46620679762117784
#>     Attrib V18    -0.35778974417776827
#>     Attrib V19    -0.4475823994767218
#>     Attrib V2    0.4849395995569583
#>     Attrib V20    0.05971751056528915
#>     Attrib V21    0.21991393654587818
#>     Attrib V22    -0.3044845023143936
#>     Attrib V23    0.033184878200453134
#>     Attrib V24    0.03594210209960537
#>     Attrib V25    -0.13181371722636345
#>     Attrib V26    0.6100081556203627
#>     Attrib V27    0.5520865222835517
#>     Attrib V28    1.1240948577181509
#>     Attrib V29    1.06134437922292
#>     Attrib V3    -0.1825575098001937
#>     Attrib V30    0.4734339763715
#>     Attrib V31    -0.6079951523375515
#>     Attrib V32    0.0016960263543642632
#>     Attrib V33    0.2877961982557192
#>     Attrib V34    0.21289053102992841
#>     Attrib V35    0.4528140200871869
#>     Attrib V36    -0.09607949639372779
#>     Attrib V37    -0.06612048408967532
#>     Attrib V38    -0.0854027126757789
#>     Attrib V39    0.2860578317459334
#>     Attrib V4    0.5854235031808336
#>     Attrib V40    -0.3846064055315934
#>     Attrib V41    -0.025176342608290592
#>     Attrib V42    -0.07506137018629924
#>     Attrib V43    -0.06223770328387202
#>     Attrib V44    0.4210039509595436
#>     Attrib V45    0.9144144918824283
#>     Attrib V46    0.6214784890979259
#>     Attrib V47    0.4188543125147595
#>     Attrib V48    0.6381704043279828
#>     Attrib V49    0.48052335639890764
#>     Attrib V5    0.44770003676674275
#>     Attrib V50    0.02278378772804506
#>     Attrib V51    0.44547180256281194
#>     Attrib V52    0.41308620418687364
#>     Attrib V53    -5.323497294904943E-4
#>     Attrib V54    0.029444478523924088
#>     Attrib V55    0.006654255369167835
#>     Attrib V56    -0.683621521736168
#>     Attrib V57    -0.10526819669206121
#>     Attrib V58    0.02971163800760927
#>     Attrib V59    -0.48089132668708506
#>     Attrib V6    0.07820880384838973
#>     Attrib V60    -0.4489250286035503
#>     Attrib V7    -0.07824841056968933
#>     Attrib V8    -0.14116047843029764
#>     Attrib V9    0.7059369631557366
#> Sigmoid Node 10
#>     Inputs    Weights
#>     Threshold    -0.3774482943489309
#>     Attrib V1    -0.3827088584390891
#>     Attrib V10    0.16991437006270968
#>     Attrib V11    -0.47655953742357215
#>     Attrib V12    -0.07433913414857651
#>     Attrib V13    0.400485361039795
#>     Attrib V14    0.5575528879254379
#>     Attrib V15    0.035409892257783314
#>     Attrib V16    -0.21749882700309323
#>     Attrib V17    -0.3075322049731927
#>     Attrib V18    -0.183174646027628
#>     Attrib V19    -0.027867055912611738
#>     Attrib V2    -0.0329380469759539
#>     Attrib V20    -0.18598011709460116
#>     Attrib V21    -0.35234015786696554
#>     Attrib V22    -0.3537286570986116
#>     Attrib V23    -0.7194310831213684
#>     Attrib V24    -0.35551128429972817
#>     Attrib V25    0.5789841265621545
#>     Attrib V26    0.18856906416477157
#>     Attrib V27    0.47986320336906174
#>     Attrib V28    0.030775004803934268
#>     Attrib V29    0.19443626153091173
#>     Attrib V3    0.41177953615303275
#>     Attrib V30    -0.21598906501043244
#>     Attrib V31    1.2057982113667158
#>     Attrib V32    -0.2639440601185654
#>     Attrib V33    -0.6604087184863681
#>     Attrib V34    0.6121922097994796
#>     Attrib V35    1.0808531864474944
#>     Attrib V36    1.1518080960175154
#>     Attrib V37    1.0249561751406593
#>     Attrib V38    -0.007430128105228803
#>     Attrib V39    -0.3555818564100127
#>     Attrib V4    -0.6109634035653476
#>     Attrib V40    0.4806615730459293
#>     Attrib V41    -0.22350969153608533
#>     Attrib V42    -0.8320023955910909
#>     Attrib V43    -0.6170508387848228
#>     Attrib V44    -0.5557192096777953
#>     Attrib V45    -0.2222768248914356
#>     Attrib V46    0.11455081039653404
#>     Attrib V47    0.31411896333535105
#>     Attrib V48    -0.24575999333616258
#>     Attrib V49    -0.5530087447507298
#>     Attrib V5    -0.6252915538618489
#>     Attrib V50    0.3395045448364226
#>     Attrib V51    -0.2640303200529171
#>     Attrib V52    -0.3769833393663401
#>     Attrib V53    0.15438686264457668
#>     Attrib V54    -0.3711241728965557
#>     Attrib V55    -0.08771965231426816
#>     Attrib V56    -0.11696660775159658
#>     Attrib V57    -0.505670251749165
#>     Attrib V58    -0.5444833369668207
#>     Attrib V59    -0.5174450790323616
#>     Attrib V6    0.4337468667818335
#>     Attrib V60    -0.11995779794936084
#>     Attrib V7    0.2814411381154926
#>     Attrib V8    -0.07840396358468742
#>     Attrib V9    -0.40210022114065036
#> Sigmoid Node 11
#>     Inputs    Weights
#>     Threshold    0.12869909911641017
#>     Attrib V1    0.22220782196089092
#>     Attrib V10    -0.11470959729469919
#>     Attrib V11    0.2874883347724372
#>     Attrib V12    0.08704723866491008
#>     Attrib V13    -0.33776110432337536
#>     Attrib V14    -0.36932640371749387
#>     Attrib V15    -0.1606438561730407
#>     Attrib V16    -0.047465699240183595
#>     Attrib V17    0.015825471833326516
#>     Attrib V18    -0.05918048832152418
#>     Attrib V19    -0.16893341193419573
#>     Attrib V2    0.08896841461885817
#>     Attrib V20    0.03572458340529399
#>     Attrib V21    0.044519533236950605
#>     Attrib V22    -0.14276498706467422
#>     Attrib V23    0.09961051988013038
#>     Attrib V24    0.006427685106680201
#>     Attrib V25    -0.3315806000168612
#>     Attrib V26    -0.11814175536315333
#>     Attrib V27    -0.18167493746944205
#>     Attrib V28    0.19015246165587252
#>     Attrib V29    0.12637490591501935
#>     Attrib V3    -0.2855112560530077
#>     Attrib V30    0.2832758251361879
#>     Attrib V31    -0.6534415328257315
#>     Attrib V32    0.07690983723556423
#>     Attrib V33    0.38552208856100034
#>     Attrib V34    -0.02695600645331409
#>     Attrib V35    -0.12411334384905025
#>     Attrib V36    -0.387506246644867
#>     Attrib V37    -0.38768973778316873
#>     Attrib V38    0.061853854588584285
#>     Attrib V39    0.20687269755859186
#>     Attrib V4    0.27947140300365897
#>     Attrib V40    -0.3219392777765762
#>     Attrib V41    -0.06757047456453062
#>     Attrib V42    0.22600208167232955
#>     Attrib V43    0.12630662834951312
#>     Attrib V44    0.4069897213418529
#>     Attrib V45    0.4749147300606483
#>     Attrib V46    0.09411693981815453
#>     Attrib V47    -0.04442638976219017
#>     Attrib V48    0.2493805854497218
#>     Attrib V49    0.22970827767294894
#>     Attrib V5    0.2638561206139843
#>     Attrib V50    -0.23067390296069207
#>     Attrib V51    0.17411508086656435
#>     Attrib V52    0.14637665215094667
#>     Attrib V53    -0.18292126588527388
#>     Attrib V54    0.1871734922398283
#>     Attrib V55    0.06481929980320404
#>     Attrib V56    -0.21145671315159956
#>     Attrib V57    0.17146051551084981
#>     Attrib V58    0.19606893769132314
#>     Attrib V59    -0.09279446072827437
#>     Attrib V6    -0.18677657800710656
#>     Attrib V60    -0.17344504392347398
#>     Attrib V7    -0.26240482826319395
#>     Attrib V8    -0.10088261037966502
#>     Attrib V9    0.27978577105964725
#> Sigmoid Node 12
#>     Inputs    Weights
#>     Threshold    0.30192277358402575
#>     Attrib V1    0.39650459360384627
#>     Attrib V10    0.007139540550011404
#>     Attrib V11    0.5623432138375788
#>     Attrib V12    0.05898007189850405
#>     Attrib V13    -0.36373896662615196
#>     Attrib V14    -0.4879218928486784
#>     Attrib V15    -0.26204319741312143
#>     Attrib V16    -0.17726943831512315
#>     Attrib V17    -0.11983481088401406
#>     Attrib V18    -0.11454755630041168
#>     Attrib V19    -0.17249671717141085
#>     Attrib V2    0.2543467360294134
#>     Attrib V20    0.06745919476189531
#>     Attrib V21    0.25119207045277003
#>     Attrib V22    0.03064485032439125
#>     Attrib V23    0.3651795160753693
#>     Attrib V24    0.0956338479511886
#>     Attrib V25    -0.4430568943864405
#>     Attrib V26    0.08115289746321641
#>     Attrib V27    0.0176599144000167
#>     Attrib V28    0.5843642054634594
#>     Attrib V29    0.5911629601923126
#>     Attrib V3    -0.41632238567768576
#>     Attrib V30    0.5200822901839465
#>     Attrib V31    -0.9081433533239782
#>     Attrib V32    0.053453394516248226
#>     Attrib V33    0.4814416380042831
#>     Attrib V34    -0.15934530934640684
#>     Attrib V35    -0.16476496573063687
#>     Attrib V36    -0.5494267579559133
#>     Attrib V37    -0.49330483952829696
#>     Attrib V38    -0.05326396248342993
#>     Attrib V39    0.25668761985271116
#>     Attrib V4    0.5206841689748466
#>     Attrib V40    -0.4442812043154109
#>     Attrib V41    0.01813261385355428
#>     Attrib V42    0.3142438606431515
#>     Attrib V43    0.24057737584976996
#>     Attrib V44    0.5514043705000916
#>     Attrib V45    0.7337370134282466
#>     Attrib V46    0.27793745601679265
#>     Attrib V47    0.04993893603637771
#>     Attrib V48    0.49111042306717706
#>     Attrib V49    0.4268954179486886
#>     Attrib V5    0.4402362354836689
#>     Attrib V50    -0.2689976073381199
#>     Attrib V51    0.33545138001341923
#>     Attrib V52    0.3332361596568771
#>     Attrib V53    -0.1340147235216966
#>     Attrib V54    0.11558251904292895
#>     Attrib V55    -0.17246774622724856
#>     Attrib V56    -0.47370968915793316
#>     Attrib V57    0.19756344330041098
#>     Attrib V58    0.24862260173414827
#>     Attrib V59    -0.17288739055620803
#>     Attrib V6    -0.2017895172305814
#>     Attrib V60    -0.2878847440155997
#>     Attrib V7    -0.21794306455817913
#>     Attrib V8    -0.10500339261306792
#>     Attrib V9    0.5504766625234929
#> Sigmoid Node 13
#>     Inputs    Weights
#>     Threshold    -0.20442765129183157
#>     Attrib V1    0.05070517121502439
#>     Attrib V10    0.019277561627450982
#>     Attrib V11    0.017262142427686856
#>     Attrib V12    0.02333117283446272
#>     Attrib V13    0.07906734396618942
#>     Attrib V14    0.05628073208868188
#>     Attrib V15    2.3835946263621965E-5
#>     Attrib V16    -0.011869952017777888
#>     Attrib V17    0.03181675050155597
#>     Attrib V18    0.006481113347301071
#>     Attrib V19    -0.03404854387119066
#>     Attrib V2    0.05110677060268225
#>     Attrib V20    -0.024860643860824965
#>     Attrib V21    -0.03517464518477046
#>     Attrib V22    -0.07625991194796604
#>     Attrib V23    -0.017461120152571202
#>     Attrib V24    -0.03799271668152844
#>     Attrib V25    -0.0027898775808566285
#>     Attrib V26    -0.09300226776665184
#>     Attrib V27    -0.028199751983256128
#>     Attrib V28    -0.09433091486117824
#>     Attrib V29    -0.03257895355207459
#>     Attrib V3    0.13537827607659972
#>     Attrib V30    0.012139062953398236
#>     Attrib V31    0.003034695845056563
#>     Attrib V32    0.047247273038124184
#>     Attrib V33    0.01301047211050762
#>     Attrib V34    0.06323132413634915
#>     Attrib V35    0.03960741395658047
#>     Attrib V36    0.053943806383922245
#>     Attrib V37    0.07828163615904386
#>     Attrib V38    0.05701792415102948
#>     Attrib V39    0.11855681951367616
#>     Attrib V4    0.07842607515586221
#>     Attrib V40    0.10280828919557486
#>     Attrib V41    0.07967756266827761
#>     Attrib V42    0.06719753739089354
#>     Attrib V43    0.028916717464317766
#>     Attrib V44    0.08374746086141928
#>     Attrib V45    0.04582753090461179
#>     Attrib V46    0.105578382313101
#>     Attrib V47    0.12963558483012622
#>     Attrib V48    0.07027048426346008
#>     Attrib V49    0.0972363497560983
#>     Attrib V5    0.08660403475927689
#>     Attrib V50    0.05232770660177311
#>     Attrib V51    0.059853699759193045
#>     Attrib V52    0.048405409099921866
#>     Attrib V53    0.05870887006933323
#>     Attrib V54    0.005213788091393781
#>     Attrib V55    0.041445510744314566
#>     Attrib V56    0.08053206472080482
#>     Attrib V57    0.0852307157710196
#>     Attrib V58    0.05755107865313204
#>     Attrib V59    0.09694944725466412
#>     Attrib V6    0.1010947577688832
#>     Attrib V60    0.10546529268139748
#>     Attrib V7    0.08093035741281913
#>     Attrib V8    0.010413038760052281
#>     Attrib V9    0.03718044126164293
#> Sigmoid Node 14
#>     Inputs    Weights
#>     Threshold    0.13006524241863843
#>     Attrib V1    0.4470932566498794
#>     Attrib V10    -0.1272040435541556
#>     Attrib V11    0.319396462186948
#>     Attrib V12    0.010723875571516552
#>     Attrib V13    -0.3584066558039914
#>     Attrib V14    -0.3207835558714218
#>     Attrib V15    0.08757199119848923
#>     Attrib V16    0.18568997871595525
#>     Attrib V17    0.13017399846766783
#>     Attrib V18    0.015036090024473401
#>     Attrib V19    -0.06627634140933918
#>     Attrib V2    0.21878541764434267
#>     Attrib V20    0.14126043800902496
#>     Attrib V21    0.2087317705933028
#>     Attrib V22    0.04258507460576655
#>     Attrib V23    0.2235072681876433
#>     Attrib V24    -0.046203480366567
#>     Attrib V25    -0.5485747069995792
#>     Attrib V26    -0.28754619219332406
#>     Attrib V27    -0.5302808364513293
#>     Attrib V28    -0.2652398778488775
#>     Attrib V29    -0.2500883494705348
#>     Attrib V3    -0.2446222493431085
#>     Attrib V30    0.19440124351677404
#>     Attrib V31    -0.7164054293702352
#>     Attrib V32    0.10586366559169515
#>     Attrib V33    0.4821485189875815
#>     Attrib V34    -0.2050889449093327
#>     Attrib V35    -0.4233483873200817
#>     Attrib V36    -0.6225414071163079
#>     Attrib V37    -0.5580544528459456
#>     Attrib V38    0.011280585222662712
#>     Attrib V39    0.28142679047115093
#>     Attrib V4    0.3278319682264855
#>     Attrib V40    -0.30327462567469515
#>     Attrib V41    -0.08596440560828544
#>     Attrib V42    0.24635912835127774
#>     Attrib V43    0.16790907517247464
#>     Attrib V44    0.3747161057419236
#>     Attrib V45    0.21447476340528202
#>     Attrib V46    0.0016708443103925512
#>     Attrib V47    -0.21546709813959763
#>     Attrib V48    0.1461772412906882
#>     Attrib V49    0.2922077461852112
#>     Attrib V5    0.21085798287190918
#>     Attrib V50    -0.2288263141379104
#>     Attrib V51    0.08968234658659205
#>     Attrib V52    0.18658312195458276
#>     Attrib V53    -0.19160082172801893
#>     Attrib V54    0.3604835710241186
#>     Attrib V55    0.21223788638833874
#>     Attrib V56    0.037635963476817004
#>     Attrib V57    0.32462967350563077
#>     Attrib V58    0.38187429646742627
#>     Attrib V59    0.2180627415241699
#>     Attrib V6    -0.2682935102152805
#>     Attrib V60    0.09500476459330877
#>     Attrib V7    -0.1564410923572253
#>     Attrib V8    -0.002722913647942715
#>     Attrib V9    0.25657294979975964
#> Sigmoid Node 15
#>     Inputs    Weights
#>     Threshold    -0.4003256350733166
#>     Attrib V1    -0.6180905466204532
#>     Attrib V10    0.11485789069882998
#>     Attrib V11    -0.5763189738077132
#>     Attrib V12    0.03717078464147055
#>     Attrib V13    0.47684636577602707
#>     Attrib V14    0.592776808174899
#>     Attrib V15    0.11916399539766082
#>     Attrib V16    -0.2690344502740919
#>     Attrib V17    -0.3121160179337172
#>     Attrib V18    -0.22674829206912875
#>     Attrib V19    0.00621937908676744
#>     Attrib V2    -0.09205077644293137
#>     Attrib V20    -0.30736555739585875
#>     Attrib V21    -0.590843794571531
#>     Attrib V22    -0.4631384847274468
#>     Attrib V23    -0.8817211603808975
#>     Attrib V24    -0.302298580013812
#>     Attrib V25    0.7740164260022283
#>     Attrib V26    0.26514633150999356
#>     Attrib V27    0.5615790715681697
#>     Attrib V28    0.062330562575640555
#>     Attrib V29    0.29199663794659664
#>     Attrib V3    0.4701545908027812
#>     Attrib V30    -0.3703079730525766
#>     Attrib V31    1.4615582585371438
#>     Attrib V32    -0.14061049628183692
#>     Attrib V33    -0.7625140352227846
#>     Attrib V34    0.8065915205710653
#>     Attrib V35    1.2938539089489678
#>     Attrib V36    1.2794867065468893
#>     Attrib V37    1.1716856142035794
#>     Attrib V38    -0.16655430449671885
#>     Attrib V39    -0.4769014898613951
#>     Attrib V4    -0.6657299959933383
#>     Attrib V40    0.531471985133367
#>     Attrib V41    -0.21297832828833502
#>     Attrib V42    -0.9647618373465595
#>     Attrib V43    -0.7613981902581398
#>     Attrib V44    -0.7095795000986808
#>     Attrib V45    -0.26288617981959345
#>     Attrib V46    0.20602318717709292
#>     Attrib V47    0.42225260269034254
#>     Attrib V48    -0.22446980991528853
#>     Attrib V49    -0.6774370078464151
#>     Attrib V5    -0.6305472775649844
#>     Attrib V50    0.31698118002123526
#>     Attrib V51    -0.253207801107324
#>     Attrib V52    -0.4081979190933705
#>     Attrib V53    0.1968231046644787
#>     Attrib V54    -0.43651630558879456
#>     Attrib V55    -0.03841604408682286
#>     Attrib V56    -0.14732620942752483
#>     Attrib V57    -0.5935864770017106
#>     Attrib V58    -0.6168840325696281
#>     Attrib V59    -0.5882532742212897
#>     Attrib V6    0.5332192087280184
#>     Attrib V60    -0.18277147354400794
#>     Attrib V7    0.23910538588972222
#>     Attrib V8    -0.17714441430034553
#>     Attrib V9    -0.49504296599958597
#> Sigmoid Node 16
#>     Inputs    Weights
#>     Threshold    -0.21418549254875033
#>     Attrib V1    -0.0010911931784440268
#>     Attrib V10    0.06966390060681238
#>     Attrib V11    -0.05194877698687616
#>     Attrib V12    0.009950379870909682
#>     Attrib V13    0.07912077547511584
#>     Attrib V14    0.05801919364758584
#>     Attrib V15    0.030646226828142484
#>     Attrib V16    0.0996449550792359
#>     Attrib V17    0.10885778773458166
#>     Attrib V18    0.09010371151048259
#>     Attrib V19    -0.01214032039135916
#>     Attrib V2    0.01563670201581456
#>     Attrib V20    -0.1979708412967009
#>     Attrib V21    -0.1511579545690523
#>     Attrib V22    -0.03909275574120903
#>     Attrib V23    -0.10140793459607447
#>     Attrib V24    -0.0281777698113471
#>     Attrib V25    0.04868254444855497
#>     Attrib V26    -0.11886246174654005
#>     Attrib V27    -0.10185036247212373
#>     Attrib V28    -0.07743055287964062
#>     Attrib V29    -0.05727996537090494
#>     Attrib V3    0.17562730945713875
#>     Attrib V30    0.01093542478585788
#>     Attrib V31    0.21758152783357085
#>     Attrib V32    0.07778929126107338
#>     Attrib V33    -0.03572110195642422
#>     Attrib V34    0.08224346071769403
#>     Attrib V35    0.12423380373212346
#>     Attrib V36    0.19415327857729164
#>     Attrib V37    0.2237427656010334
#>     Attrib V38    0.10315735645776072
#>     Attrib V39    0.09435779122678478
#>     Attrib V4    0.04793686563579365
#>     Attrib V40    0.20626844815645679
#>     Attrib V41    0.21821310143574854
#>     Attrib V42    0.15767683610819336
#>     Attrib V43    0.10531445049913625
#>     Attrib V44    0.050675083076977046
#>     Attrib V45    0.05501685776937474
#>     Attrib V46    0.12668213265027012
#>     Attrib V47    0.16836277125022234
#>     Attrib V48    0.06792017179308352
#>     Attrib V49    0.02631119202707776
#>     Attrib V5    0.07468202942452301
#>     Attrib V50    0.1581631797929001
#>     Attrib V51    0.13499495201332048
#>     Attrib V52    0.07672672087978477
#>     Attrib V53    0.14977126354397602
#>     Attrib V54    -0.0446912105297266
#>     Attrib V55    0.010295490439107881
#>     Attrib V56    0.15115186113647908
#>     Attrib V57    0.09620609001434105
#>     Attrib V58    0.08726756511836126
#>     Attrib V59    0.04027627662256049
#>     Attrib V6    0.1952527108478997
#>     Attrib V60    0.1544687525759478
#>     Attrib V7    0.12448048047500455
#>     Attrib V8    0.07259775018763168
#>     Attrib V9    0.04392808926068438
#> Sigmoid Node 17
#>     Inputs    Weights
#>     Threshold    -0.017112356612667995
#>     Attrib V1    0.16898566390699177
#>     Attrib V10    -0.03528053293285241
#>     Attrib V11    0.11882636299841981
#>     Attrib V12    -0.004658393755295161
#>     Attrib V13    -0.16272377673166644
#>     Attrib V14    -0.10362936889812761
#>     Attrib V15    0.05772679491575461
#>     Attrib V16    0.050339052996779675
#>     Attrib V17    0.0329232875434316
#>     Attrib V18    -0.008866252653121246
#>     Attrib V19    -0.029305672271667135
#>     Attrib V2    0.13188011497101587
#>     Attrib V20    -0.006222296849576433
#>     Attrib V21    0.004301524988726127
#>     Attrib V22    -0.031064654499220738
#>     Attrib V23    -0.03290621408286857
#>     Attrib V24    -0.019454594361497487
#>     Attrib V25    -0.22539725701137286
#>     Attrib V26    -0.12997212154465798
#>     Attrib V27    -0.1654182379989534
#>     Attrib V28    -0.09455643422081905
#>     Attrib V29    -0.1109538728159882
#>     Attrib V3    -0.05898298119590215
#>     Attrib V30    0.05878966979469887
#>     Attrib V31    -0.23669685591610629
#>     Attrib V32    0.014007514258539924
#>     Attrib V33    0.20748060081832997
#>     Attrib V34    -0.06425722224247833
#>     Attrib V35    -0.07043371199274515
#>     Attrib V36    -0.2093659868377594
#>     Attrib V37    -0.2031290123498613
#>     Attrib V38    0.07432665170886968
#>     Attrib V39    0.1428838561919743
#>     Attrib V4    0.1484336157226881
#>     Attrib V40    -0.14330633605645532
#>     Attrib V41    -0.01437115979155449
#>     Attrib V42    0.051778698164421294
#>     Attrib V43    0.09653059029408478
#>     Attrib V44    0.1803277954571163
#>     Attrib V45    0.16917959491225384
#>     Attrib V46    0.0018707853364820593
#>     Attrib V47    -0.08453562019774874
#>     Attrib V48    0.11355133307471739
#>     Attrib V49    0.057411427068744754
#>     Attrib V5    0.10092902773033001
#>     Attrib V50    -0.05618382961016556
#>     Attrib V51    0.07225305250325162
#>     Attrib V52    0.0895316070855409
#>     Attrib V53    -0.03230902394919776
#>     Attrib V54    0.09739901260413977
#>     Attrib V55    0.1519648036671604
#>     Attrib V56    0.016395247369967145
#>     Attrib V57    0.18258142495011692
#>     Attrib V58    0.09625836235512497
#>     Attrib V59    0.021139763868135725
#>     Attrib V6    -0.06443020013209913
#>     Attrib V60    0.012097261144625678
#>     Attrib V7    -0.1475537213891121
#>     Attrib V8    -0.013909838344970015
#>     Attrib V9    0.09650500536236556
#> Sigmoid Node 18
#>     Inputs    Weights
#>     Threshold    -0.31181815906935445
#>     Attrib V1    -0.04548299179862938
#>     Attrib V10    0.04133052888948089
#>     Attrib V11    -0.1972687776514435
#>     Attrib V12    -0.11328208017375105
#>     Attrib V13    0.017858159644559328
#>     Attrib V14    0.17276855149196274
#>     Attrib V15    0.059994107101962214
#>     Attrib V16    0.06018308486636519
#>     Attrib V17    0.016165344760507256
#>     Attrib V18    0.057109449034353624
#>     Attrib V19    -0.1463606432211037
#>     Attrib V2    0.06598500916591588
#>     Attrib V20    -0.2683561781270374
#>     Attrib V21    -0.16747886256378858
#>     Attrib V22    -0.007903428262412821
#>     Attrib V23    -0.059665529179728366
#>     Attrib V24    -0.026685076376785404
#>     Attrib V25    0.18181579490648353
#>     Attrib V26    -0.10676231513855063
#>     Attrib V27    -0.053640309190625984
#>     Attrib V28    -0.15927794487008912
#>     Attrib V29    -0.10003399039263222
#>     Attrib V3    0.3143145190361443
#>     Attrib V30    -0.014005801458939619
#>     Attrib V31    0.45357289317902
#>     Attrib V32    0.05299159599104959
#>     Attrib V33    -0.0964008398525538
#>     Attrib V34    0.12432953034817887
#>     Attrib V35    0.21169106890830924
#>     Attrib V36    0.43558907623032544
#>     Attrib V37    0.2995226859311655
#>     Attrib V38    0.06861050101445021
#>     Attrib V39    0.07410044261741215
#>     Attrib V4    -0.07174724600654836
#>     Attrib V40    0.33584856262768303
#>     Attrib V41    0.20871599226550583
#>     Attrib V42    0.07585072095385416
#>     Attrib V43    0.0798239644436649
#>     Attrib V44    0.027406089852902403
#>     Attrib V45    -0.15347254560280155
#>     Attrib V46    0.05147850771631902
#>     Attrib V47    0.20630325494432816
#>     Attrib V48    -0.03463702613711299
#>     Attrib V49    -0.0391035004563975
#>     Attrib V5    9.505677360216216E-4
#>     Attrib V50    0.12117774197674948
#>     Attrib V51    0.11360050921053348
#>     Attrib V52    -6.037432076227991E-4
#>     Attrib V53    0.2125698255043989
#>     Attrib V54    -0.10104926694635066
#>     Attrib V55    -0.03338535299343289
#>     Attrib V56    0.20471890251299113
#>     Attrib V57    0.013384140345108212
#>     Attrib V58    0.002608095279877206
#>     Attrib V59    0.08706247354189715
#>     Attrib V6    0.2612587895985112
#>     Attrib V60    0.2298595223710174
#>     Attrib V7    0.2425721892292263
#>     Attrib V8    0.18539016281398846
#>     Attrib V9    -0.072530221191386
#> Sigmoid Node 19
#>     Inputs    Weights
#>     Threshold    0.17491578231135652
#>     Attrib V1    0.5733608188427317
#>     Attrib V10    0.45226413395964576
#>     Attrib V11    0.8560158271816677
#>     Attrib V12    0.5528719364540188
#>     Attrib V13    0.039005480525627745
#>     Attrib V14    -0.29969122231000844
#>     Attrib V15    -0.3088088104458435
#>     Attrib V16    -0.6209437673168003
#>     Attrib V17    -0.4307767679138438
#>     Attrib V18    -0.29196533795590146
#>     Attrib V19    -0.337461189299067
#>     Attrib V2    0.49840696532444273
#>     Attrib V20    0.13397016530165595
#>     Attrib V21    0.2926617289777715
#>     Attrib V22    -0.14134169370277908
#>     Attrib V23    0.191355346769891
#>     Attrib V24    0.1040900397584355
#>     Attrib V25    -0.14305202766626363
#>     Attrib V26    0.5667188867395894
#>     Attrib V27    0.48004083494918637
#>     Attrib V28    1.1811990380200508
#>     Attrib V29    1.1472303018736163
#>     Attrib V3    -0.24894557837504513
#>     Attrib V30    0.5785995511227541
#>     Attrib V31    -0.7040133541404807
#>     Attrib V32    -0.0733102029807321
#>     Attrib V33    0.27584144990208315
#>     Attrib V34    0.07290846531122083
#>     Attrib V35    0.42754452161783646
#>     Attrib V36    -0.1742398768569902
#>     Attrib V37    -0.16125433980139822
#>     Attrib V38    -0.13085017500278676
#>     Attrib V39    0.2683000202174026
#>     Attrib V4    0.6740076896479715
#>     Attrib V40    -0.38436360404489484
#>     Attrib V41    -0.013325595665628895
#>     Attrib V42    0.06242679014529048
#>     Attrib V43    -0.07509845759044909
#>     Attrib V44    0.47220346096049975
#>     Attrib V45    1.0009216424007366
#>     Attrib V46    0.563876299038395
#>     Attrib V47    0.33556419524155046
#>     Attrib V48    0.648630024964588
#>     Attrib V49    0.5479437544350252
#>     Attrib V5    0.5513507322921952
#>     Attrib V50    -0.04063650024016035
#>     Attrib V51    0.4309396009502374
#>     Attrib V52    0.43466852003001755
#>     Attrib V53    0.018146361054130148
#>     Attrib V54    0.07270709236844673
#>     Attrib V55    -0.06918133680434253
#>     Attrib V56    -0.7666980401391963
#>     Attrib V57    -0.08603615200918027
#>     Attrib V58    0.12119586553362609
#>     Attrib V59    -0.4663615543024694
#>     Attrib V6    0.058030557885254484
#>     Attrib V60    -0.39337563983213675
#>     Attrib V7    -0.06044490258201991
#>     Attrib V8    -0.14851995786227454
#>     Attrib V9    0.7315240349044086
#> Sigmoid Node 20
#>     Inputs    Weights
#>     Threshold    0.26666325792255136
#>     Attrib V1    0.5800410270511026
#>     Attrib V10    0.3822722713683763
#>     Attrib V11    0.7433029591753187
#>     Attrib V12    0.3603983559622651
#>     Attrib V13    -0.11798526758947514
#>     Attrib V14    -0.39030986987862837
#>     Attrib V15    -0.2869200408597655
#>     Attrib V16    -0.45705003811904543
#>     Attrib V17    -0.20501359016186985
#>     Attrib V18    0.006091547197213552
#>     Attrib V19    -0.1672994307843691
#>     Attrib V2    0.28856185080729246
#>     Attrib V20    0.24187120767014178
#>     Attrib V21    0.5256933593607698
#>     Attrib V22    0.13824196203635494
#>     Attrib V23    0.6144078094127098
#>     Attrib V24    0.35100481307031633
#>     Attrib V25    -0.12244938616994348
#>     Attrib V26    0.5371444432188719
#>     Attrib V27    0.4706748275063436
#>     Attrib V28    1.1777674434541214
#>     Attrib V29    1.1933212237333635
#>     Attrib V3    -0.40325260895601167
#>     Attrib V30    0.7114619543586543
#>     Attrib V31    -0.8204420171360107
#>     Attrib V32    -0.06581202434862861
#>     Attrib V33    0.19030775121508794
#>     Attrib V34    -0.29034949751979
#>     Attrib V35    0.036031102316484834
#>     Attrib V36    -0.3790630141312515
#>     Attrib V37    -0.2604573799150922
#>     Attrib V38    -0.09942237600924958
#>     Attrib V39    0.29241765564186695
#>     Attrib V4    0.5536189295168243
#>     Attrib V40    -0.43640971600858736
#>     Attrib V41    0.11664716330469023
#>     Attrib V42    0.21602793719959065
#>     Attrib V43    0.20774434883569906
#>     Attrib V44    0.6986791929046013
#>     Attrib V45    0.8297147290847092
#>     Attrib V46    0.36186451484036186
#>     Attrib V47    0.29475169409553564
#>     Attrib V48    0.650342862593561
#>     Attrib V49    0.5654304671590993
#>     Attrib V5    0.6329440894494021
#>     Attrib V50    0.030446159330303223
#>     Attrib V51    0.5973713682638974
#>     Attrib V52    0.48746684187695577
#>     Attrib V53    0.15735342603734417
#>     Attrib V54    0.071359236887758
#>     Attrib V55    -0.28410660111730246
#>     Attrib V56    -0.6748655267523492
#>     Attrib V57    -0.010744279617189241
#>     Attrib V58    0.16094076000989624
#>     Attrib V59    -0.35065389496937255
#>     Attrib V6    0.028675860905549373
#>     Attrib V60    -0.25118549604007007
#>     Attrib V7    -0.10534701198581563
#>     Attrib V8    -0.21561710350014782
#>     Attrib V9    0.7264341680833362
#> Sigmoid Node 21
#>     Inputs    Weights
#>     Threshold    -0.31450403490922985
#>     Attrib V1    -0.6019486742890352
#>     Attrib V10    0.035464966951459294
#>     Attrib V11    -0.5714625247468749
#>     Attrib V12    -0.011979570541187957
#>     Attrib V13    0.43072662036218534
#>     Attrib V14    0.6025009749969296
#>     Attrib V15    0.11941066859460367
#>     Attrib V16    -0.22845458266371685
#>     Attrib V17    -0.28261322342733675
#>     Attrib V18    -0.20447564585201264
#>     Attrib V19    -0.05864220665370015
#>     Attrib V2    -0.10146218945918214
#>     Attrib V20    -0.34961010493250566
#>     Attrib V21    -0.5757948755442853
#>     Attrib V22    -0.5808103328289419
#>     Attrib V23    -0.9097131227469589
#>     Attrib V24    -0.2693407290435636
#>     Attrib V25    0.8059514354658257
#>     Attrib V26    0.294981839147423
#>     Attrib V27    0.6230292055350666
#>     Attrib V28    0.04229320137293647
#>     Attrib V29    0.28243054123303907
#>     Attrib V3    0.4161750017034934
#>     Attrib V30    -0.3343566016414728
#>     Attrib V31    1.4670352470041748
#>     Attrib V32    -0.1431521779997714
#>     Attrib V33    -0.7121314973505285
#>     Attrib V34    0.742508121386057
#>     Attrib V35    1.1727097108864828
#>     Attrib V36    1.1248288243322384
#>     Attrib V37    1.048305275570361
#>     Attrib V38    -0.2302730660111413
#>     Attrib V39    -0.48873211114888515
#>     Attrib V4    -0.6222086077509525
#>     Attrib V40    0.57308650409853
#>     Attrib V41    -0.1327852135407766
#>     Attrib V42    -0.9325928066386941
#>     Attrib V43    -0.7042805722013998
#>     Attrib V44    -0.6792151936782427
#>     Attrib V45    -0.3309595333270279
#>     Attrib V46    0.14181102243530747
#>     Attrib V47    0.36622933136424723
#>     Attrib V48    -0.20750980831095184
#>     Attrib V49    -0.6647983460515169
#>     Attrib V5    -0.5938524038064712
#>     Attrib V50    0.3163205360087864
#>     Attrib V51    -0.2835293094990784
#>     Attrib V52    -0.3309056900293566
#>     Attrib V53    0.23948972637953111
#>     Attrib V54    -0.40492520649790786
#>     Attrib V55    -0.024497443580958574
#>     Attrib V56    -0.20759766028163512
#>     Attrib V57    -0.43504067407111013
#>     Attrib V58    -0.5719508646227168
#>     Attrib V59    -0.505807648879316
#>     Attrib V6    0.5165245829060346
#>     Attrib V60    -0.13008236985483845
#>     Attrib V7    0.2645959816222761
#>     Attrib V8    -0.20090845612428637
#>     Attrib V9    -0.5042111320527176
#> Sigmoid Node 22
#>     Inputs    Weights
#>     Threshold    -0.052178939048950594
#>     Attrib V1    0.23080321066623563
#>     Attrib V10    -0.061038775490163386
#>     Attrib V11    0.11775940822920089
#>     Attrib V12    0.0268384285948976
#>     Attrib V13    -0.13766689817510364
#>     Attrib V14    -0.041371819801203046
#>     Attrib V15    0.011891169889120552
#>     Attrib V16    0.14391209175810812
#>     Attrib V17    0.07182887189085876
#>     Attrib V18    0.008839052714511216
#>     Attrib V19    -0.05220837260347323
#>     Attrib V2    0.12744990158991054
#>     Attrib V20    0.04612492437199303
#>     Attrib V21    0.026669019974124807
#>     Attrib V22    -0.09487687909263649
#>     Attrib V23    -0.048663619994080275
#>     Attrib V24    -0.0037733868108640856
#>     Attrib V25    -0.22848269783978967
#>     Attrib V26    -0.1586943876275972
#>     Attrib V27    -0.24290850957381901
#>     Attrib V28    -0.20437777274163607
#>     Attrib V29    -0.10972125411023755
#>     Attrib V3    -0.04953075426637044
#>     Attrib V30    0.005071064556842524
#>     Attrib V31    -0.2638697465049681
#>     Attrib V32    0.023272895122168177
#>     Attrib V33    0.12529444369713036
#>     Attrib V34    -0.08416699087006281
#>     Attrib V35    -0.1582434031079268
#>     Attrib V36    -0.2253881841598859
#>     Attrib V37    -0.2161834433914425
#>     Attrib V38    -0.01725267172409553
#>     Attrib V39    0.0764538854256807
#>     Attrib V4    0.17768205298349016
#>     Attrib V40    -0.110536247526809
#>     Attrib V41    -0.09463800083898918
#>     Attrib V42    0.05108249139883662
#>     Attrib V43    0.10693436526494154
#>     Attrib V44    0.13276986944048577
#>     Attrib V45    0.0573655514742188
#>     Attrib V46    0.041924659245544824
#>     Attrib V47    -0.08960432830594402
#>     Attrib V48    0.10010061547690097
#>     Attrib V49    0.10444061429367411
#>     Attrib V5    0.1384779949132635
#>     Attrib V50    -0.061572152286440016
#>     Attrib V51    0.06131231769697994
#>     Attrib V52    0.13478614808407827
#>     Attrib V53    -0.0038969907513068305
#>     Attrib V54    0.185187761375838
#>     Attrib V55    0.17525571792722439
#>     Attrib V56    0.07557845884513682
#>     Attrib V57    0.18973931131141525
#>     Attrib V58    0.2238415532427601
#>     Attrib V59    0.11958470104632615
#>     Attrib V6    -0.057428997292909734
#>     Attrib V60    0.08623694241546288
#>     Attrib V7    -0.077806000020775
#>     Attrib V8    -0.062239489342728646
#>     Attrib V9    0.11374633710186693
#> Sigmoid Node 23
#>     Inputs    Weights
#>     Threshold    0.056719804667140106
#>     Attrib V1    0.3677489547365281
#>     Attrib V10    -0.2247307286853286
#>     Attrib V11    0.1775647328008695
#>     Attrib V12    0.015162197237203974
#>     Attrib V13    -0.252674337704922
#>     Attrib V14    -0.16544997733259903
#>     Attrib V15    0.08169835454110676
#>     Attrib V16    0.20918201565489195
#>     Attrib V17    0.22253031107188623
#>     Attrib V18    0.08125475746541579
#>     Attrib V19    -0.007856853162994764
#>     Attrib V2    0.12633740101710583
#>     Attrib V20    0.09890956555061586
#>     Attrib V21    0.1607410545701544
#>     Attrib V22    0.05631213592238676
#>     Attrib V23    0.16592794251299836
#>     Attrib V24    -0.04013540549988585
#>     Attrib V25    -0.45816531202766236
#>     Attrib V26    -0.2687369885001261
#>     Attrib V27    -0.4906456000807019
#>     Attrib V28    -0.33491481752280244
#>     Attrib V29    -0.312202001282054
#>     Attrib V3    -0.07983593941676785
#>     Attrib V30    0.07639587569942477
#>     Attrib V31    -0.6281467808168197
#>     Attrib V32    0.0562398910286856
#>     Attrib V33    0.32892016407802355
#>     Attrib V34    -0.23851295650405713
#>     Attrib V35    -0.3934593129818922
#>     Attrib V36    -0.4810067619460466
#>     Attrib V37    -0.430589031357142
#>     Attrib V38    0.04268509874364904
#>     Attrib V39    0.21004899816490494
#>     Attrib V4    0.3269224257175787
#>     Attrib V40    -0.2832544439865926
#>     Attrib V41    -0.07022416812704392
#>     Attrib V42    0.21610914210212304
#>     Attrib V43    0.217004132615985
#>     Attrib V44    0.2632140251349851
#>     Attrib V45    0.17920041704403908
#>     Attrib V46    -0.042181889257373796
#>     Attrib V47    -0.15953335878325223
#>     Attrib V48    0.02535380581570079
#>     Attrib V49    0.19318964855645315
#>     Attrib V5    0.20648289180345755
#>     Attrib V50    -0.19522898673608824
#>     Attrib V51    0.0851097424493808
#>     Attrib V52    0.22623463075496422
#>     Attrib V53    -0.041551062263362595
#>     Attrib V54    0.28436820682834085
#>     Attrib V55    0.20996824787976678
#>     Attrib V56    0.15489776934009356
#>     Attrib V57    0.29524337242926
#>     Attrib V58    0.31425791728875097
#>     Attrib V59    0.29889948997854104
#>     Attrib V6    -0.18485837211976672
#>     Attrib V60    0.10269056383329814
#>     Attrib V7    -0.1303616487129913
#>     Attrib V8    -0.0013412627501141591
#>     Attrib V9    0.1586479376134717
#> Sigmoid Node 24
#>     Inputs    Weights
#>     Threshold    -0.2646150197825693
#>     Attrib V1    -0.4168475998054816
#>     Attrib V10    -0.030034876946096446
#>     Attrib V11    -0.5090729967341132
#>     Attrib V12    -0.09812966778905903
#>     Attrib V13    0.2918718214150693
#>     Attrib V14    0.5030257116063964
#>     Attrib V15    0.1628101836951154
#>     Attrib V16    -0.1544773465412629
#>     Attrib V17    -0.16100370784355292
#>     Attrib V18    -0.17523929755427994
#>     Attrib V19    -0.0706641355884542
#>     Attrib V2    -0.08601497803545748
#>     Attrib V20    -0.3062981358417537
#>     Attrib V21    -0.43785891918280484
#>     Attrib V22    -0.36393213842482347
#>     Attrib V23    -0.5867224131187537
#>     Attrib V24    -0.2433510403365296
#>     Attrib V25    0.5169728470109635
#>     Attrib V26    0.17389984234811837
#>     Attrib V27    0.4240875977698346
#>     Attrib V28    0.029870361684352167
#>     Attrib V29    0.1447587153103149
#>     Attrib V3    0.3707568458769645
#>     Attrib V30    -0.21803351493828135
#>     Attrib V31    1.072140641923856
#>     Attrib V32    -0.09360860626094897
#>     Attrib V33    -0.6510540814668246
#>     Attrib V34    0.3264716068895121
#>     Attrib V35    0.602049961061089
#>     Attrib V36    0.7153857287880517
#>     Attrib V37    0.5653263703280024
#>     Attrib V38    -0.17712730952295355
#>     Attrib V39    -0.37978497227341385
#>     Attrib V4    -0.4500656591522415
#>     Attrib V40    0.4120691722464257
#>     Attrib V41    -0.11802417597884128
#>     Attrib V42    -0.5927822671966839
#>     Attrib V43    -0.38729998713284475
#>     Attrib V44    -0.5359407817652658
#>     Attrib V45    -0.3716905512401302
#>     Attrib V46    0.07255147223166386
#>     Attrib V47    0.3154600384709924
#>     Attrib V48    -0.16094153285832477
#>     Attrib V49    -0.4315287148640648
#>     Attrib V5    -0.5135912626684583
#>     Attrib V50    0.3255619629940824
#>     Attrib V51    -0.195084138132256
#>     Attrib V52    -0.22674431277890916
#>     Attrib V53    0.1840996973157373
#>     Attrib V54    -0.28942490293898854
#>     Attrib V55    -0.04228755611976453
#>     Attrib V56    -0.015746080110565636
#>     Attrib V57    -0.23629588479214908
#>     Attrib V58    -0.34363771628162454
#>     Attrib V59    -0.2583874477143301
#>     Attrib V6    0.35977056994176
#>     Attrib V60    -0.029487246220108412
#>     Attrib V7    0.1653340911234284
#>     Attrib V8    -0.04342749281592964
#>     Attrib V9    -0.3792907362349493
#> Sigmoid Node 25
#>     Inputs    Weights
#>     Threshold    0.4705777345010984
#>     Attrib V1    -0.04585445364300329
#>     Attrib V10    0.4157624255207071
#>     Attrib V11    1.2438298413824291
#>     Attrib V12    1.1507954146000547
#>     Attrib V13    0.4130434747228688
#>     Attrib V14    -0.46005664209125846
#>     Attrib V15    -0.7276557124400681
#>     Attrib V16    -0.8383866425394654
#>     Attrib V17    -0.04133955025113562
#>     Attrib V18    0.520584345479441
#>     Attrib V19    0.12515158061230308
#>     Attrib V2    -0.07503538654323363
#>     Attrib V20    0.306570820253579
#>     Attrib V21    0.191311351275313
#>     Attrib V22    -0.11332151421956731
#>     Attrib V23    1.584038017514391
#>     Attrib V24    1.446728424568066
#>     Attrib V25    0.6212098283788205
#>     Attrib V26    1.2128470792430273
#>     Attrib V27    1.4953055457249655
#>     Attrib V28    2.9122639433299997
#>     Attrib V29    2.3312080509794773
#>     Attrib V3    -0.48587195465633143
#>     Attrib V30    0.3362258029413908
#>     Attrib V31    -0.9588213502552693
#>     Attrib V32    0.08327010481376325
#>     Attrib V33    -0.21370602793048793
#>     Attrib V34    -0.23746595553327154
#>     Attrib V35    0.4287061481403313
#>     Attrib V36    -0.6593972017954483
#>     Attrib V37    -0.5088480402372189
#>     Attrib V38    -0.6161163197328005
#>     Attrib V39    0.5312948356552517
#>     Attrib V4    1.0670615984789316
#>     Attrib V40    -0.05458165895088042
#>     Attrib V41    1.2292516597881904
#>     Attrib V42    0.7600542530970772
#>     Attrib V43    0.18247413688910374
#>     Attrib V44    0.9031879481155625
#>     Attrib V45    1.1621323310670335
#>     Attrib V46    0.8505349165420346
#>     Attrib V47    0.9279649833660959
#>     Attrib V48    1.2054449586958067
#>     Attrib V49    1.0959605499433085
#>     Attrib V5    1.6632331688689548
#>     Attrib V50    0.3776886502682549
#>     Attrib V51    1.2075906995680432
#>     Attrib V52    1.2534858797714736
#>     Attrib V53    1.1867477486993065
#>     Attrib V54    0.059578743512044716
#>     Attrib V55    -0.48150977723700045
#>     Attrib V56    -1.1539683558024714
#>     Attrib V57    0.0808251195181461
#>     Attrib V58    0.23574262144657554
#>     Attrib V59    -0.29860587283171747
#>     Attrib V6    0.8017123105030902
#>     Attrib V60    -0.4237659585071924
#>     Attrib V7    -0.12401833628009938
#>     Attrib V8    -0.4954807599411828
#>     Attrib V9    0.5956729437821809
#> Sigmoid Node 26
#>     Inputs    Weights
#>     Threshold    -0.19229765130737766
#>     Attrib V1    0.06806939688513514
#>     Attrib V10    0.014118223903965756
#>     Attrib V11    -0.013919090996208073
#>     Attrib V12    0.05276909562853634
#>     Attrib V13    -0.0019088728594142575
#>     Attrib V14    0.08334006373766598
#>     Attrib V15    0.001670298563318099
#>     Attrib V16    0.014161055054505817
#>     Attrib V17    0.04588443247208408
#>     Attrib V18    -0.029494492415390056
#>     Attrib V19    0.022361177489079807
#>     Attrib V2    0.07718094690177466
#>     Attrib V20    -0.04681438955863407
#>     Attrib V21    -0.03887761464217858
#>     Attrib V22    -0.061917749864596985
#>     Attrib V23    -0.056778988907627226
#>     Attrib V24    -0.06750896670884801
#>     Attrib V25    -0.041920954094557095
#>     Attrib V26    -0.08186024204200815
#>     Attrib V27    -0.04775641238197978
#>     Attrib V28    -0.04390092342882906
#>     Attrib V29    -0.034420022421288304
#>     Attrib V3    0.045156098522158884
#>     Attrib V30    -0.014259246309587045
#>     Attrib V31    -0.01340854791611147
#>     Attrib V32    0.0022645361709583253
#>     Attrib V33    0.04451274765554897
#>     Attrib V34    -0.0013907534440746043
#>     Attrib V35    0.08828035473456404
#>     Attrib V36    0.09960638086531867
#>     Attrib V37    0.09912039508334251
#>     Attrib V38    0.04033015995354953
#>     Attrib V39    0.08695161361944585
#>     Attrib V4    0.10089861352093057
#>     Attrib V40    0.05425220945933653
#>     Attrib V41    0.04297670865351639
#>     Attrib V42    0.060341698187627316
#>     Attrib V43    0.0661493978861736
#>     Attrib V44    0.09199049383056673
#>     Attrib V45    0.0648793098309367
#>     Attrib V46    0.04517923056417739
#>     Attrib V47    0.057185682265031214
#>     Attrib V48    0.1207572279402987
#>     Attrib V49    0.05228951493937809
#>     Attrib V5    0.018454901926069436
#>     Attrib V50    0.0842617938449522
#>     Attrib V51    0.05558679712586387
#>     Attrib V52    0.05572946785085601
#>     Attrib V53    0.05043420610931413
#>     Attrib V54    0.027135778688650126
#>     Attrib V55    0.0576661803223348
#>     Attrib V56    0.09784955534279004
#>     Attrib V57    0.11415654942856177
#>     Attrib V58    0.07591435207932849
#>     Attrib V59    0.080478149437806
#>     Attrib V6    0.0933430607580247
#>     Attrib V60    0.12004386293812985
#>     Attrib V7    -0.008138282237765483
#>     Attrib V8    0.0424352548204329
#>     Attrib V9    0.01977774664919556
#> Sigmoid Node 27
#>     Inputs    Weights
#>     Threshold    0.12471053296601657
#>     Attrib V1    0.5797949822077589
#>     Attrib V10    0.3897287341665996
#>     Attrib V11    0.7940273623964108
#>     Attrib V12    0.4484034500012285
#>     Attrib V13    0.011077918197874594
#>     Attrib V14    -0.3255277405329321
#>     Attrib V15    -0.33678016592108034
#>     Attrib V16    -0.5612902408225853
#>     Attrib V17    -0.4558750114615619
#>     Attrib V18    -0.28149917785257206
#>     Attrib V19    -0.3988739275193457
#>     Attrib V2    0.4450708443874011
#>     Attrib V20    -0.0013729208624246017
#>     Attrib V21    0.2055197196432381
#>     Attrib V22    -0.21340826467550386
#>     Attrib V23    0.05663899743971428
#>     Attrib V24    -0.025758341474896695
#>     Attrib V25    -0.28454993692313535
#>     Attrib V26    0.5108947795247597
#>     Attrib V27    0.36863147341738006
#>     Attrib V28    0.8929047526656433
#>     Attrib V29    0.9411086012280818
#>     Attrib V3    -0.20941101010211216
#>     Attrib V30    0.5294314125467595
#>     Attrib V31    -0.6507873697383697
#>     Attrib V32    -0.03523915539619153
#>     Attrib V33    0.27569650212025054
#>     Attrib V34    0.11901750367563145
#>     Attrib V35    0.3099608024279437
#>     Attrib V36    -0.184932940082979
#>     Attrib V37    -0.14687873331397383
#>     Attrib V38    -0.09681669277922966
#>     Attrib V39    0.2597248084219268
#>     Attrib V4    0.6160076416698215
#>     Attrib V40    -0.4822075247384064
#>     Attrib V41    -0.08060256270527213
#>     Attrib V42    0.0367506475109428
#>     Attrib V43    -0.05839504060690765
#>     Attrib V44    0.5098952665428018
#>     Attrib V45    0.9061385275119392
#>     Attrib V46    0.45070473418503765
#>     Attrib V47    0.27539506049357065
#>     Attrib V48    0.6392618659746552
#>     Attrib V49    0.43296926268652774
#>     Attrib V5    0.44879064057448154
#>     Attrib V50    -0.005349414409828377
#>     Attrib V51    0.4151782490183406
#>     Attrib V52    0.3712445616979073
#>     Attrib V53    -0.10529398101673534
#>     Attrib V54    0.07203026616330359
#>     Attrib V55    -0.008025806442504089
#>     Attrib V56    -0.6764374693556534
#>     Attrib V57    -0.023624234194505406
#>     Attrib V58    0.1006993263236209
#>     Attrib V59    -0.4030145567184247
#>     Attrib V6    0.005717122923681038
#>     Attrib V60    -0.3934638870194758
#>     Attrib V7    -0.18473171778187136
#>     Attrib V8    -0.16147624079826944
#>     Attrib V9    0.6789572669765951
#> Sigmoid Node 28
#>     Inputs    Weights
#>     Threshold    -0.32067048038593055
#>     Attrib V1    -0.5295458792117894
#>     Attrib V10    -0.14420158925770468
#>     Attrib V11    -0.727626352966359
#>     Attrib V12    -0.3017583316378391
#>     Attrib V13    0.20064223379007778
#>     Attrib V14    0.6792921811391623
#>     Attrib V15    0.34752157879215034
#>     Attrib V16    0.054182657068614186
#>     Attrib V17    -0.291901904136694
#>     Attrib V18    -0.2681375136383132
#>     Attrib V19    -0.14785516601870846
#>     Attrib V2    -0.10181268135013671
#>     Attrib V20    -0.4272268929569981
#>     Attrib V21    -0.6183356444171165
#>     Attrib V22    -0.678938923969065
#>     Attrib V23    -1.2423013216304721
#>     Attrib V24    -0.4991230970640345
#>     Attrib V25    0.479808593180157
#>     Attrib V26    -0.035751139738617516
#>     Attrib V27    0.43080875419277426
#>     Attrib V28    -0.2648355609146277
#>     Attrib V29    -5.166393794150679E-4
#>     Attrib V3    0.5155455836406216
#>     Attrib V30    -0.3643218450026831
#>     Attrib V31    1.3622260161819066
#>     Attrib V32    -0.1550143059327085
#>     Attrib V33    -0.7066790236612004
#>     Attrib V34    0.6629161628165994
#>     Attrib V35    0.8947608040224955
#>     Attrib V36    0.9450187938600612
#>     Attrib V37    0.676454555992506
#>     Attrib V38    -0.2063033378025373
#>     Attrib V39    -0.39590773655056133
#>     Attrib V4    -0.6490984258146938
#>     Attrib V40    0.5787139283017495
#>     Attrib V41    -0.36239805993200364
#>     Attrib V42    -0.9665541730686779
#>     Attrib V43    -0.7236397175767904
#>     Attrib V44    -0.8069506176098172
#>     Attrib V45    -0.37798624818559806
#>     Attrib V46    0.10520174181095913
#>     Attrib V47    0.23851840619389836
#>     Attrib V48    -0.2844431555730321
#>     Attrib V49    -0.6295768720588409
#>     Attrib V5    -0.804479932047951
#>     Attrib V50    0.36667796652235796
#>     Attrib V51    -0.5037493018113858
#>     Attrib V52    -0.4017239558795866
#>     Attrib V53    0.2906233617693279
#>     Attrib V54    -0.2629508754158235
#>     Attrib V55    0.16368002670678247
#>     Attrib V56    -0.11723999212833125
#>     Attrib V57    -0.2513893860732497
#>     Attrib V58    -0.39321115199744333
#>     Attrib V59    -0.24329269707992318
#>     Attrib V6    0.4083592039326181
#>     Attrib V60    0.03499207295877053
#>     Attrib V7    0.3308170341733444
#>     Attrib V8    0.1484971460345174
#>     Attrib V9    -0.562531273052234
#> Sigmoid Node 29
#>     Inputs    Weights
#>     Threshold    -0.03474525051569692
#>     Attrib V1    0.14015369738363126
#>     Attrib V10    -0.07527989026951855
#>     Attrib V11    0.17338596730725242
#>     Attrib V12    0.0765175064839113
#>     Attrib V13    -0.10104973773584038
#>     Attrib V14    -0.027253943781327027
#>     Attrib V15    0.002396300995125274
#>     Attrib V16    0.015368187715173095
#>     Attrib V17    0.005474626394255406
#>     Attrib V18    -0.011923417229601866
#>     Attrib V19    -0.07944956015341537
#>     Attrib V2    0.08775996067938374
#>     Attrib V20    0.07258451857002697
#>     Attrib V21    0.06968738476209306
#>     Attrib V22    -0.02688302232993436
#>     Attrib V23    -0.016113739213562822
#>     Attrib V24    0.015467927618336614
#>     Attrib V25    -0.13296163052437876
#>     Attrib V26    -0.09587910175255732
#>     Attrib V27    -0.13662413536471413
#>     Attrib V28    -0.05533100128191022
#>     Attrib V29    0.005507896945046313
#>     Attrib V3    -0.02568083779000487
#>     Attrib V30    5.233820704304353E-4
#>     Attrib V31    -0.286073130607217
#>     Attrib V32    0.04494012454935909
#>     Attrib V33    0.15619900417784843
#>     Attrib V34    -0.05594188693709919
#>     Attrib V35    -0.0935990834643289
#>     Attrib V36    -0.19452262567974624
#>     Attrib V37    -0.14739773298644415
#>     Attrib V38    0.024479803583257083
#>     Attrib V39    0.115243225735343
#>     Attrib V4    0.12632485380275774
#>     Attrib V40    -0.1269614923051458
#>     Attrib V41    -0.025791789490460137
#>     Attrib V42    0.045437494343838265
#>     Attrib V43    0.11125969204464882
#>     Attrib V44    0.11937556184894575
#>     Attrib V45    0.19677135511013757
#>     Attrib V46    0.05348512864272535
#>     Attrib V47    4.994515696625315E-4
#>     Attrib V48    0.08496347966393393
#>     Attrib V49    0.08700885375707568
#>     Attrib V5    0.08198905228004477
#>     Attrib V50    -0.02004784031468972
#>     Attrib V51    0.10210160518659618
#>     Attrib V52    0.16406615804905159
#>     Attrib V53    -0.012740933009702035
#>     Attrib V54    0.12350563746881782
#>     Attrib V55    0.17531282180321053
#>     Attrib V56    0.023330652887357767
#>     Attrib V57    0.1505412719394733
#>     Attrib V58    0.12316928738418367
#>     Attrib V59    0.04589595747381385
#>     Attrib V6    -0.06242328555511767
#>     Attrib V60    0.02538800322625662
#>     Attrib V7    -0.1009268692428771
#>     Attrib V8    -0.01532478707342774
#>     Attrib V9    0.11089864963867449
#> Sigmoid Node 30
#>     Inputs    Weights
#>     Threshold    -0.2451303404023852
#>     Attrib V1    -0.05628831026373911
#>     Attrib V10    0.12083262328729191
#>     Attrib V11    -0.18235357272876182
#>     Attrib V12    -0.031054265371057512
#>     Attrib V13    0.10685116137177635
#>     Attrib V14    0.22709007570380108
#>     Attrib V15    0.18868669501537064
#>     Attrib V16    0.2015088373154051
#>     Attrib V17    0.26637338910268704
#>     Attrib V18    0.13551399726613975
#>     Attrib V19    -0.11100629407376283
#>     Attrib V2    0.07089634064898738
#>     Attrib V20    -0.3689677059528675
#>     Attrib V21    -0.19767905767915178
#>     Attrib V22    0.04671671794037005
#>     Attrib V23    -0.11327531637131495
#>     Attrib V24    -0.08717774603859119
#>     Attrib V25    0.2457747229684274
#>     Attrib V26    -0.10464867819503301
#>     Attrib V27    -0.06760888114985393
#>     Attrib V28    -0.11678129466446596
#>     Attrib V29    -0.07420373871873268
#>     Attrib V3    0.2584987188547153
#>     Attrib V30    0.18083404420825916
#>     Attrib V31    0.7050053859782973
#>     Attrib V32    0.049335409771288884
#>     Attrib V33    -0.1595205704468133
#>     Attrib V34    0.08451679382211041
#>     Attrib V35    0.2795890310557696
#>     Attrib V36    0.43177514224870794
#>     Attrib V37    0.4250220025775771
#>     Attrib V38    0.041412539701048294
#>     Attrib V39    0.04569825089886252
#>     Attrib V4    -0.05994582847313375
#>     Attrib V40    0.42968641921236406
#>     Attrib V41    0.2762634961026873
#>     Attrib V42    0.11243250202982372
#>     Attrib V43    0.04388419195565336
#>     Attrib V44    -0.08885941177620452
#>     Attrib V45    -0.1223928718162755
#>     Attrib V46    0.06936222901202828
#>     Attrib V47    0.16991267432344243
#>     Attrib V48    -0.01356293067840806
#>     Attrib V49    -0.1016267807880991
#>     Attrib V5    -0.1024206018797854
#>     Attrib V50    0.1335509120361573
#>     Attrib V51    -0.011948346130112877
#>     Attrib V52    -0.08203901352483978
#>     Attrib V53    0.14987998979009973
#>     Attrib V54    -0.11128705556084885
#>     Attrib V55    -0.12852868492203764
#>     Attrib V56    0.21747907043625855
#>     Attrib V57    0.024876496264199906
#>     Attrib V58    -0.04142386480576024
#>     Attrib V59    0.06275843366347816
#>     Attrib V6    0.3264913609423428
#>     Attrib V60    0.22889672574936276
#>     Attrib V7    0.2391825063080179
#>     Attrib V8    0.20140967342863206
#>     Attrib V9    -0.07938833995446491
#> Sigmoid Node 31
#>     Inputs    Weights
#>     Threshold    -0.01380281464221528
#>     Attrib V1    0.36246778753550446
#>     Attrib V10    -0.17644523332399945
#>     Attrib V11    0.16603827984096228
#>     Attrib V12    -0.08906662251147492
#>     Attrib V13    -0.2470774733071585
#>     Attrib V14    -0.11715124131163805
#>     Attrib V15    0.13443199276983828
#>     Attrib V16    0.2544645092656972
#>     Attrib V17    0.17145393202041842
#>     Attrib V18    0.04624378186922341
#>     Attrib V19    -0.025043196119753457
#>     Attrib V2    0.22672123628747287
#>     Attrib V20    0.15888803227819362
#>     Attrib V21    0.122478223172576
#>     Attrib V22    0.03216592355753214
#>     Attrib V23    0.08237541131878294
#>     Attrib V24    -0.058469008539979286
#>     Attrib V25    -0.5314974746364479
#>     Attrib V26    -0.34005241893479227
#>     Attrib V27    -0.5358977641237469
#>     Attrib V28    -0.40570480434122813
#>     Attrib V29    -0.3500516980156467
#>     Attrib V3    -0.12084623807334914
#>     Attrib V30    0.03322222550764921
#>     Attrib V31    -0.5494172349923678
#>     Attrib V32    0.046497658488832735
#>     Attrib V33    0.3610299826230155
#>     Attrib V34    -0.12463779217656641
#>     Attrib V35    -0.33428062056640045
#>     Attrib V36    -0.4540492463219125
#>     Attrib V37    -0.4133390031050147
#>     Attrib V38    0.12456070852475945
#>     Attrib V39    0.19893569182090004
#>     Attrib V4    0.282079213741889
#>     Attrib V40    -0.23190499422447303
#>     Attrib V41    -0.12974402299912363
#>     Attrib V42    0.1629977105574462
#>     Attrib V43    0.16835563470761514
#>     Attrib V44    0.2669581527227063
#>     Attrib V45    0.11990891066070028
#>     Attrib V46    -0.03914961013512706
#>     Attrib V47    -0.19749327039409217
#>     Attrib V48    0.040485552008751445
#>     Attrib V49    0.15474648670766641
#>     Attrib V5    0.14714017557603745
#>     Attrib V50    -0.17980876779360286
#>     Attrib V51    0.07055392902629669
#>     Attrib V52    0.16771259120363977
#>     Attrib V53    -0.05521268775583829
#>     Attrib V54    0.3491279266395401
#>     Attrib V55    0.2712262379664322
#>     Attrib V56    0.09109192123101771
#>     Attrib V57    0.3022134360295009
#>     Attrib V58    0.27468515660975823
#>     Attrib V59    0.24653877519108588
#>     Attrib V6    -0.19145502429570552
#>     Attrib V60    0.13071765913617125
#>     Attrib V7    -0.09926966453165166
#>     Attrib V8    0.041816375438454526
#>     Attrib V9    0.184763539489873
#> Sigmoid Node 32
#>     Inputs    Weights
#>     Threshold    -0.04480342058719059
#>     Attrib V1    0.21697669568639302
#>     Attrib V10    -0.147401713298449
#>     Attrib V11    0.10846127990098649
#>     Attrib V12    0.0143391240123028
#>     Attrib V13    -0.18041611310877967
#>     Attrib V14    -0.03158671530157295
#>     Attrib V15    0.059424001351281945
#>     Attrib V16    0.12917981514158436
#>     Attrib V17    0.041900470419490174
#>     Attrib V18    0.06866690858641314
#>     Attrib V19    -0.07378821741070292
#>     Attrib V2    0.08392066027174853
#>     Attrib V20    0.0459466499518944
#>     Attrib V21    0.07566484281324143
#>     Attrib V22    -0.07027173982380447
#>     Attrib V23    0.02424848148398113
#>     Attrib V24    -0.04652314079080647
#>     Attrib V25    -0.28333797021145757
#>     Attrib V26    -0.17108275867120662
#>     Attrib V27    -0.23808033743328402
#>     Attrib V28    -0.11121209311208775
#>     Attrib V29    -0.11289743756407795
#>     Attrib V3    -0.013437939975662986
#>     Attrib V30    0.07462502586509187
#>     Attrib V31    -0.3684462940237365
#>     Attrib V32    0.008790703046494626
#>     Attrib V33    0.19437290799475562
#>     Attrib V34    -0.06269738942576689
#>     Attrib V35    -0.14919413771003065
#>     Attrib V36    -0.18324881629508583
#>     Attrib V37    -0.21632877993816427
#>     Attrib V38    0.0038979977407152346
#>     Attrib V39    0.14600363350643059
#>     Attrib V4    0.14890496366110934
#>     Attrib V40    -0.1557301595302301
#>     Attrib V41    -0.08361031574354894
#>     Attrib V42    0.10574409433543756
#>     Attrib V43    0.03081742830252571
#>     Attrib V44    0.18744824164814117
#>     Attrib V45    0.16344774376792198
#>     Attrib V46    0.0178127446948723
#>     Attrib V47    -0.07716580744124146
#>     Attrib V48    0.032039902702702024
#>     Attrib V49    0.13317991483146976
#>     Attrib V5    0.12317109952067878
#>     Attrib V50    -0.10761030035185987
#>     Attrib V51    0.08389681696836397
#>     Attrib V52    0.15523232971743517
#>     Attrib V53    0.0038250175679271567
#>     Attrib V54    0.11950015905791944
#>     Attrib V55    0.1238439177586714
#>     Attrib V56    0.02443998769976857
#>     Attrib V57    0.1667541649294471
#>     Attrib V58    0.22240775101821075
#>     Attrib V59    0.08788749719373613
#>     Attrib V6    -0.058763178256267826
#>     Attrib V60    0.03404673395361749
#>     Attrib V7    -0.09318075174592325
#>     Attrib V8    0.005288384218603985
#>     Attrib V9    0.12024091732678015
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
