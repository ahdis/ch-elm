RuleSet: 1bDR-NeisseriaGonorrhoeae-Content
* extension[DiagnosticReportCompositionR5].url = $diagnostic-report-composition-r5
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291df32e177"
* status = #final
* code = $loinc#11502-2 "Laboratory report"

Alias: $1bDR-NeisseriaGonorrhoeae = urn:uuid:ecf5a96b-a1ec-4378-9f36-b21e29ba3c0f
Instance: 1bDR-NeisseriaGonorrhoeae
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* insert 1bDR-NeisseriaGonorrhoeae-Content
* extension[DiagnosticReportCompositionR5].valueReference = Reference($1bComp-NeisseriaGonorrhoeae)
* subject = Reference($Pat-001)
* result = Reference($1bObs-NeisseriaGonorrhoeae)
* performer = Reference($1bOrg-Labor)
* basedOn = Reference($1bSR-Order)
* specimen = Reference($1bSpec-Specimen)

Instance: 1bDR-NeisseriaGonorrhoeae-Standalone
InstanceOf: ChElmDiagnosticReport
Usage: #example
Title: "1bDR - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM DiagnosticReport: Laboratory Report"
* id = "1bDR-NeisseriaGonorrhoeae"
* insert 1bDR-NeisseriaGonorrhoeae-Content
* extension[DiagnosticReportCompositionR5].valueReference = Reference(1bComp-NeisseriaGonorrhoeae)
* subject = Reference(Pat-001)
* result = Reference(1bObs-NeisseriaGonorrhoeae)
* performer = Reference(1bOrg-Labor)
* basedOn = Reference(1bSR-Order)
* specimen = Reference(1bSpec-Specimen)
