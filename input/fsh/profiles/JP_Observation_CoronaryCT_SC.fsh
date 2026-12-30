// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Observation.fsh
Profile: JP_Observation_CoronaryCT_SC
Parent: JP_Observation_CoronaryCT_SegmentFindingItem
Id: jp-observation-coronaryct-sc
Title: "SEAMAT 冠動脈CT SC Observation Profile"
Description: "冠動脈セグメント単位のSC所見を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_SC"
* code from JP_CoronaryCT_SCItemCode_VS (required)
* hasMember 0..0
* value[x] only CodeableConcept
* valueCodeableConcept from JP_CoronaryCT_SegmentFindingPresence_VS (required)
