### 必須要素
本プロファイルでは、次の要素を持たなければならない。
- status : ステータスは必須である
- intent : 意図は必須であり、親プロファイルで"order"に固定される
- subject : 患者の参照情報は必須であり、subject.referenceないしsubject.identifierが必ず存在しなければならない
- category[first] : オーダ種別は必須であり、[JP_ServiceRequest_OrderCategory_VS][JP_ServiceRequest_OrderCategory_VS]から、処方オーダは"prescription"、注射オーダは"injection"を指定する

### Extensions定義
本プロファイルでは、追加の拡張は定義されていない。親プロファイルで定義されている次の拡張をそのまま使用する。

|拡張|説明|定義|値型|
|:----|:----|:----|:----|
|依頼科|オーダを依頼した診療科を格納する拡張|[JP_Common_Department]|CodeableConcept|
|入外区分|オーダの入外区分を格納する拡張|[JP_ServiceRequest_OrderType]|CodeableConcept|

入外区分（入院／外来）と、処方区分における院内／院外の区別（`category[second]`の OHI、OHO など）は別の観点であり、必要に応じて両方を記述する。

### 用語定義
本プロファイルで追加定義した用語はない。本プロファイルで使用する主なコードシステムは次の通りである。

|分類|CS名|URI|
|---------|----|---------------------------|
|オーダ種別|[JP_ServiceRequest_OrderCategory_CS][JP_ServiceRequest_OrderCategory_CS]|http://jpfhir.jp/fhir/core/CodeSystem/JP_ServiceRequest_OrderCategory_CS|
|処方区分|MERIT-9(処方区分)|http://jpfhir.jp/fhir/core/CodeSystem/JP_MedicationCategoryMERIT9_CS|
|処方区分|JAHIS処方データ交換規約Ver.3.0C(JHSP表0007)|http://jpfhir.jp/fhir/core/CodeSystem/JHSP0007|
|注射区分|JAHIS注射データ交換規約Ver.2.1C(JHSI表0001)|http://jpfhir.jp/fhir/core/CodeSystem/JHSI0001|
|入外区分|HL7 V2(HL7表0482)|http://terminology.hl7.org/CodeSystem/v2-0482|

### 制約一覧
本プロファイルでは、親プロファイルの制約に加えて、以下の制約を満たさなければならない。

| キー | 重大度 | 内容 | 式 |
| --- | --- | --- | --- |
| jp-servicerequest-medication-ordercategory | error | オーダ種別（JP_ServiceRequest_OrderCategory_CS）には、prescription（処方）またはinjection（注射）を指定しなければならない。 | `category.coding.where(system = 'http://jpfhir.jp/fhir/core/CodeSystem/JP_ServiceRequest_OrderCategory_CS').all(code = 'prescription' or code = 'injection')` |

### 項目の追加
本プロファイルでは、処方オーダ・注射オーダのヘッダー情報として、親プロファイルで定義されている項目に加えて、以下の項目の記述方法を定義する。

* オーダ種別（category要素のfirstスライスを使用）：処方または注射に限定する。
* 処方区分／注射区分（category要素のsecondスライスを使用）
* 処方箋コメント（note要素を使用）

## 利用方法

#### Search Parameter一覧

本プロファイルでは、リソースに対する固有の検索パラメータは定義されていない。検索パラメータのサポートは、親プロファイル（[JP_ServiceRequest_OrderCommon][JP_ServiceRequest_OrderCommon]）の「Search Parameter一覧」に従う。本プロファイルでの利用例を以下に示す（コンフォーマンスは親プロファイルの定義による）。

| コンフォーマンス | パラメータ    | 型     | 例                                                           |
| ---------------- | ------------- | ------ | ------------------------------------------------------------ |
| SHALL            | identifier    | token  | GET [base]/ServiceRequest?identifier=http://jpfhir.jp/fhir/core/IdSystem/resourceInstance-identifier\|1234567890 |
| SHOULD           | patient,category | reference,token | GET [base]/ServiceRequest?patient=123456&category=http://jpfhir.jp/fhir/core/CodeSystem/JP_ServiceRequest_OrderCategory_CS\|prescription |
| MAY              | category      | token  | GET [base]/ServiceRequest?category=http://jpfhir.jp/fhir/core/CodeSystem/JP_MedicationCategoryMERIT9_CS\|OHO |

なお、オーダ番号（requisition要素）による検索には、基底仕様の検索パラメータ requisition を使用できる。

```
GET [base]/ServiceRequest?requisition=http://jpfhir.jp/fhir/core/IdSystem/resourceInstance-identifier|1234567890
```

#### Operation一覧

本プロファイルでは、リソースに対する固有の操作は定義されていない。

### サンプル

* [**処方オーダ**][jp-servicerequest-order-medication-requesting-example-1]
* [**注射オーダ**][jp-servicerequest-order-medication-requesting-example-2]

## 注意事項

### 記述の単位について
本プロファイルでは、ServiceRequestリソースの記述はオーダ単位とする。基底のServiceRequestは「1つのリソースで1つの処置を要求する」ことを前提としており、本プロファイルでは、1つのServiceRequestで1件の処方オーダまたは注射オーダを表す。オーダ内の個々の薬剤指示は、[JP_MedicationRequest][JP_MedicationRequest]または[JP_MedicationRequest_Injection][JP_MedicationRequest_Injection]で表す。

### オーダ種別、処方区分・注射区分の記述方法について
`category`のスライシングと`first`スライスは親プロファイル（[JP_ServiceRequest_OrderCommon][JP_ServiceRequest_OrderCommon]）で定義されている。本プロファイルでは、`first`スライスの定義（値セットとバインディング強度）をそのまま使用し、処方区分／注射区分を格納する`second`スライスを追加する。

| スライス名 | 多重度 | 内容 | 値セット | 定義元 |
| --- | --- | --- | --- | --- |
| first | 1..1 | オーダ種別（処方／注射） | [JP_ServiceRequest_OrderCategory_VS][JP_ServiceRequest_OrderCategory_VS]（required） | 親プロファイル |
| second | 0..* | 処方区分または注射区分 | `JP_MedicationCategory_VS`（jpfhir-terminology、required） | 本プロファイル |

#### オーダ種別（first）

[JP_ServiceRequest_OrderCategory_VS][JP_ServiceRequest_OrderCategory_VS]には処方・注射以外のオーダ種別も含まれるが、本プロファイルでは次のいずれかのコードを指定する。いずれも[JP_ServiceRequest_OrderCategory_CS][JP_ServiceRequest_OrderCategory_CS]の「drug」（薬剤）の下位コードである。値セットの範囲は親プロファイルと同じであるが、これ以外のコードはインバリアント（jp-servicerequest-medication-ordercategory）によりエラーとなる。

| code | display | 用途 |
| --- | --- | --- |
| prescription | 処方 | 処方オーダ（内服・外用など） |
| injection | 注射 | 注射オーダ（注射・点滴・注入など） |

#### 処方区分・注射区分（second）

[JP_MedicationRequest][JP_MedicationRequest]および[JP_MedicationRequest_Injection][JP_MedicationRequest_Injection]の`category`と同じコード体系を使用する。オーダ種別が「処方」の場合は処方区分を、「注射」の場合は注射区分を指定する。複数の観点（例：入院処方かつ定期処方）を表す場合は繰り返して指定する。

| オーダ種別 | 主なコード体系 | コード例 |
| --- | --- | --- |
| 処方 | MERIT-9処方オーダ表7（`http://jpfhir.jp/fhir/core/CodeSystem/JP_MedicationCategoryMERIT9_CS`）、JHSP0007表（`http://jpfhir.jp/fhir/core/CodeSystem/JHSP0007`） | OHP 外来処方、OHO 院外処方、IHP 入院処方、ORD 定期処方、XTR 臨時処方、DCG 退院処方、BDP 持参薬処方 |
| 注射 | JHSI0001表（`http://jpfhir.jp/fhir/core/CodeSystem/JHSI0001`）、MERIT-9処方オーダ表7 | FTP 定時処方、EMP 至急処方、PFP 事後処方、OTP 頓用処方、IHP 入院処方 |

処方区分と注射区分は同じ値セットに含まれるため、スライスは1つ（second）とし、どちらを指定するかはオーダ種別で判断する。本プロファイルでは、オーダ種別と区分コードの組み合わせを制約しない。

#### バインディング強度

`first`スライスは親プロファイルの定義（required）をそのまま使用する。`second`スライスは固定値を持たず、バインドする値セットによってスライスを判別するため、required とした。なお、[JP_MedicationRequest][JP_MedicationRequest]および[JP_MedicationRequest_Injection][JP_MedicationRequest_Injection]の`category`は preferred であり、MedicationRequest側で値セット外のコードを使用している場合でも、本プロファイルの`second`スライスには値セット内のコードを指定する必要がある。

オーダ種別が「処方」、処方区分が「外来処方」かつ「院外処方」のインスタンス例を示す。
```json
{
  "resourceType": "ServiceRequest",
  ...
  "category": [
    {
      "coding": [ {
        "system": "http://jpfhir.jp/fhir/core/CodeSystem/JP_ServiceRequest_OrderCategory_CS",
        "code": "prescription",
        "display": "処方"
      } ]
    },
    {
      "coding": [ {
        "system": "http://jpfhir.jp/fhir/core/CodeSystem/JP_MedicationCategoryMERIT9_CS",
        "code": "OHP",
        "display": "外来処方"
      } ]
    },
    {
      "coding": [ {
        "system": "http://jpfhir.jp/fhir/core/CodeSystem/JP_MedicationCategoryMERIT9_CS",
        "code": "OHO",
        "display": "院外処方"
      } ]
    }
  ]
}
```

### オーダIDの記述方法について
オーダIDは、親プロファイルの`identifier[orderID]`スライス（`type`にv2-0203の`PLAC`を指定）に記述する。配下のMedicationRequestとオーダ番号で対応付ける場合は、`requisition`にも同じオーダ番号を設定する。

オーダIDが「1234567890」のインスタンス例を示す。
```json
{
  "resourceType": "ServiceRequest",
  ...
  "identifier": [
    {
      "type": {
        "coding": [ {
          "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
          "code": "PLAC",
          "display": "Placer Identifier"
        } ]
      },
      "system": "http://jpfhir.jp/fhir/core/IdSystem/resourceInstance-identifier",
      "value": "1234567890"
    }
  ],
  "requisition": {
    "system": "http://jpfhir.jp/fhir/core/IdSystem/resourceInstance-identifier",
    "value": "1234567890"
  }
}
```

### 処方箋コメントの記述方法について
処方オーダ・注射オーダ全体に係るコメント（処方箋コメント）は、`note`要素を使用してAnnotation型で記述する。親プロファイル（[JP_ServiceRequest_OrderCommon][JP_ServiceRequest_OrderCommon]）で「依頼コメント」として定義されている`note`を、本プロファイルでは処方箋コメントとして使用する。

個々の薬剤に係るコメントは、本プロファイルではなく、[JP_MedicationRequest][JP_MedicationRequest]または[JP_MedicationRequest_Injection][JP_MedicationRequest_Injection]の`note`に記述する。

| コメントの対象 | 記述先 |
| --- | --- |
| 処方オーダ・注射オーダ全体（処方箋コメント） | 本プロファイルの`note` |
| 個々の薬剤 | JP_MedicationRequest／JP_MedicationRequest_Injectionの`note` |

処方箋コメントが「腎機能低下のため、用量調整済み」のインスタンス例を示す。
```json
{
  "resourceType": "ServiceRequest",
  ...
  "note": [
    {
      "text": "腎機能低下のため、用量調整済み"
    }
  ]
}
```

### オーダの階層構造の記述方法について
親プロファイル（[JP_ServiceRequest_OrderCommon][JP_ServiceRequest_OrderCommon]）では、オーダ単位と項目単位のリソースを`basedOn`で関連付ける使い方はFHIR基底仕様の本来の意図とは異なるとして採用せず、オーダの階層構造の具体的な記述方法を定めていない。ただし、ユースケースレベルのプロファイルでそのような使い方をすることは妨げないとしている。

本プロファイルもこの方針に従い、配下のMedicationRequestとの関連を要素の制約として定義しない。本節で示す関連付けの方法は参考情報であり、本プロファイルへの準拠を判断する要件ではない。関連付けが必要な場合は、次のいずれかの方法で表現することができる。

#### MedicationRequest.basedOnによる参照

個々の[JP_MedicationRequest][JP_MedicationRequest]／[JP_MedicationRequest_Injection][JP_MedicationRequest_Injection]（子）から、本プロファイルに準拠したServiceRequest（親）を関連付ける。関連付けの表現として、次の2つの例を示す。**どちらか一方を採用すればよく**、両方を設定する必要はない（両方を設定してもよい）。

* 例1：`basedOn`による参照（リソースの参照で関連付ける）
* 例2：`requisition`と`groupIdentifier`によるオーダ番号の一致（識別子で関連付ける）

いずれの例も、参照や識別子の向きは子（MedicationRequest）から親（ServiceRequest）になるため、親のServiceRequestを取得しただけでは配下のMedicationRequestを辿ることができない。

##### 例1：basedOnによる参照

MedicationRequestの`basedOn`から、本プロファイルに準拠したServiceRequestを参照する。両プロファイルの`basedOn`は`JP_ServiceRequest_Common`への参照を許容しており、本プロファイルはその派生であるため、追加の制約なしに利用できる。

MedicationRequestの`basedOn`から、ServiceRequest「jp-servicerequest-order-medication-requesting-example-1」を参照するインスタンス例を示す。
```json
{
  "resourceType": "MedicationRequest",
  ...
  "basedOn": [
    {
      "reference": "ServiceRequest/jp-servicerequest-order-medication-requesting-example-1"
    }
  ]
}
```

親と子をまとめて取得する場合は、`_revinclude`を用いて検索する必要がある（サーバーが`_revinclude`に対応している場合に限る）。

```
GET [base]/ServiceRequest?_id=jp-servicerequest-order-medication-requesting-example-1&_revinclude=MedicationRequest:based-on
```

##### 例2：requisitionとgroupIdentifierによるオーダ番号の一致

ServiceRequestの`requisition`とMedicationRequestの`groupIdentifier`に同じオーダ番号（system：`http://jpfhir.jp/fhir/core/IdSystem/resourceInstance-identifier`）を設定する。リソースの参照を用いないため、参照を解決しなくても同じオーダに属するリソースを特定できる。

MedicationRequestの`groupIdentifier`にオーダ番号「1234567890」を設定したインスタンス例を示す。
```json
{
  "resourceType": "MedicationRequest",
  ...
  "groupIdentifier": {
    "system": "http://jpfhir.jp/fhir/core/IdSystem/resourceInstance-identifier",
    "value": "1234567890"
  }
}
```

いずれの例を採用する場合も、MedicationRequestの`identifier[requestIdentifier]`には、オーダ番号を接頭部に持つ薬剤ごとの識別子（例：オーダ番号`1234567890`に対して`1234567890.1.1`）を設定する。

#### orderDetailの拡張による参照

ServiceRequest側から配下のMedicationRequestを参照する必要がある場合は、`orderDetail`に拡張を追加し、MedicationRequestへの参照を格納する方法が考えられる。この方法では、親のServiceRequestを取得するだけで配下のMedicationRequestへの参照が得られる。なお、`_include`で配下のMedicationRequestをまとめて取得する場合は、この拡張の参照を対象とするSearchParameterもあわせて定義する必要がある。

この拡張はJP Coreでは定義していないため、利用する場合は派生プロファイルで定義すること。なお、`orderDetail`を使用する場合は、基底仕様の制約（prr-1）により`code`も設定する必要がある。

以下は、拡張URLを`http://example.org/fhir/StructureDefinition/servicerequest-orderdetail-medicationrequest`（例示用）とし、1つのMedicationRequestにつき1つの`orderDetail`を設定した記述例である。

```json
{
  "resourceType": "ServiceRequest",
  "id": "example-orderdetail",
  "meta": {
    "profile": [
      "http://jpfhir.jp/fhir/core/StructureDefinition/JP_ServiceRequest_Order_Medication_Requesting"
    ]
  },
  "identifier": [
    {
      "type": {
        "coding": [ {
          "system": "http://terminology.hl7.org/CodeSystem/v2-0203",
          "code": "PLAC"
        } ]
      },
      "system": "http://jpfhir.jp/fhir/core/IdSystem/resourceInstance-identifier",
      "value": "1234567890"
    }
  ],
  "requisition": {
    "system": "http://jpfhir.jp/fhir/core/IdSystem/resourceInstance-identifier",
    "value": "1234567890"
  },
  "status": "active",
  "intent": "order",
  "category": [
    {
      "coding": [ {
        "system": "http://jpfhir.jp/fhir/core/CodeSystem/JP_ServiceRequest_OrderCategory_CS",
        "code": "prescription",
        "display": "処方"
      } ]
    }
  ],
  "code": {
    "text": "処方オーダ"
  },
  "orderDetail": [
    {
      "extension": [ {
        "url": "http://example.org/fhir/StructureDefinition/servicerequest-orderdetail-medicationrequest",
        "valueReference": {
          "reference": "MedicationRequest/jp-medicationrequest-example-1"
        }
      } ],
      "text": "RP1 ムコダイン錠２５０ｍｇ"
    },
    {
      "extension": [ {
        "url": "http://example.org/fhir/StructureDefinition/servicerequest-orderdetail-medicationrequest",
        "valueReference": {
          "reference": "MedicationRequest/jp-medicationrequest-example-2"
        }
      } ],
      "text": "RP2 パンスポリンＴ錠１００　１００ｍｇ"
    }
  ],
  "subject": {
    "reference": "Patient/jp-patient-example-1"
  },
  "authoredOn": "2026-04-01T10:00:00+09:00"
}
```

### 親プロファイルで定義されている属性について
親プロファイルである「[JP_ServiceRequest_OrderCommon][JP_ServiceRequest_OrderCommon]」で定義されている属性（依頼科、入外区分、優先度、実施予定日時、依頼日時、依頼者、依頼病名、適用保険など）については、本プロファイルにおいてもそのまま使用する。ただし、`note`は依頼コメントではなく処方箋コメントとして使用する（「処方箋コメントの記述方法について」を参照）。

`code`は本プロファイルでは制約しない。オーダ名称などを表す場合は`code.text`を使用してよい。

{% include markdown-link-references.md %}
