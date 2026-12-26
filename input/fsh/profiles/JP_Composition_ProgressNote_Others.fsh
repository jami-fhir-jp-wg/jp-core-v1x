// ==============================
//   Profile 定義
// ==============================
Profile: JP_Composition_ProgressNote_Others
Parent: JP_Composition_ProgressNote_Common
Id: jp-composition-progressnote-others
Title: "JP Core Composition ProgressNote Others Profile"
Description: "このプロファイルは、Compositionリソースに対して、SOAP,FDAR以外のその他の形式の診療記録に関する情報を送受信するための制約と拡張を定めたものである。"
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Composition_ProgressNote_Others"
* ^status = #active
* ^date = "2026-12-18"
* . ^short = "その他の形式の診療記録に関する詳細な情報"
* . ^definition = "SOAP,FDAR以外のその他の形式の診療記録に関する詳細な情報"

* type MS
* type ^short = "記録の種別"
* type ^definition = "記録の種別を表すコード。"
* type.coding.system 1..
* type.coding.code 1.. 
