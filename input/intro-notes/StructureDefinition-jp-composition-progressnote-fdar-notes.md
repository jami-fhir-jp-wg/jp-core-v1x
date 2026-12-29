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
本プロファイルで使用するFDARに相当するコードはLOINCでは定義されていないため、独自に定義した「[JP_Composition_Section_ProgressNote_FDAR_VS]」を使用することを推奨する。同一種別の記事テキストを複数記述するために、同一コードのセクションを複数使用することが可能である。

| セクションコード | セクション名 | 用途 |
|------------|--------------|-----|
| F | Focus Section | Focus欄 |
| D | Data Section| Data欄 |
| A | Action Section | Action欄 |
| R | Response Section | Response欄 |
| 77599-9 | Additional documentation | その他（フリー欄） |

### 制約一覧

本プロファイルで追加された制約は以下の通りである。

- type : ValueSet「[JP_Composition_Type_ProgressNote_FDAR_VS]」 の使用を推奨する。看護記録の場合、LOINCコード「28623-7」(Nurse Progress note)となる。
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

* [**看護記録**][jp-composition-progressnote-fdar-example-1]

## 注意事項
### Compositionリソースの全体構造
本プロファイルにおけるCompositionリソースの全体構造を下図に示す。

<!-- ![](composition_progressnote_structure.svg) -->
<img src="composition_progressnote_fdar_structure.svg" style="display: block; width: 70%; height: auto; margin: 0; float:none;" alt="FDAR形式のCompositionリソースの全体構造"/>

### 記録の種別について
記録の種別はtype要素を使用してCodeableConcept型で記述する。使用するコードは、ValueSet「[JP_Composition_Type_ProgressNote_FDAR_VS]」を推奨するが、このValueSetにない場合には、それ以外のLOINCコードやローカルコードを使用してもよい。

category要素には、type要素と同じ値を指定することを推奨するが、多重度が「0..*」であるため、検索時に有用と思われるそれ以外の分類コードを追加指定してもよい。

### 記事テキストの記述方法について
本プロファイルでは、親プロファイル「[JP_Composition_ProgressNote_Common]」の記述の通り、記事テキストをトップレベルのセクションのtext.div要素でXHTML形式で記述し、サブセクションは使用しない。同一種別の記事テキストが複数記述したい場合は、同一コードのセクションを複数繰り返すことができる。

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

## その他、参考文献・リンク等


{% include markdown-link-references.md %}
