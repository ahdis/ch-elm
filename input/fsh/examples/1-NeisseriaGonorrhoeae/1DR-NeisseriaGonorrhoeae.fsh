RuleSet: 1DR-NeisseriaGonorrhoeae-Content
* extension[DiagnosticReportCompositionR5].url = $diagnostic-report-composition-r5
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb2e19d"
* status = #final
* code = $loinc#11502-2 "Laboratory report"

Alias: $1DR-NeisseriaGonorrhoeae = urn:uuid:c6c4ae23-cc1b-4f86-b991-2d50bd5d9dc1
Instance: 1DR-NeisseriaGonorrhoeae
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* insert 1DR-NeisseriaGonorrhoeae-Content
* extension[DiagnosticReportCompositionR5].valueReference = Reference($1Comp-NeisseriaGonorrhoeae)
* subject = Reference($Pat-001)
* result = Reference($1Obs-NeisseriaGonorrhoeae)
* performer = Reference($1Org-Labor)
* basedOn = Reference($1SR-Order)
* specimen = Reference($1Spec-Specimen)

Instance: 1DR-NeisseriaGonorrhoeae-Standalone
InstanceOf: ChElmDiagnosticReport
Usage: #example
Title: "1DR - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM DiagnosticReport: Laboratory Report"
* id = "1DR-NeisseriaGonorrhoeae"
* insert 1DR-NeisseriaGonorrhoeae-Content
* extension[DiagnosticReportCompositionR5].valueReference = Reference(1Comp-NeisseriaGonorrhoeae)
* subject = Reference(Pat-001)
* result = Reference(1Obs-NeisseriaGonorrhoeae)
* performer = Reference(1Org-Labor)
* basedOn = Reference(1SR-Order)
* specimen = Reference(1Spec-Specimen)
