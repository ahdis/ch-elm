RuleSet: 1cDR-NeisseriaGonorrhoeae-Content
* extension[DiagnosticReportCompositionR5].url = $diagnostic-report-composition-r5
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:fa3f51bb-22ac-4cba-9e25-482a3bccb00b"
* status = #final
* code = $loinc#11502-2 "Laboratory report"

Alias: $1cDR-NeisseriaGonorrhoeae = urn:uuid:6a69cc1b-0584-4909-932e-8e18b5fd3bd0
Instance: 1cDR-NeisseriaGonorrhoeae
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* insert 1cDR-NeisseriaGonorrhoeae-Content
* extension[DiagnosticReportCompositionR5].valueReference = Reference($1cComp-NeisseriaGonorrhoeae)
* subject = Reference($Pat-001)
* result = Reference($1Obs-NeisseriaGonorrhoeae)
* performer = Reference($1Org-Labor)
* basedOn = Reference($1cSR-Order)
* specimen = Reference($1Spec-Specimen)

Instance: 1cDR-NeisseriaGonorrhoeae-Standalone
InstanceOf: ChElmDiagnosticReport
Usage: #example
Title: "1cDR - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM DiagnosticReport: Laboratory Report"
* id = "1cDR-NeisseriaGonorrhoeae"
* insert 1cDR-NeisseriaGonorrhoeae-Content
* extension[DiagnosticReportCompositionR5].valueReference = Reference(1cComp-NeisseriaGonorrhoeae)
* subject = Reference(Pat-001)
* result = Reference(1Obs-NeisseriaGonorrhoeae)
* performer = Reference(1Org-Labor)
* basedOn = Reference(1cSR-Order)
* specimen = Reference(1Spec-Specimen)
