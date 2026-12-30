### 冠動脈CT Report Item Observation

このProfileは、SEAMAT冠動脈CT検査レポートに含まれる個々の構造化項目をFHIR `Observation` として表現するための共通基底Profileである。

JP Coreの `JP_Observation_Common` を基盤とする。本Profile自体を直接インスタンス化することは想定せず、検査情報、セグメント所見、サマリ等の派生Profileに共通する制約を定義する。

主な派生Profileは以下である。

- 検査情報 Observation
- セグメント所見 Observation
- サマリ Observation

個々のObservationでは、SEAMAT冠動脈CTマスタで定義された項目コードを `Observation.code` に保持する。元データに当該項目が存在し、値が存在する場合は `value[x]` に記述する。元データに項目自体は存在するが値が欠損している場合は、Observationを生成した上で `value[x]` を省略し、欠損理由を `dataAbsentReason` に記述する。元データに当該項目自体が存在しない場合は、Observationの生成を必須としない。

