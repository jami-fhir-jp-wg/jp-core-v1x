// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_PoorImageQualityCause
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-poor-image-quality-cause
Title: "SEAMAT 冠動脈CT 画像の質（不良原因）Observation"
Description: "冠動脈CT画像の質が不良となる原因を表現するObservation Profileである。複数選択は複数のObservationとして表現する。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_PoorImageQualityCause"
* code = $SEAMAT_CCTLOCAL#CCT-25010-0 "画像の質(不良原因)"
* value[x] only CodeableConcept
* valueCodeableConcept from JP_CoronaryCT_PoorImageQualityCauseValue_VS (required)
