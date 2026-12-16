Instance: 70Doc-CPE-Genotyping-TwoComponentsFreetext
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "70Doc - CPE Genotyping Freetext"
Description: "Example for a CH ELM Document: CPE Genotyping with leading code, 1 coded component and 1 generic component code with freetext valueString"
* insert TestData
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-afef3c69d6bd"
* type = #document
* timestamp = "2026-01-17T12:00:00+02:00"
* insert Entry(70Comp-Genotyping-Freetext)
* insert Entry(70DR-Genotyping-Freetext)
* insert Entry(68Pat)
* insert Entry(70Obs-Genotyping-Freetext)
* insert Entry(70Spec-Genotyping-Freetext)
* insert Entry(70SR-Genotyping-Freetext)
* insert Entry(1Org-Labor)
* insert Entry(PR-Orderer-Practice)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)

Alias: $70Comp-Genotyping-Freetext = urn:uuid:affcb40b-33dc-494a-8584-e5c7289461d5
Instance: 70Comp-Genotyping-Freetext
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-afef3c69d6bd"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference($68Pat)
* date = "2026-01-17T12:00:00+02:00"
* author = Reference($1Org-Labor)
* title = "Laborbericht vom 17.1.2026"
* section.title = "Analyseergebnisse der CPE Resistenzbestimmung"
* section.code = $sct#726528006 "Genotyping (qualifier value)"
* section.entry = Reference($70Obs-Genotyping-Freetext)

Alias: $70DR-Genotyping-Freetext = urn:uuid:0451f733-cbf8-4f4a-ab80-da5980e80144
Instance: 70DR-Genotyping-Freetext
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($70Comp-Genotyping-Freetext)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-afef3c69d6bd"
* basedOn = Reference($70SR-Genotyping-Freetext)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($68Pat)
* performer = Reference($1Org-Labor)
* specimen = Reference($70Spec-Genotyping-Freetext)
* result = Reference($70Obs-Genotyping-Freetext)

Alias: $70SR-Genotyping-Freetext = urn:uuid:c5982239-30d0-4d9d-b288-c3287e1a107b
Instance: 70SR-Genotyping-Freetext
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "36500923675"
* status = #completed
* intent = #order
* code = $sct#737528008 "Carbapenemase-producing Escherichia coli (organism)"
* subject = Reference($68Pat)
* requester = Reference($PR-Orderer-Practice)
* specimen = Reference($70Spec-Genotyping-Freetext)

Alias: $70Spec-Genotyping-Freetext = urn:uuid:26188060-e4ac-4f51-b03c-a8f151226065
Instance: 70Spec-Genotyping-Freetext
InstanceOf: ChElmSpecimen
Usage: #inline
* type = $sct#258527002 "Anal swab (specimen)"
* subject = Reference($68Pat)
* collection.collectedDateTime = "2026-01-15T14:20:00+02:00"

Alias: $70Obs-Genotyping-Freetext = urn:uuid:5f886c73-76ee-444a-9cc5-5a8504a9b760
Instance: 70Obs-Genotyping-Freetext
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $sct#737528008 "Carbapenemase-producing Escherichia coli (organism)"
* subject = Reference($68Pat)
* effectiveDateTime = "2026-01-17T14:20:00+02:00"
* performer = Reference($1Org-Labor)
* specimen = Reference($70Spec-Genotyping-Freetext)

* component[0].code = $loinc#85827-4 "Carbapenem resistance bla OXA-48-like gene [Presence] by Molecular method"
* component[=].dataAbsentReason = $data-absent-reason-cs#not-applicable
* component[=].interpretation = $v3-ObservationInterpretation#POS "Positive"

* component[+].code = $loinc#LP113695-3 "Carbapenem resistance genes"
* component[=].valueString = "KPC-19"
* component[=].interpretation = $v3-ObservationInterpretation#POS "Positive"
