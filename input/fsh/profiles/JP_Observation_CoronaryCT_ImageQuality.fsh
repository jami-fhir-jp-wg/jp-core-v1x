// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_ImageQuality
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-image-quality
Title: "SEAMAT 冠動脈CT 画像の質 Observation"
Description: "冠動脈CT検査の画像の質を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_ImageQuality"
* code = $SEAMAT_CCTLOCAL#CCT-25009-0 "画像の質"
* value[x] only CodeableConcept
* valueCodeableConcept from JP_CoronaryCT_ImageQualityValue_VS (required)
