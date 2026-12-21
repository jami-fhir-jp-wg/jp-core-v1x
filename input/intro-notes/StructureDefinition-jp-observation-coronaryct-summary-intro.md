### 冠動脈CT サマリ Observation

このProfileは、SEAMAT冠動脈CT検査レポートの「サマリ」に含まれる情報をFHIR `Observation` として表現するための共通基底Profileである。

`JP_Observation_Common` を基盤とするSEAMAT Report Item Observationの派生Profileであり、本Profile自体を直接インスタンス化することは想定しない。

サマリに含まれる以下の項目に対応する派生Profileの共通基底として使用する。

- 所見
- 診断

SEAMAT冠動脈CTマスタで定義されたサマリ項目コードを `Observation.code` に保持し、内容を `valueString` で表現する。
