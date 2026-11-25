ValueSet: JP_FamilyMember_VS
Id: jp-familymember-vs
Title: "JP Core FamilyMember ValueSet"
Description: "HL7 FamilyMember ValueSetに日本語Supplementを適用する。"

* ^url = $JP_FamilyMember_VS
* ^status = #active
* ^experimental = false
* ^date = "2026-11-23"

* include codes from system http://terminology.hl7.org/CodeSystem/v3-RoleCode and valueset http://terminology.hl7.org/ValueSet/v3-FamilyMember

* ^extension[+].url = "http://hl7.org/fhir/StructureDefinition/valueset-supplement"
* ^extension[=].valueCanonical = "http://jpfhir.jp/fhir/core/CodeSystem/JP_V3RoleCode_CS"
