RuleSet: 5Doc-TreponemaPallidum-Content
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb234fe"
* type = #document
* timestamp = "2023-09-15T11:00:00+02:00"
* insert Entry(5Comp-TreponemaPallidum)
* insert Entry(5DR-TreponemaPallidum)
* insert Entry(Pat-001)
* insert Entry(5Obs-TreponemaPallidum)
* insert Entry(5Spec-Specimen)
* insert Entry(5SR-Order)
* insert Entry(1Org-Labor)
* insert Entry(1PR-KsAbc)
* insert Entry(1Pract-KsAbc)
* insert Entry(1Org-KsAbc)

Instance: 5Doc-TreponemaPallidum
InstanceOf: ChElmDocumentStrict
Usage: #inline
* insert 5Doc-TreponemaPallidum-Content

Instance: 5Doc-TreponemaPallidum-Standalone
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "5Doc - Treponema pallidum"
Description: "Example for a CH ELM Document: Laboratory Report (SNOMED CT as leading code)"
* id = "5Doc-TreponemaPallidum"
* insert TestData
* insert 5Doc-TreponemaPallidum-Content

Alias: $5Comp-TreponemaPallidum = urn:uuid:379a46c4-7bf7-4c00-ab65-bd262ec47c48
Instance: 5Comp-TreponemaPallidum
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb234fe"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-001)
* date = "2023-09-15T11:00:00+02:00"
* author = Reference($1Org-Labor)
* title = "Laborbericht vom 15.09.2023"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($5Obs-TreponemaPallidum)

Alias: $5DR-TreponemaPallidum = urn:uuid:16763c65-b34c-466b-8daa-aee727b34550
Instance: 5DR-TreponemaPallidum
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($5Comp-TreponemaPallidum)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb234fe"
* basedOn = Reference($5SR-Order)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-001)
* performer = Reference($1Org-Labor)
* specimen = Reference($5Spec-Specimen)
* result = Reference($5Obs-TreponemaPallidum)

Alias: $5Obs-TreponemaPallidum = urn:uuid:e0aa1aba-4ed7-41b6-9000-72e07ce6ed75
Instance: 5Obs-TreponemaPallidum
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $sct#72904005 "Treponema pallidum (organism)"
* subject = Reference($Pat-001)
* effectiveDateTime = "2023-09-15T09:15:00+02:00"
* performer = Reference($1Org-Labor)
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($5Spec-Specimen)

Alias: $5Spec-Specimen = urn:uuid:52b30c9e-c59d-4aaa-8b83-97e579b8120c
Instance: 5Spec-Specimen
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-001)
* collection.collectedDateTime = "2023-09-12"

Alias: $5SR-Order = urn:uuid:c38573df-f8c4-4b41-9a4a-85d2cac02e25
Instance: 5SR-Order
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "23846922417"
* status = #completed
* intent = #order
* code = $sct#72904005 "Treponema pallidum (organism)"
* subject = Reference($Pat-001)
* requester = Reference($1PR-KsAbc)
* specimen = Reference($5Spec-Specimen)

Instance: Publish-5Doc-TreponemaPallidum
InstanceOf: PublishDocumentReferenceStrict
Usage: #example
Title: "Publish 5Doc-TreponemaPallidum"
Description: "Reporting Treponema pallidum"
* insert TestDataLabel
* contained = 5Doc-TreponemaPallidum
* status = #current
* identifier[0].system = "urn:ietf:rfc:3986"
* identifier[0].value = "urn:uuid:1901332d-6012-443f-9690-9291adb234fe"
* content.attachment.language = #de-CH
* content.attachment.url = "#5Doc-TreponemaPallidum" 