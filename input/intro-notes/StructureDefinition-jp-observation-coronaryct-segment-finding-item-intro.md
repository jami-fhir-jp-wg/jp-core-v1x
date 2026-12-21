### 冠動脈CT セグメント所見 Observation

このProfileは、SEAMAT冠動脈CT検査レポートの「セグメント所見」に含まれる構造化項目をFHIR `Observation` として表現するための共通基底Profileである。

`JP_Observation_Common` を基盤とするSEAMAT Report Item Observationの派生Profileであり、冠動脈セグメントごとの所見を所見種別ごとに独立したObservationとして表現する。

本Profile自体を直接インスタンス化することは想定せず、以下の所見種別に対応する派生Profileの共通基底として使用する。

- 狭窄
- 石灰化
- PR
- LA
- SC
- NR
- 冠動脈瘤
- Stent
- Graft
- セグメントコメント

SEAMAT冠動脈CTマスタでは、各所見種別について冠動脈セグメントごとの項目コードが定義されており、その項目コードを `Observation.code` に保持する。
