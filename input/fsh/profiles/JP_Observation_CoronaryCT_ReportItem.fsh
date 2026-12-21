// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Observation.fsh
Profile: JP_Observation_CoronaryCT_ReportItem
Parent: JP_Observation_Common
Id: jp-observation-coronaryct-report-item
Title: "SEAMAT 冠動脈CT Report Item Observation Profile"
Description: "SEAMAT冠動脈CTレポートの構造化項目に共通する制約を定義する基底Observation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_ReportItem"
* status 1..1
* status = #final
* category[first] 1..1
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code 1..1
* subject 1..1
* value[x] 0..1
* obeys jp-coronaryct-obs-1
* component 0..0
* effective[x] MS
* performer MS
* ^abstract = true
