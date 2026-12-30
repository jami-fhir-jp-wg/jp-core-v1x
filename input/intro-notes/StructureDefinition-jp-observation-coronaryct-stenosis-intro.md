### このプロファイルについて

本プロファイルは、冠動脈CTにおける一つの冠動脈セグメントの狭窄所見を表現する。

SEAMAT冠動脈CTマスタでは、各セグメントに個別の狭窄項目コードが定義されている。

対象となるセグメントは以下の16部位である。

```text
seg1
seg2
seg3
seg4AV
seg4PD
seg5
seg6
seg7
seg8
seg9
seg10
seg11
seg12
seg13
seg14
seg15
```

一つのObservationは、一つのセグメントに対する一つの狭窄評価を表現する。

例えばSegment 2の狭窄は、

```text
Observation.code
  = CCT-25014-0 (seg2_Stenosis)
```

として識別する。
