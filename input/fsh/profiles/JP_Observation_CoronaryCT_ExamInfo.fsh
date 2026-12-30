// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Observation.fsh
Profile: JP_Observation_CoronaryCT_ExamInfo
Parent: JP_Observation_CoronaryCT_ReportItem
Id: jp-observation-coronaryct-exam-info
Title: "SEAMAT 冠動脈CT 検査情報 Observation Profile"
Description: "SEAMAT冠動脈CTレポートの検査情報項目に共通する制約を定義する基底Observation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_ExamInfo"
* code from JP_CoronaryCT_ExamInfoItemCode_VS (required)
* ^abstract = true
