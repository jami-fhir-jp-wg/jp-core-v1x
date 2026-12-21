### 冠動脈CT 検査情報 Observation

このProfileは、SEAMAT冠動脈CT検査レポートの「検査情報」に含まれる構造化項目をFHIR `Observation` として表現するための共通基底Profileである。

`JP_Observation_Common` を基盤とするSEAMAT Report Item Observationの派生Profileであり、本Profile自体を直接インスタンス化することは想定しない。

対象となる主な項目は以下である。

- 臨床診断
- 検査目的
- 冠動脈既往
- 撮影機種
- 撮影時心拍数
- 検査前投薬
- 造影剤使用量
- 線量
- 画像の質
- 画像の質（不良原因）
- 優位冠動脈
- 石灰化スコア

個々の項目は、SEAMAT冠動脈CTマスタで定義された項目コードを `Observation.code` に保持する。元データに当該項目が存在し、値が存在する場合は `value[x]` に記述する。元データに項目自体は存在するが値が欠損している場合は、Observationを生成した上で `value[x]` を省略し、欠損理由を `dataAbsentReason` に記述する。元データに当該項目自体が存在しない場合は、Observationの生成を必須としない。
