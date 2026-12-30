// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Observation.fsh
Profile: JP_Observation_CoronaryCT_SegmentFindingItem
Parent: JP_Observation_CoronaryCT_ReportItem
Id: jp-observation-coronaryct-segment-finding-item
Title: "SEAMAT 冠動脈CT セグメント所見 Observation Profile"
Description: "冠動脈セグメント単位の構造化所見項目に共通する制約を定義する基底Observation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_SegmentFindingItem"
* status 1..1
* status = #final
* category[first] 1..1
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code 1..1
* subject 1..1
* value[x] 0..1
* component 0..0
* ^abstract = true
