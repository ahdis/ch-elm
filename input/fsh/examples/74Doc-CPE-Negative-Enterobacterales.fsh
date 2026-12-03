Instance: 74Doc-CPE-Negative-Enterobacterales
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "74Doc - CPE Negative Enterobacterales"
Description: "Example for a CH ELM Document: negative CPE result with the leading code 51281000087103 in a Microbiology studies section"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3c7e2a10-5b8d-4f6e-9a74-000000000074"
* type = #document
* timestamp = "2026-01-17T12:00:00+02:00"
* insert Entry(74Comp-Negative-Enterobacterales)
* insert Entry(74DR-Negative-Enterobacterales)
* insert Entry(74Pat)
* insert Entry(74Obs-Negative-Enterobacterales)
* insert Entry(74Spec-Negative-Enterobacterales)
* insert Entry(74SR-Negative-Enterobacterales)
* insert Entry(1Org-Labor)
* insert Entry(PR-Orderer-Practice)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)

Alias: $74Pat = urn:uuid:bff5ff39-38a4-44ba-b511-41e46b202eda
Instance: 74Pat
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

Alias: $74Comp-Negative-Enterobacterales = urn:uuid:b24ecab1-035e-4872-9621-7dde6ab945f0
Instance: 74Comp-Negative-Enterobacterales
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3c7e2a10-5b8d-4f6e-9a74-000000000074"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference($74Pat)
* date = "2026-01-17T12:00:00+02:00"
* author = Reference($1Org-Labor)
* title = "Laborbericht vom 17.1.2026"
* section.title = "Analyseergebnisse CPE"
* section.code = $loinc#18725-2 "Microbiology studies (set)"
* section.entry = Reference($74Obs-Negative-Enterobacterales)

Alias: $74DR-Negative-Enterobacterales = urn:uuid:aa372bdb-7897-4a4d-b74e-8c97442b9e64
Instance: 74DR-Negative-Enterobacterales
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($74Comp-Negative-Enterobacterales)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3c7e2a10-5b8d-4f6e-9a74-000000000074"
* basedOn = Reference($74SR-Negative-Enterobacterales)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($74Pat)
* performer = Reference($1Org-Labor)
* specimen = Reference($74Spec-Negative-Enterobacterales)
* result = Reference($74Obs-Negative-Enterobacterales)

Alias: $74SR-Negative-Enterobacterales = urn:uuid:fa48f9a3-6abc-4d67-9900-5ade4c1d0489
Instance: 74SR-Negative-Enterobacterales
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "36500923675"
* status = #completed
* intent = #order
* code = $sct#51281000087103 "Carbapenemase-producing Enterobacterales"
* subject = Reference($74Pat)
* requester = Reference($PR-Orderer-Practice)
* specimen = Reference($74Spec-Negative-Enterobacterales)

Alias: $74Spec-Negative-Enterobacterales = urn:uuid:a66595c0-f795-4f67-9d49-7fb57e45d977
Instance: 74Spec-Negative-Enterobacterales
InstanceOf: ChElmSpecimen
Usage: #inline
* type = $sct#258527002 "Anal swab (specimen)"
* subject = Reference($74Pat)
* collection.collectedDateTime = "2026-01-15T14:20:00+02:00"

Alias: $74Obs-Negative-Enterobacterales = urn:uuid:25e12fda-849b-43e8-aef2-a7cc56255b91
Instance: 74Obs-Negative-Enterobacterales
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $sct#51281000087103 "Carbapenemase-producing Enterobacterales"
* subject = Reference($74Pat)
* effectiveDateTime = "2026-01-17T14:20:00+02:00"
* performer = Reference($1Org-Labor)
* specimen = Reference($74Spec-Negative-Enterobacterales)

* valueCodeableConcept = $sct#260385009 "Negative"
* interpretation = $v3-ObservationInterpretation#NEG "Negative"
