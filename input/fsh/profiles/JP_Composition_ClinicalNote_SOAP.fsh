// ==============================
//   Profile 定義
// ==============================
Profile: JP_Composition_ClinicalNote_SOAP
Parent: JP_Composition_ClinicalNote_Common
Id: jp-composition-clinicalnote-soap
Title: "JP Core Composition ClinicalNote SOAP Profile"
Description: "このプロファイルは、Compositionリソースに対して、SOAP形式の経過記録等に関する情報を送受信するための制約と拡張を定めたものである。"
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Composition_ClinicalNote_SOAP"
* ^status = #active
* ^date = "2026-11-01"
* . ^short = "SOAP形式の経過記録等に関する詳細な情報"
* . ^definition = "SOAP形式の経過記録等に関する詳細な情報"

* type MS
* type ^short = "記録の種別"
* type ^definition = "記録の種別を表すコード。"
* type from $JP_Composition_Type_ClinicalNote_SOAP_VS (preferred)
* type.coding.system 1..
* type.coding.code 1.. 

* section ^slicing.discriminator.type = #value
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section contains
    problems 0..* MS and
    subjective 0..* MS and
    objective 0..* MS and
    assessment 0..* MS and
    plan 0..* MS and
    additional 0..* MS

// Problems Section
* section[problems]
  * ^label = "Problems Section"
  * ^short = "Problems Section"
  * code = $Loinc_CS#11450-4
  * entry only Reference(JP_Condition)
    * display MS
  * section ..0

// Subjective Section
* section[subjective]
  * ^label = "Subjective Section"
  * ^short = "Subjective Section"
  * code = $Loinc_CS#61150-9
  * text MS
  * section ..0

// Objective Section
* section[objective]
  * ^label = "Objective Section"
  * ^short = "Objective Section"
  * code = $Loinc_CS#61149-1
  * text MS
  * section ..0

// Assesment Section
* section[assessment]
  * ^label = "Assessment Section"
  * ^short = "Assessment Section"
  * code = $Loinc_CS#51848-0
  * text MS
  * section ..0

// Plan Section
* section[plan]
  * ^label = "Plan Section"
  * ^short = "Plan Section"
  * code = $Loinc_CS#18776-5
  * text MS
  * section ..0

// Additional Documentation Section
* section[additional]
  * ^label = "Additional Documentation Section"
  * ^short = "Additional Documentation Section"
  * code = $Loinc_CS#77599-9
  * text MS
  * section ..0
