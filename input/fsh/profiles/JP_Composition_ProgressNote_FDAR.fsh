// ==============================
//   Profile 定義
// ==============================
Profile: JP_Composition_ProgressNote_FDAR
Parent: JP_Composition_ProgressNote_Common
Id: jp-composition-progressnote-fdar
Title: "JP Core Composition ProgressNote FDAR Profile"
Description: "このプロファイルは、Compositionリソースに対して、FDAR形式の経過記録等に関する情報を送受信するための制約と拡張を定めたものである。"
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Composition_ProgressNote_FDAR"
* ^status = #active
* ^date = "2026-12-03"
* . ^short = "FDAR形式の経過記録等に関する詳細な情報"
* . ^definition = "FDAR形式の経過記録等に関する詳細な情報"

* type MS
* type ^short = "記録の種別"
* type ^definition = "記録の種別を表すコード。"
* type from $JP_Composition_Type_ProgressNote_FDAR_VS (preferred)
* type.coding.system 1..
* type.coding.code 1.. 

* section.code from $JP_Composition_Section_ProgressNote_FDAR_VS (preferred)
* section ^slicing.discriminator.type = #value
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section contains
    focus 0..* MS and
    data 0..* MS and
    action 0..* MS and
    response 0..* MS and
    additional 0..* MS

// Focus Section
* section[focus]
  * ^label = "Focus Section"
  * ^short = "Focus Section"
  * code = $JP_Composition_Section_ProgressNote_FDAR_CS#F
  * text MS
  * entry only Reference(JP_Condition)
  * section ..0

// Data Section
* section[data]
  * ^label = "Data Section"
  * ^short = "Data Section"
  * code = $JP_Composition_Section_ProgressNote_FDAR_CS#D
  * text MS
  * section ..0

// Action Section
* section[action]
  * ^label = "Action Section"
  * ^short = "Action Section"
  * code = $JP_Composition_Section_ProgressNote_FDAR_CS#A
  * text MS
  * section ..0

// Response Section
* section[response]
  * ^label = "Response Section"
  * ^short = "Response Section"
  * code = $JP_Composition_Section_ProgressNote_FDAR_CS#R
  * text MS
  * section ..0

// Additional Documentation Section
* section[additional]
  * ^label = "Additional Documentation Section"
  * ^short = "Additional Documentation Section"
  * code = $Loinc_CS#77599-9
  * text MS
  * section ..0
