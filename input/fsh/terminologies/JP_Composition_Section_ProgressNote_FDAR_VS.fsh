ValueSet: JP_Composition_Section_ProgressNote_FDAR_VS
Id: jp-composition-section-progressnote-fdar-vs
Title: "JP Core Composition Section ProgressNote FDAR ValueSet"
Description: "FDAR形式のsection.codeを示す値セット"
* ^url = $JP_Composition_Section_ProgressNote_FDAR_VS
* ^status = #active
* ^experimental = false
* ^date = "2026-11-01"
* ^copyright = "Copyright JED-Project、JAHIS、日本医療情報学会FHIR国内実装基盤研究会  
This material contains content from LOINC (http://loinc.org). LOINC is copyright © 1995+, Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. LOINC® is a registered United States trademark of Regenstrief Institute, Inc"
// =================================================
// LOINC
// =================================================
* include codes from system $JP_Composition_Section_ProgressNote_FDAR_CS

* $Loinc_CS#77599-9 "Additional Documentation Section"
* $Loinc_CS#77599-9 ^designation[0].language = #ja
* $Loinc_CS#77599-9 ^designation[0].value = "Additional Documentation Section"