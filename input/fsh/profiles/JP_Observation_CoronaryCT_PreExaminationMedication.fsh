// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_PreExaminationMedication
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-pre-examination-medication
Title: "SEAMAT 冠動脈CT 検査前投薬 Observation"
Description: "冠動脈CT検査前に使用した投薬を表現するObservation Profileである。複数選択は複数のObservationとして表現する。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_PreExaminationMedication"
* code = $SEAMAT_CCTLOCAL#CCT-25006-0 "検査前投薬"
* value[x] only CodeableConcept
* valueCodeableConcept from JP_CoronaryCT_PreExaminationMedicationValue_VS (required)
