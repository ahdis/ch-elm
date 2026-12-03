Instance: 68Doc-CPE-Genotyping-Default
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "68Doc - CPE Genotyping Default"
Description: "Example for a CH ELM Document: CPE Genotyping with leading code, no observation.value, 1 component code"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-8fef3c69d6bd"
* type = #document
* timestamp = "2026-01-17T12:00:00+02:00"
* insert Entry(68Comp-Genotyping-Default)
* insert Entry(68DR-Genotyping-Default)
* insert Entry(68Pat)
* insert Entry(68Obs-Genotyping-Default)
* insert Entry(68Spec-Genotyping-Default)
* insert Entry(68SR-Genotyping-Default)
* insert Entry(1Org-Labor)
* insert Entry(PR-Orderer-Practice)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)

Alias: $68Pat = urn:uuid:217a8c2a-d6d2-43d3-b066-91d857d95a33
Instance: 68Pat
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.family = "Lirena"
* name.given = "Vostarel"
* gender = #female
* birthDate = "1981-02-07"
* telecom.system = #phone
* telecom.value = "077000000"
* address[home].use = #home
* address[home].line = "Staginabet 2"
* address[home].line.extension[streetName].valueString = "Staginabet"
* address[home].line.extension[houseNumber].valueString = "2"
* address[home].postalCode = "1227"
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Alias: $68Comp-Genotyping-Default = urn:uuid:520014f4-6823-4c53-a9d2-70e50c06e7d4
Instance: 68Comp-Genotyping-Default
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-8fef3c69d6bd"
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
* section.entry = Reference($68Obs-Genotyping-Default)

Alias: $68DR-Genotyping-Default = urn:uuid:fee75b13-cf63-458f-84c1-6ced5a9aeb5e
Instance: 68DR-Genotyping-Default
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($68Comp-Genotyping-Default)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-8fef3c69d6bd"
* basedOn = Reference($68SR-Genotyping-Default)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($68Pat)
* performer = Reference($1Org-Labor)
* specimen = Reference($68Spec-Genotyping-Default)
* result = Reference($68Obs-Genotyping-Default)

Alias: $68SR-Genotyping-Default = urn:uuid:0610698b-f809-4a95-acb8-262446eb5006
Instance: 68SR-Genotyping-Default
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "36500923675"
* status = #completed
* intent = #order
* code = $sct#737528008 "Carbapenemase-producing Escherichia coli (organism)"
* subject = Reference($68Pat)
* requester = Reference($PR-Orderer-Practice)
* specimen = Reference($68Spec-Genotyping-Default)

Alias: $68Spec-Genotyping-Default = urn:uuid:9569f9bb-8d6d-4f66-8d0a-c8ebb7353936
Instance: 68Spec-Genotyping-Default
InstanceOf: ChElmSpecimen
Usage: #inline
* type = $sct#258527002 "Anal swab (specimen)"
* subject = Reference($68Pat)
* collection.collectedDateTime = "2026-01-15T14:20:00+02:00"

Alias: $68Obs-Genotyping-Default = urn:uuid:d6a6e3db-8e6c-46de-ae62-5545f41e525c
Instance: 68Obs-Genotyping-Default
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $sct#737528008 "Carbapenemase-producing Escherichia coli (organism)"
* subject = Reference($68Pat)
* effectiveDateTime = "2026-01-17T14:20:00+02:00"
* performer = Reference($1Org-Labor)
* specimen = Reference($68Spec-Genotyping-Default)

* component[0].code = $loinc#85827-4 "Carbapenem resistance bla OXA-48-like gene [Presence] by Molecular method"
* component[=].dataAbsentReason = $data-absent-reason-cs#not-applicable
* component[=].interpretation = $v3-ObservationInterpretation#POS "Positive"