Instance: 66Doc-HivRecency
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "66Doc - HIV Recency"
Description: "Example document for HIV Recency"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-8c683c69d6bd"
* type = #document
* timestamp = "2025-03-17T12:00:00+02:00"
* insert Entry(66Comp-HivRecency)
* insert Entry(66DR-HivRecency)
* insert Entry(66Pat)
* insert Entry(66Obs-HivRecency)
* insert Entry(66Spec-HivRecency)
* insert Entry(66SR-HivRecency)
* insert Entry(1Org-Labor)
* insert Entry(PR-Orderer-Practice)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)

Alias: $66Pat = urn:uuid:64ab24ae-6919-4393-9614-e476421cb240
Instance: 66Pat
InstanceOf: ChElmPatientHIV
Usage: #inline
* identifier.system = "urn:oid:2.16.756.5.32"
* identifier.value = "7561234567897"
* name.extension[hivcode].url = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-ext-hiv-code"
* name.extension[hivcode].valueString = "H5"
* name.family.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.family.extension[dataabsentreason].valueCode = #masked
* name.given.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.given.extension[dataabsentreason].valueCode = #masked
* gender = #female
* birthDate = "1981-02-07"
* address.use = #home
* address.city = "Carouge"
* address.state = "GE"
* address.postalCode = "1227"
* address.country = "CH"
* address.country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Alias: $66Comp-HivRecency = urn:uuid:bc059835-3a4d-4982-9bd9-c0e5ab1181a7
Instance: 66Comp-HivRecency
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-8c683c69d6bd"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference($66Pat)
* date = "2025-03-17T12:00:00+02:00"
* author = Reference($1Org-Labor)
* title = "Laborbericht vom 17.03.2025"
* section[lab-sero].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-sero].code = $loinc#18727-8 "Serology studies (set)"
* section[lab-sero].entry = Reference($66Obs-HivRecency)

Alias: $66DR-HivRecency = urn:uuid:edea8770-a2f5-4132-90ba-3395b306e34d
Instance: 66DR-HivRecency
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($66Comp-HivRecency)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b9a8b9ee-9157-44af-b46e-8c683c69d6bd"
* basedOn = Reference($66SR-HivRecency)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($66Pat)
* performer = Reference($1Org-Labor)
* specimen = Reference($66Spec-HivRecency)
* result = Reference($66Obs-HivRecency)

Alias: $66SR-HivRecency = urn:uuid:926a300d-4095-48e0-b829-587752ce286c
Instance: 66SR-HivRecency
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "36500923675"
* status = #completed
* intent = #order
* code = $loinc#77685-6 "HIV 1 and 2 IgG Ab [Identifier] in Serum or Plasma by Immunoblot"
* subject = Reference($66Pat)
* requester = Reference($PR-Orderer-Practice)
* specimen = Reference($66Spec-HivRecency)

Alias: $66Spec-HivRecency = urn:uuid:73eb6963-a3c8-48c6-b937-3939a9a09005
Instance: 66Spec-HivRecency
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($66Pat)
* collection.collectedDateTime = "2025-03-15T14:20:00+02:00"

Alias: $66Obs-HivRecency = urn:uuid:d4374703-81c5-47d1-b69c-99c77cea8203
Instance: 66Obs-HivRecency
InstanceOf: ChLabObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#77685-6 "HIV 1 and 2 IgG Ab [Identifier] in Serum or Plasma by Immunoblot"
* subject = Reference($66Pat)
* effectiveDateTime = "2025-03-15T14:20:00+02:00"
* performer = Reference($1Org-Labor)
* specimen = Reference($66Spec-HivRecency)

* component[0].code = $sct#118040000 "Measurement of Human immunodeficiency virus 1 glycoprotein 120 antibody (procedure)"
* component[=].valueQuantity.value = 1 
* component[=].valueQuantity.unit = #[arb'U] 
* component[=].valueQuantity.system = "http://unitsofmeasure.org"
* component[=].valueQuantity.code = #[arb'U]

* component[+].code = $sct#118044009 "Measurement of Human immunodeficiency virus 1 glycoprotein 41 antibody (procedure)"
* component[=].valueQuantity.value = 0.5 
* component[=].valueQuantity.unit = #[arb'U] 
* component[=].valueQuantity.system = "http://unitsofmeasure.org"
* component[=].valueQuantity.code = #[arb'U]

* component[+].code = $sct#118052007 "Measurement of Human immunodeficiency virus 1 protein 31 antibody (procedure)"
* component[=].valueQuantity.value = 0
* component[=].valueQuantity.unit = #[arb'U] 
* component[=].valueQuantity.system = "http://unitsofmeasure.org"
* component[=].valueQuantity.code = #[arb'U]

* component[+].code = $sct#117749009 "Measurement of Human immunodeficiency virus 1 protein 24 antibody (procedure)"
* component[=].valueQuantity.value = 2
* component[=].valueQuantity.unit = #[arb'U] 
* component[=].valueQuantity.system = "http://unitsofmeasure.org"
* component[=].valueQuantity.code = #[arb'U]

* component[+].code = $sct#118047002 "Measurement of Human immunodeficiency virus 1 protein 17 antibody (procedure)"
* component[=].valueQuantity.value = 3
* component[=].valueQuantity.unit = #[arb'U] 
* component[=].valueQuantity.system = "http://unitsofmeasure.org"
* component[=].valueQuantity.code = #[arb'U]

* component[+].code = $sct#118062000 "Measurement of Human immunodeficiency virus 2 glycoprotein 105 antibody (procedure)"
* component[=].valueQuantity.value = 0
* component[=].valueQuantity.unit = #[arb'U] 
* component[=].valueQuantity.system = "http://unitsofmeasure.org"
* component[=].valueQuantity.code = #[arb'U]

* component[+].code = $sct#118067006 "Measurement of Human immunodeficiency virus 2 glycoprotein 36 antibody (procedure)"
* component[=].valueQuantity.value = 4
* component[=].valueQuantity.unit = #[arb'U] 
* component[=].valueQuantity.system = "http://unitsofmeasure.org"
* component[=].valueQuantity.code = #[arb'U]