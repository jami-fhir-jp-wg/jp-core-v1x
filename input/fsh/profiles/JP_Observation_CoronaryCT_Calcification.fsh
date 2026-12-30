// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Observation.fsh
Profile: JP_Observation_CoronaryCT_Calcification
Parent: JP_Observation_CoronaryCT_SegmentFindingItem
Id: jp-observation-coronaryct-calcification
Title: "SEAMAT 冠動脈CT 石灰化 Observation Profile"
Description: "冠動脈セグメント単位の石灰化所見を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_Calcification"
* code from JP_CoronaryCT_CalcificationItemCode_VS (required)
* hasMember 0..0
* value[x] only CodeableConcept
* valueCodeableConcept from JP_CoronaryCT_CalcificationValue_VS (required)
