// ==============================
//   Profile 定義
// ==============================
Profile: JP_Composition_ClinicalNote_Common
Parent: Composition
Id: jp-composition-clinicalnote-common
Title: "JP Core Composition ClinicalNote Common Profile"
Description: "このプロファイルは、Compositionリソースに対して、診療記録等に関する情報を送受信するための共通の制約と拡張を定めたものである。"
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Composition_ClinicalNote_Common"
* ^status = #active
* ^date = "2026-11-28"
* . ^short = "診療記録に関する詳細な情報"
* . ^definition = "診療記録に関する詳細な情報"

* obeys consistent-article-group-extension

* extension ^slicing.discriminator.type = #value
* extension ^slicing.discriminator.path = "url"
* extension ^slicing.rules = #open
* extension contains
    $version-number named versionNumber ..1 and
    JP_Common_Department named department ..1 and
    JP_Composition_EventDateTime named eventDateTime ..1
* extension[versionNumber] ^short = "記録の版数"
* extension[versionNumber] ^definition = "記録の版数。形式は実装依存とし、本プロファイルでは規定しない。"

* subject 1.. MS
* subject ^short = "記録の対象患者"
* subject ^definition = "記録の対象となった患者"
* subject only Reference(JP_Patient)

* date MS
* date ^short = "記録の最終更新日時"
* date ^definition = "記録の最終更新日時"

* author MS
* author ^short = "記録の作成者"
* author ^definition = "記録を作成した人物"

* attester MS
* attester ^short = "記録の承認者"
* attester ^definition = "記録を承認した人物。作成責任者"

* title ^short = "記録の人間向けのタイトル"
* title ^definition = "記録の人間向けのタイトル"

* section ^short = "セクション"
* section ^definition = "セクション"

* section
  * extension ^slicing.discriminator.type = #value
  * extension ^slicing.discriminator.path = "url"
  * extension ^slicing.rules = #open
  * extension contains
    JP_Composition_GroupNo named groupNo 0..1 MS and
    JP_Composition_EventDateTime named eventDateTime 0..1 MS and
    JP_Composition_DataEnterDateTime named dataEnterDateTime 0..1 MS and
    JP_Composition_ThumbnailImage named thumbnailImage 0..* MS
  * title 1.. MS
  * code 1.. MS
    * coding 1..
      * system 1..
      * code 1..
  * section ..0

Invariant: consistent-article-group-extension
Description: "記事グループ番号は対象セクションすべてに指定するか、すべて省略する"
Severity: #error
Expression: """
  section.extension('http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_GroupNo').empty()
  or
  section.all(extension('http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Composition_GroupNo').exists())
"""
