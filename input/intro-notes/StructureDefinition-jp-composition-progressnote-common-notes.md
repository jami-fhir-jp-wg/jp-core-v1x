### 必須要素

本プロファイルに準拠するためには、次の項目の値が存在しなければならない。

- status : 記録のステータス
- type : 記録の種別
- subject : 記録が書かれた対象の患者
- date : 記録の最終更新日時
- author : 記録の作成者
- title : 記録の人間向けのタイトル

### Extensions定義

本プロファイルで定義された拡張は次の通りである。

|拡張|説明|定義|値型|
|:----|:----|:----|:----|
|記事グループNo|記事グループの連番<br/>《section配下》|[JP_Composition_GroupNo]|integer|
|イベント日時|記事が書かれた対象の日時<br/>《section配下》|[JP_Composition_EventDateTime]|dateTime|
|記事入力日時|記事ごとの入力日時<br/>《section配下》|[JP_Composition_DataEnterDateTime]|dateTime|
|サムネイル画像|添付ファイルや添付画像などのサムネイル画像<br/>《section配下》|[JP_Composition_ThumbnailImage]|Attachment|

また、外部で定義された以下の拡張を使用する。

|拡張|説明|定義|値型|
|:----|:----|:----|:----|
|診療科|記事が書かれた診療科<br/>《リソース直下》|[JP_Common_Department]|CodeableConcept|
|入外区分|記事の対象となった診療行為の入外区分<br/>《リソース直下》|[JP_Common_InOut]|CodeableConcept|
|版数|記事のバージョン<br/>《リソース直下》|[composition-clinicaldocument-versionNumber]|string|

### 制約一覧

本プロファイルで追加された制約は以下の通りである。

- subject : 本プロファイルでは必須とする

### 項目の追加

本プロファイルで追加された項目は以下の通りである。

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

#### Search Parameter一覧

| コンフォーマンス    | パラメータ                   | 型         | 例                                                                                 |
| ---------------- | -------------------------- |  --------- | ---------------------------------------------------------------------------------- |
| SHALL            | identifier                 | token      | GET [base]/Compoisition?identifier=http://myhospital.com/fhir/Compoisition\|123 |
| SHOULD           | patient               | reference | GET [base]/Compoisition?patient=Patient/123                                  |
| MAY              | patient,type               | reference,token | GET [base]/Compoisition?patient=Patient/123&type=11506-3                                  |
| MAY              | patient,date         | reference,date | GET [base]/Compoisition?patient=Patient/123&date=ge2026-08-24             |
| MAY              | patient,period         | reference,date | GET [base]/Compoisition?patient=Patient/123&event=sa2026-08-24             |
| MAY              | patient,type,date         | reference,token,date | GET [base]/Compoisition?patient=Patient/123&type=11506-3&date=ge2026-08-24 |

##### 必須検索パラメータ

本プロファイルに準拠するためには、以下の検索パラメータをサポートしなければならない（SHALL）

1. 検索パラメータidentifierを指定し、レコードIDなどの識別子によりCompoisitionを検索

   ```
   GET [base]/Compoisition?identifier={system|}[code]
   ```
   例：
   ```
   GET [base]/Compoisition?identifier=http://myhospital.com/fhir/Compoisition|123
   ```
   
   指定された識別子に一致するCompoisitionリソースを含むBundleを検索する。

##### 推奨検索パラメータ

本プロファイルに準拠するためには、以下の検索パラメータをサポートすることが推奨される（SHOULD）

1. 検索パラメータpatientを指定し、該当するすべてのCompoisitionを検索

   ```
   GET [base]/Compoisition?patient={reference}
   ```
   例：
   ```
   GET [base]/Compoisition?patient=Patient/123
   ```
   
   指定された患者のすべてのCompoisitionリソースを含むBundleを検索する。

##### 追加検索パラメータ

オプションとして次の検索パラメータをサポートすることができる（MAY）

1. 検索パラメータpatientとtypeを指定し、該当するすべてのCompoisitionを検索

      ```
      GET [base]/Compoisition?patient={reference}&type={type}
      ```
      例：
      ```
      GET [base]/Compoisition?patient=Patient/123&type=11506-3
      ```
   
      指定された患者および記録種別のすべてのCompoisitionを含むBundleを検索する。

2. 検索パラメータpatientとdateを指定し、該当するすべてのCompoisitionを検索

      * dateに対する次の比較演算子のサポートを含む: gt,lt,ge,le
      * AND検索のオプションのサポートを含む (例えば.date=[date]&date=[date]&...)
      
      ```
      GET [base]/Compoisition?patient={reference}&date={gt|lt|ge|le}[date]{&date={gt|lt|ge|le}[date]&...}
      ```
      例：
      ```
      GET [base]/Compoisition?patient=Patient/123&date=ge2026-08-24
      ```
   
      指定された患者および入力日のすべてのCompoisitionを含むBundleを検索する。

3. 検索パラメータpatientとeventを指定し、該当するすべてのCompoisitionを検索

      * event.periodに対する次の比較演算子のサポートを含む: gt,lt,ge,le,sa,eb
      * AND検索のオプションのサポートを含む (例えば.event=[date]&event=[date]&...)
      
      ```
      GET [base]/Compoisition?patient={reference}&event={gt|lt|ge|le|sa|eb}[date]{&event={gt|lt|ge|le|sa|eb}[date]&...}
      ```
      例：
      ```
      GET [base]/Compoisition?patient=Patient/123&event=ge2026-08-24
      ```
   
      指定された患者および診療日以降のすべてのCompoisitionを含むBundleを検索する。

4. 検索パラメータpatient, type, dateを指定し、該当するすべてのCompoisitionを検索

      * dateに対する次の比較演算子のサポートを含む: gt,lt,ge,le
      * AND検索のオプションのサポートを含む (例えば.date=[date]&date=[date]&...)

      ```
      GET [base]/Compoisition?patient={reference}&type={type}&date={gt|lt|ge|le}[date]{&date={gt|lt|ge|le}[date]&...}
      ```
      例：
      ```
      GET [base]/Compoisition?patient=Patient/123&type=11506-3&date=ge2026-08-24
      ```
      ```
      GET [base]/Compoisition?patient=Patient/123&type=11506-3&date=ge2026-08-24
      ```
   
      指定された患者、記録種別、入力日のすべてのCompoisitionを含むBundleを検索する。

##### オプション検索パラメータ 

 本プロファイルで追加定義されたオプション検索パラメータはない。

## 注意事項
### 記事テキストの記述方法について
C-CDA on FHIRのProgress Noteでは、同一種別のセクションのインスタンスは最大１個に制限されている一方、日本の電子カルテシステムの実装では複数の記事が記載できる場合がある。そこで、本プロファイルでは、同一種別のセクションのインスタンスを複数許すことにより複数の記事を記述できるようにする。その場合、記事の順序は配列の並びで表すこととする。また、記事はすべてトップレベルのセクションに記述し、サブセクションは使用しない。

記事テキストはセクションのtext.div要素でXHTML形式で記述する。

### 記録の版数の記述方法について
記録の版数を記述するには、FHIRで定義されている「[composition-clinicaldocument-versionNumber]」拡張を使用して、string型で記述する。url要素の値は「http://hl7.org/fhir/StructureDefinition/composition-clinicaldocument-versionNumber」とする。版数の形式は実装依存とし、本プロファイルでは規定しない。

版数「2」の場合のインスタンス例を示す。
```json
  "extension": [ {
    "url": "http://hl7.org/fhir/StructureDefinition/composition-clinicaldocument-versionNumber",
    "valueString": "2"
  } ]
```

### 診療科の記述方法について
記録を記載した診療科は、Compositionリソースの標準的な要素では記述が難しいため、JP Coreで定義されている「[JP_Common_Department]」拡張を使用してCodeabacleConcept型で記述する。使用する標準コードはSS-MIX2診療科コードを推奨する。

診療科が「内科」の場合のインスタンス例を示す。
```json
  "extension": [ {
    "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Common_Department",
    "valueCodeableConcept": {
      "coding": [ {
        "system": "http://jami.jp/SS-MIX2/CodeSystem/ClinicalDepartment",
        "code": "01",
        "display": "内科"
      }, {
        "system": "http://myhospital.com/CodeSystem/department",
        "code": "01",
        "display": "内科"
      } ]
    }
  } ]
```

### 入外区分の記述方法について
記録の対象となった診療行為の入外区分は、Compositionリソースの標準的な要素では記述が難しいため、JP Coreで定義されている「[JP_Common_InOut]」拡張を使用してCodeabacleConcept型で記述する。使用する標準コードはHL7 V3のActCodeコードシステムを推奨する。

入外区分が「外来」の場合のインスタンス例を示す。
```json
  "extension": [ {
    "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Common_InOut",
    "valueCodeableConcept": {
      "coding": [ {
        "system": "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code": "AMB",
        "display": "外来"
      } ]
    }
  } ]
```

### 診察日時の記述方法について
診察日時は記録が書かれた対象の診察が行われた日時のことで、通常date要素と同じ値になるはずであるが、いわゆる事後入力や確定後の追記によりdate要素と異なる値になる場合には、event.period要素を使用してPeriod型で記述する。

開始日時、終了日時が管理されている場合は、event.period.start, event.period.end の各要素にそれぞれ記述する。終了日時が管理されていない場合は、event.period.endにはevent.period.startと同じ値を指定する。時刻情報が管理されていない場合は、診療日をevent.period.start, event.period.end の両方にセットする。

診察日時を記述したevent要素のcode要素には「[JP_Composition_EventType_VS]」から「consul-datetime」を固定値としてセットする。同じくdetail要素にはその診察に関するEncounterリソースへの参照を記述してもよい。

診察日時が「2026-08-19 11:00:00」の場合のインスタンス例を示す。
```json
  "event": [ {
    "code": {
      "coding": [ {
        "system": "http://jpfhir.jp/fhir/core/CodeSystem/JP_Composition_EventType_CS",
        "code": "consul-datetime",
        "display": "診察日時"
      } ]
    },
    "period": {
      "start": "2026-08-19T11:00:00+09:00",
      "end": "2026-08-19T11:00:00+09:00"
    }
  } ]
```

### イベント日時の記述方法について
イベント日時は、記事が書かれた対象の日時のことで、通常date要素と同じ値になるはずであるが、複数の日時時点の記事を記述する（「経時記録」と呼ばれる場合もある）場合には、拡張「[JP_Composition_EventDateTime]」を使用してdateTime型で記述する。

イベント日時が「2026-08-19 11:00:00」の場合のインスタンス例を示す。
```json
  "extension": [ {
    "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_EventDateTime",
    "valueDateTime": "2026-08-19T11:00:00+09:00"
  } ]
```

### 最終更新日時の記述方法について
記録全体の最終更新日時は、date要素を使用してdateTime型で記述する。

入力日時が「2026-08-19 11:00:02」の場合のインスタンス例を示す。
```json
  "date": "2026-08-19T11:00:02+09:00"
```

### 入力者の記述方法について
記録全体の入力者は、author要素を使用して、Reference型で入力者を記述したPractitioner等のリソースを参照する。

入力者が「Practitioner/1234567」の場合のインスタンス例を示す。
```json
  "author": [ {
    "reference": "Practitioner/1234567"
  } ]
```

### タイトルの記述方法について
タイトルは、必須要素であるtitle要素を使用して、string型で記述する。本プロファイルでは、「経過記録」など記録種別の名称を記載することを推奨するが、記録ごとのタイトルがあればそれを記載してもよい。

タイトルが「経過記録」の場合のインスタンス例を示す。
```json
  "title": "経過記録"
```

### 記事入力日時の記述方法について
記事ごとの入力日時は通常date要素と同じ値になるが、確定後の追記によりdate要素と異なる値となる場合がある。その場合、セクションの「[JP_Composition_DataEnterDateTime]」拡張を使用して、dateTime型で記述する。

下記はO欄の一部の記事のみ入力日時が異なる場合のインスタンス例を示す。
```json
  "date": "2024-08-19T11:00:02+09:00",
  "author": [ {
    "reference": "Practitioner/1234567"
  } ],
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
    "extension": [ {
      "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_DataEnterDateTime",
      "valueDateTime": "2024-08-19T11:07:20+09:00"
    } ],
    "title": "Objective Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "61149-1",
        "display": "Objective Section"
      } ]
    },
    "author": [ {
      "reference": "Practitioner/1000231"
    } ],
    "text": {
      "status": "additional",
      "div": "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>下肺野の過膨張や肺炎の影が見られ、ウイルス性の肺炎と思われる。</p><p/></div>"
    }
  }, {
    "extension": [ {
      "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_DataEnterDateTime",
      "valueDateTime": "2024-08-19T11:00:02+09:00"
    } ],
    "title": "Objective Section",
    "code": {
      "coding": [ {
        "system": "http://loinc.org",
        "code": "61149-1",
        "display": "Objective Section"
      } ]
    },
    "author": [ {
      "reference": "Practitioner/1000231"
    } ],
    "text": {
      "status": "additional",
      "div": "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>【検体検査結果】</p><p>生化学Ａ,糖・有機酸,尿定量（新尿）,尿一般,血液一般 採取日時：2024-08-19 </p><p>総蛋白                         4.7</p><p>TP(その他)                     0.5</p><p><b>ALB                     H 41</b></p><p>C3                             </p><p/></div>"
    }
  } ]
```

### 記事入力者の記述方法について
記事ごとの入力者は通常記録全体の入力者であるauthor要素の値と同じになるが、確定後の追記で異なる医療従事者が入力した場合は異なる値になる。そのような場合、セクションのauthor要素を使用して記事ごとの入力者を記述する。

インスタンス例については、前節の記事入力日時を参照のこと。

### 添付ファイル、添付画像とそのサムネイル画像の記述方法について
記事に張り付けた添付ファイルや添付画像は、DocumentReferenceリソースを使用して記述し、entry要素から参照することとする。DocumentReferenceでの記述方法は本プロファイルでは規定しない。

また、添付ファイルや添付画像のサムネイル画像を記述するには、セクションの「[JP_Composition_ThumbnailImage]」拡張を使用して、Attachment型で記述する。画像データはdata要素にBase64でエンコードしたテキストとしてセットし、そのMIMEタイプをcontentType要素にセットする。この拡張は複数指定可能であり、複数のサムネイル画像を持たせることができる。

なお、text.div要素の中に記事テキストの一部として埋め込まれる画像（ここでは「埋め込み画像」と呼ぶ）については、DocumentReferenceリソースを使用して記述する必要はない。埋め込み画像の場合も、「[JP_Composition_ThumbnailImage]」拡張でサムネイル画像を記述することはできる。

添付画像本体とサムネイル画像のインスタンス例を示す。（サムネイル画像の画像データは先頭部分のみ）
```json
  "section": [ {
    "extension": [ {
      "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_ThumnailImage",
      "valueAttachment": {
        "contentType": "image/jpeg",
        "data": "/9j/4AAQSkZJRgABAQAAAQABAAD/..."
      }
    } ],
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
  } ]
```

{% include markdown-link-references.md %}
