// Imported from SEAMAT standalone IG 4b7cc42: Profile-DiagnosticReport.fsh
Profile: JP_DiagnosticReport_Radiology_CoronaryCT
Parent: JP_DiagnosticReport_Radiology
Id: jp-diagnosticreport-radiology-coronaryct
Title: "SEAMAT 冠動脈CT DiagnosticReport Profile"
Description: "SEAMAT仕様に基づく構造化冠動脈CTレポートを表現するDiagnosticReport Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_DiagnosticReport_Radiology_CoronaryCT"
* status 1..1
* code 1..1
* category[second] 1..1
* category[second].coding 1..1
* category[second].coding.code 1..1
* category[second].coding.code = #CT (exactly)
* subject 1..1
* result 1..*
* result only Reference(JP_Observation_CoronaryCT_ReportItem)
* obeys jp-coronaryct-dr-seg-1 and jp-coronaryct-dr-seg-2 and jp-coronaryct-dr-seg-3 and jp-coronaryct-dr-seg-4
* obeys jp-coronaryct-dr-dominance-1 and jp-coronaryct-dr-dominance-2 and jp-coronaryct-dr-dominance-3
