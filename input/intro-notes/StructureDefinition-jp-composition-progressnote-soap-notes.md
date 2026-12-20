### 必須要素

本プロファイルに準拠するためには、次の項目の値が存在しなければならない。

- status : 記録のステータス
- type : 記録の種別
- subject : 記録が書かれた対象の患者
- date : 記録の最終更新日時
- author : 記録の作成者
- title : 記録の人間向けのタイトル

### Extensions定義

本プロファイルで定義された拡張は特にない。なお、本プロファイルでは外部で定義された以下の拡張を使用する。

|拡張|説明|定義|値型|
|:----|:----|:----|:----|
|記事グループNo|記事グループの連番<br/>《section配下》|[JP_Composition_GroupNo]|integer|
|イベント日時|記事が書かれた対象の日時<br/>《section配下》|[JP_Composition_EventDateTime]|dateTime|
|記事入力日時|記事ごとの入力日時<br/>《section配下》|[JP_Composition_DataEnterDateTime]|dateTime|
|サムネイル画像|添付ファイルや添付画像などのサムネイル画像<br/>《section配下》|[JP_Composition_ThumbnailImage]|Attachment|
|診療科|記事が書かれた診療科<br/>《リソース直下》|[JP_Common_Department]|CodeableConcept|
|入外区分|記事の対象となった診療行為の入外区分<br/>《リソース直下》|[JP_Common_InOut]|CodeableConcept|
|版数|記事のバージョン<br/>《リソース直下》|[composition-clinicaldocument-versionNumber]|string|

### 使用するセクション
本プロファイルで参考にした [C-CDA on FHIR Progress Note](https://hl7.org/fhir/us/ccda/StructureDefinition-Progress-Note.html)　では多様なセクションが定義されているが、本プロファイルでは、そのうち以下のセクションを使用する。いずれもLOINCコードである。同一種別の記事テキストを複数記述するために、同一コードのセクションを複数使用することが可能である。

| セクションコード | セクション名 | 用途 |
|------------|--------------|-----|
| 11450-4 | Problems Section | 対象プロブレム |
| 61150-9 | Subjective Section| S欄 |
| 61149-1 | Objective Section | O欄 |
| 51848-0 | Assessment Section | A欄 |
| 18776-5 | Plan of Treatment Section | P欄 |
| 77599-9 | Additional documentation | その他（フリー欄） |

### 制約一覧

本プロファイルで追加された制約は以下の通りである。

- type : ValueSet「[JP_Composition_Type_ProgressNote_SOAP_VS]」 の使用を推奨する。経過記録の場合、LOINCコード「11506-3」(Progress note)となる。
- section : 上記「使用するセクション」で定義されたセクションに限定する

また、親プロファイル「[JP_Composition_ProgressNote_Common]」の以下の制約を引き継ぐ。
- subject : 本プロファイルでは必須とする

### 項目の追加

本プロファイルで追加された項目は特にない。

また、親プロファイル「[JP_Composition_ProgressNote_Common]」で追加された以下の項目を使用する。

* 版数（拡張「[composition-clinicaldocument-versionNumber]」を使用）：記録の版数
* 診療科（拡張「[JP_Common_Department]」を使用）：記録が書かれた診療科
* 入外区分（拡張「[JP_Common_InOut]」を使用）：記録の対象となった診療行為の入外区分
* 記録種別（type要素、category要素を使用）：記録の種別
* 診察日時（event.period要素を使用）：記録の対象となった診療行為が行われた日時。通常date要素と同じになるが、事後入力によりdate要素と異なる場合に使用する。
* イベント日時（拡張「[JP_Composition_EventDateTime]」を使用）：記事が書かれた対象の日時。通常date要素と同じになるが、事後入力や複数の時刻に対する記事入力によりdate要素と異なる場合に使用する。
* 対象患者（subject要素を使用）：記録の対象となった患者
* 最終更新日時（date要素を使用）：記録全体を更新した最終日時
* 入力者（author要素を使用）：記録全体を入力した医療従事者
* タイトル（title要素を使用）：記録全体のタイトル
* 記事グループNo（拡張「[JP_Composition_GroupNo]」を使用）：記事グループをまとめる連番
* 記事入力日時（拡張「[JP_Composition_DataEnterDateTime]」を使用）：記事を入力した日時。記事の入力日時は通常date要素と同じになるが、確定後の追記によりdate要素と異なる場合に使用する。
* 記事入力者（section.authorを使用）：記事を入力した医療従事者
* 記事テキスト（section.textを使用）：記事のテキスト
* サムネイル画像（拡張「[JP_Composition_ThumbnailImage]」を使用）：添付ファイルや添付画像のサムネイル画像

## 利用方法

### OperationおよびSearch Parameter 一覧

本プロファイルで追加されたOperationおよびSearch Parameterは特にない。

#### サンプル

* [**経過記録**][jp-composition-progressnote-soap-example-1]

## 注意事項
### Compositionリソースの全体構造
本プロファイルにおけるCompositionリソースの全体構造を下図に示す。

<!-- ![](composition_progressnote_structure.svg) -->
<img src="composition_progressnote_soap_structure.svg" style="display: block; width: 50%; height: auto; margin: 0; float:none;" alt="SOAP形式Compositionリソースの全体構造"/>

### 記録の種別について
記録の種別はtype要素を使用してCodeableConcept型で記述する。使用するコードは、ValueSet「[JP_Composition_Type_ProgressNote_SOAP_VS]」を推奨するが、このValueSetにない場合には、それ以外のLOINCコードやローカルコードを使用してもよい。

category要素には、type要素と同じ値を指定することを推奨するが、多重度が「0..*」であるため、検索時に有用と思われるそれ以外の分類コードを追加指定してもよい。

### 対象プロブレムの記述方法について
記録の対象となったプロブレムがある場合、 「Problems Section」セクション（LOINCコード「11450-4」）で記述する。複数プロブレムを記載することが可能で、entry要素から対象プロブレムのConditionリソースを参照し、entry.display要素でプロブレム名を記載する。

対象プロブレムがフリー入力された場合など、Conditionリソースとして記述できない場合は、entry要素からのConditionリソースの参照は省略することができる。

「D#0　全体に関係 (医師)」と「D#1　ＲＳウイルス肺炎」の２つのプロブレムを対象とした場合のインスタンス例を示す。
```json
 "section": [ {
    "title": "Problems Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "11450-4",
        "display": "Problems Section"
      } ]
    },
    "entry": [ {
      "reference": "Condition/00000040.-3.0",
      "display": "D#0　全体に関係 (医師)"
    }, {
      "reference": "Condition/00000040.3.0",
      "display": "D#1　ＲＳウイルス肺炎"
    } ]
  } ]
```

### 記事テキストの記述方法について
本プロファイルでは、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通り、記事テキストをトップレベルのセクションのtext.div要素でXHTML形式で記述し、サブセクションは使用しない。同一種別の記事テキストが複数記述したい場合は、同一コードのセクションを複数繰り返すことができる。

O欄に複数の記事を記載した場合のインスタンス例を示す。
```json
  "section": [ {
    "title": "Objective Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "61149-1",
        "display": "Objective Section"
      } ]
    },
    "entry": [ {
      "reference": "DocumentReference/00000040.20240819.110720.Z999.1.20.000.-3.O00.0"
    } ]
  }, {
    "title": "Objective Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "61149-1",
        "display": "Objective Section"
      } ]
    },
    "text": {
      "status": "additional",
      "div": "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>下肺野の過膨張や肺炎の影が見られ、ウイルス性の肺炎と思われる。</p><p/></div>"
    }
  }, {
    "title": "Objective Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "61149-1",
        "display": "Objective Section"
      } ]
    },
    "text": {
      "status": "additional",
      "div": "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>【検体検査結果】</p><p>生化学Ａ,糖・有機酸,尿定量（新尿）,尿一般,血液一般 採取日時：2024-08-19 </p><p>総蛋白                         4.7</p><p>TP(その他)                     0.5</p><p><b>ALB                     H 41</b></p><p>C3                             </p><p/></div>"
    }
  } ]
```

### 記録の版数の記述方法について
記録の版数を記述方法については、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通りとする。

### 診療科の記述方法について
記録を記載した診療科の記述方法については、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通りとする。

### イベント日時の記述方法について
イベント日時の記述方法については、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通りとする。

### 最終更新日時の記述方法について
最終更新日時の記述方法については、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通りとする。

### 入力者の記述方法について
入力者の記述方法については、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通りとする。

### タイトルの記述方法について
タイトルの記述方法については、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通りとする。

### 記事入力日時の記述方法について
記事ごとの入力日時の記述方法については、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通りとする。

### 記事入力者の記述方法について
記事ごとの入力者の記述方法については、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通りとする。

### 添付ファイル、添付画像とそのサムネイル画像の記述方法について
添付ファイル、添付画像とそのサムネイル画像の記述方法については、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通りとする。

### 複数の記事グループの記述方法について
本プロファイルでは、１つの記録の中に対象プロブレムおよびSOAP形式の記事のセット（以下、「記事グループ」と呼ぶ）が複数存在する場合に対応する。そのような場合には、記事グループごとに１から始まる連番を振り、各セクションについて「[JP_Composition_GroupNo]」拡張を使用してその連番を記述することで、どの記事グループに属するかを識別できるようにする。記事グループが１つしかない場合はこの拡張は省略することができる。

記事グループが２つあるインスタンス例を示す。
```json
  "section": [ {
    "extension": [ {
      "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_GroupNo",
      "valueInteger": 1
    } ],
    "title": "Problems Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "11450-4",
        "display": "Problems Section"
      } ]
    },
    "entry": [ {
      "reference": "Condition/00000040.-3.0",
      "display": "D#0　全体に関係 (医師)"
    } ]
  }, {
    "extension": [ {
      "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_GroupNo",
      "valueInteger": 1
    } ],
    "title": "Objective Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "61149-1",
        "display": "Objective Section"
      } ]
    },
    "text": {
      "status": "additional",
      "div": "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>臥床がちに過ごす。顔色不良。バイタルは著変無し。本日心内受診予定であったが、混んでいたため、明日に変更となる。</p></div>"
    }
  },{
    "extension": [ {
      "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_GroupNo",
      "valueInteger": 2
    } ],
    "title": "Problems Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "11450-4",
        "display": "Problems Section"
      } ]
    },
    "entry": [ {
      "reference": "Condition/00000040.3.0",
      "display": "D#1　ＲＳウイルス肺炎"
    } ]
  },{
    "extension": [ {
      "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_GroupNo",
      "valueInteger": 2
    } ],
    "title": "Objective Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "61149-1",
        "display": "Objective Section"
      } ]
    },
    "text": {
      "status": "additional",
      "div": "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>ﾊﾟｯﾁﾃｽﾄ施行する。25日判定とする。掻痒感出現時は伝えるように話す。</p></div>"
    }
  },{
    "extension": [ {
      "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_GroupNo",
      "valueInteger": 2
    } ],
    "title": "Objective Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "61149-1",
        "display": "Objective Section"
      } ]
    },
    "text": {
      "status": "additional",
      "div": "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>尿混濁あるため〇〇Ｄｒよりﾊﾟﾝｽﾎﾟﾘﾝの処方あり。</p></div>"
    }
  } ]
```

## その他、参考文献・リンク等

1. C-CDA on FHIR Progress Note [https://hl7.org/fhir/us/ccda/StructureDefinition-Progress-Note.html](https://hl7.org/fhir/us/ccda/StructureDefinition-Progress-Note.html)
2. JAHIS地域医療連携における経過記録構造化記述規約 Ver.1.0 [https://www.jahis.jp/files/user/04_JAHIS%20standard/17-007_JAHIS%E5%9C%B0%E5%9F%9F%E5%8C%BB%E7%99%82%E9%80%A3%E6%90%BA%E3%81%AB%E3%81%8A%E3%81%91%E3%82%8B%E7%B5%8C%E9%81%8E%E8%A8%98%E9%8C%B2%E6%A7%8B%E9%80%A0%E5%8C%96%E8%A8%98%E8%BF%B0%E8%A6%8F%E7%B4%84Ver.1.0.pdf](https://www.jahis.jp/files/user/04_JAHIS%20standard/17-007_JAHIS%E5%9C%B0%E5%9F%9F%E5%8C%BB%E7%99%82%E9%80%A3%E6%90%BA%E3%81%AB%E3%81%8A%E3%81%91%E3%82%8B%E7%B5%8C%E9%81%8E%E8%A8%98%E9%8C%B2%E6%A7%8B%E9%80%A0%E5%8C%96%E8%A8%98%E8%BF%B0%E8%A6%8F%E7%B4%84Ver.1.0.pdf)

{% include markdown-link-references.md %}
