### 利用上の注意

#### code

`Observation.code` には、評価対象セグメントに対応するSEAMAT項目コードを設定する。

セグメント番号を別の独自FHIR要素へ変換するのではなく、SEAMAT masterの項目コードを保持する。

#### valueCodeableConcept

狭窄度は `valueCodeableConcept` で表現する。

SEAMAT冠動脈CTマスタでは以下の7値が定義されている。

| 意味 | Code |
| --- | --- |
| なし (0%) | LOINC `LA15243-1` |
| 軽度 (1-49%) | CCT-LOCAL `CCT-A017` |
| 中等度 (50-69%) | LOINC `LA15328-0` |
| 高度 (70-99%) | CCT-LOCAL `CCT-A018` |
| 閉塞 (100%) | LOINC `LA15253-0` |
| 低形成 | CCT-LOCAL `CCT-A019` |
| 診断困難 | CCT-LOCAL `CCT-A020` |

本IGでは、SEAMAT冠動脈CTマスタが指定しているcoding systemをそのまま保持する。

したがって、同一ValueSet内にLOINC Answer codeとSEAMAT CCT-LOCAL codeが共存する。

#### 標準Terminologyへのマッピング

SEAMATの狭窄カテゴリと他の標準Terminologyのカテゴリが完全には一致しない場合がある。

例えばSEAMATの

```text
CCT-A017  軽度 (1-49%)
```

のような範囲を、より細分化された別Terminologyの値へ単純に `equivalent` として置換しない。

外部Terminologyとの対応を定義する場合は、意味的関係を確認したうえでConceptMap等により明示する。

#### 数値への変換

狭窄カテゴリから代表値を推定して、FHIR `Quantity` 等の数値へ自動変換しない。

元のSEAMATカテゴリを情報源として保持する。
