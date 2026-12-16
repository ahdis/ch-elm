Instance: 61Doc-Tb-Susceptibility
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "61Doc - Tuberculosis Susceptibility"
Description: "Example document for reporting microbial susceptibility panels (antibiograms)"
* insert TestData
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2821b775-16f8-4910-bba8-1b7d99627f3e"
* type = #document
* timestamp = "2024-09-10T12:00:00+02:00"
* insert Entry(61Comp-Susceptibility)
* insert Entry(61DR-Susceptibility)
* insert Entry(Pat-003)
* insert Entry(61Obs-Susceptibility)
* insert Entry(61Spec-Susceptibility)
* insert Entry(61SR-Susceptibility)
* insert Entry(1Org-Labor)
* insert Entry(PR-Orderer-Practice)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)

Alias: $61Comp-Susceptibility = urn:uuid:41ce0a71-7bb5-4547-99e6-56c5c30941eb
Instance: 61Comp-Susceptibility
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2821b775-16f8-4910-bba8-1b7d99627f3e"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-003)
* date = "2024-09-10T12:00:00+02:00"
* author = Reference($1Org-Labor)
* title = "Laborbericht vom 10.09.2024"
* section[lab-mst].title = "Resistenztestung"
* section[lab-mst].code = $loinc#18769-0 "Microbial susceptibility tests Set"
* section[lab-mst].entry = Reference($61Obs-Susceptibility)

Alias: $61DR-Susceptibility = urn:uuid:befaa18b-eeed-4857-a61e-7e291fe0e11d
Instance: 61DR-Susceptibility
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($61Comp-Susceptibility)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2821b775-16f8-4910-bba8-1b7d99627f3e"
* basedOn = Reference($61SR-Susceptibility)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-003)
* performer = Reference($1Org-Labor)
* specimen = Reference($61Spec-Susceptibility)
* result = Reference($61Obs-Susceptibility)

Alias: $61SR-Susceptibility = urn:uuid:efb7498c-8d6b-4509-88b5-edaa0f7bb285
Instance: 61SR-Susceptibility
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#29579-0 "Mycobacterial susceptibility panel by Method for Slow-growing mycobacteria"
* subject = Reference($Pat-003)
* requester = Reference($PR-Orderer-Practice)
* specimen = Reference($61Spec-Susceptibility)

Alias: $61Spec-Susceptibility = urn:uuid:d6688b8d-fe1c-4e47-bab6-4f6022184386
Instance: 61Spec-Susceptibility
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-003)
* collection.collectedDateTime = "2024-09-08"

Alias: $61Obs-Susceptibility = urn:uuid:2cb6a2df-4d27-4fde-b27c-0594f380a604
Instance: 61Obs-Susceptibility
InstanceOf: ChElmObservationResultsLaboratorySusceptibilityStrict
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#29579-0 "Mycobacterial susceptibility panel by Method for Slow-growing mycobacteria"
* subject = Reference($Pat-003)
* effectiveDateTime = "2024-09-10T14:20:00+02:00"
* performer = Reference($1Org-Labor)
* specimen = Reference($61Spec-Susceptibility)

* component[0].code = $loinc#18934-0 "Isoniazid [Susceptibility]"
* component[=].valueQuantity = 0.4 'mg/L' "mg/L"
* component[=].interpretation = $v3-ObservationInterpretation#S "Susceptible" 

* component[+].code = $loinc#18974-6 "rifAMPin [Susceptibility]"
* component[=].valueQuantity = 0.1 'mg/L' "mg/L"
* component[=].interpretation = $v3-ObservationInterpretation#R "Resistant"
