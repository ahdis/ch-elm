Instance: 69Doc-CPE-Genotyping-TwoComponents
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "69Doc - CPE Genotyping with Observation Value"
Description: "Example for a CH ELM Document: CPE Genotyping with leading code, 2 component codes"
* insert TestData
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-9fef3c69d6bd"
* type = #document
* timestamp = "2026-01-17T12:00:00+02:00"
* insert Entry(69Comp-Genotyping-TwoComponents)
* insert Entry(69DR-Genotyping-TwoComponents)
* insert Entry(68Pat)
* insert Entry(69Obs-Genotyping-TwoComponents)
* insert Entry(69Spec-Genotyping-TwoComponents)
* insert Entry(69SR-Genotyping-TwoComponents)
* insert Entry(1Org-Labor)
* insert Entry(PR-Orderer-Practice)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)

Alias: $69Comp-Genotyping-TwoComponents = urn:uuid:3d8469f3-f1d3-4c20-b051-da9ed03a3423
Instance: 69Comp-Genotyping-TwoComponents
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-9fef3c69d6bd"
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
* section.entry = Reference($69Obs-Genotyping-TwoComponents)

Alias: $69DR-Genotyping-TwoComponents = urn:uuid:c8f2befb-b6de-4c46-8282-51af1c432fd7
Instance: 69DR-Genotyping-TwoComponents
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($69Comp-Genotyping-TwoComponents)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-9fef3c69d6bd"
* basedOn = Reference($69SR-Genotyping-TwoComponents)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($68Pat)
* performer = Reference($1Org-Labor)
* specimen = Reference($69Spec-Genotyping-TwoComponents)
* result = Reference($69Obs-Genotyping-TwoComponents)

Alias: $69SR-Genotyping-TwoComponents = urn:uuid:f4b15a72-789a-4f6e-a5ed-1284b4c447d9
Instance: 69SR-Genotyping-TwoComponents
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "36500923675"
* status = #completed
* intent = #order
* code = $sct#737528008 "Carbapenemase-producing Escherichia coli (organism)"
* subject = Reference($68Pat)
* requester = Reference($PR-Orderer-Practice)
* specimen = Reference($69Spec-Genotyping-TwoComponents)

Alias: $69Spec-Genotyping-TwoComponents = urn:uuid:8659a284-1ab4-4998-8aef-618e2776bef5
Instance: 69Spec-Genotyping-TwoComponents
InstanceOf: ChElmSpecimen
Usage: #inline
* type = $sct#258527002 "Anal swab (specimen)"
* subject = Reference($68Pat)
* collection.collectedDateTime = "2026-01-15T14:20:00+02:00"

Alias: $69Obs-Genotyping-TwoComponents = urn:uuid:6dfb3685-4c87-429f-aa75-2e72173ed4af
Instance: 69Obs-Genotyping-TwoComponents
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $sct#737528008 "Carbapenemase-producing Escherichia coli (organism)"
* subject = Reference($68Pat)
* effectiveDateTime = "2026-01-17T14:20:00+02:00"
* performer = Reference($1Org-Labor)
* specimen = Reference($69Spec-Genotyping-TwoComponents)

* component[0].code = $loinc#85827-4 "Carbapenem resistance bla OXA-48-like gene [Presence] by Molecular method"
* component[=].dataAbsentReason = $data-absent-reason-cs#not-applicable
* component[=].interpretation = $v3-ObservationInterpretation#POS "Positive"

* component[+].code = $loinc#85501-5 "Carbapenem resistance blaVIM gene [Presence] by Molecular method"
* component[=].dataAbsentReason = $data-absent-reason-cs#not-applicable
* component[=].interpretation = $v3-ObservationInterpretation#POS "Positive"
