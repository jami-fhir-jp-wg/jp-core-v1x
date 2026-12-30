// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Observation.fsh
Profile: JP_Observation_CoronaryCT_Graft
Parent: JP_Observation_CoronaryCT_SegmentFindingItem
Id: jp-observation-coronaryct-graft
Title: "SEAMAT 冠動脈CT Graft Observation Profile"
Description: "冠動脈セグメントに関連するGraft所見を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_Graft"
* code from JP_CoronaryCT_GraftItemCode_VS (required)
* hasMember 0..0
* value[x] only CodeableConcept
* valueCodeableConcept from JP_CoronaryCT_GraftValue_VS (required)
