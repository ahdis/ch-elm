RuleSet: 6Doc-Influenza-Content
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb23a5c"
* type = #document
* timestamp = "2023-09-10T12:00:00+02:00"
* insert Entry(6Comp-Influenza)
* insert Entry(6DR-Influenza)
* insert Entry(Pat-001)
* insert Entry(6Obs-Influenza)
* insert Entry(6Spec-Specimen)
* insert Entry(6SR-Order)
* insert Entry(1Org-Labor)
* insert Entry(PR-Orderer-Practice)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)

Instance: 6Doc-Influenza
InstanceOf: ChElmDocumentStrict
Usage: #inline
* insert 6Doc-Influenza-Content

Instance: 6Doc-Influenza-Standalone
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "6Doc - Influenza"
Description: "Example for a CH ELM Document: Laboratory Report"
* id = "6Doc-Influenza"
* insert TestData
* insert 6Doc-Influenza-Content

Alias: $6Comp-Influenza = urn:uuid:a250d7c8-c53e-49e2-903e-1e337b150c3d
Instance: 6Comp-Influenza
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb23a5c"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-001)
* date = "2023-09-10T12:00:00+02:00"
* author = Reference($1Org-Labor)
* title = "Laborbericht vom 10.09.2023"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($6Obs-Influenza)

Alias: $6DR-Influenza = urn:uuid:84c4a324-96d0-47cd-a8b8-85369c5c371e
Instance: 6DR-Influenza
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($6Comp-Influenza)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb23a5c"
* basedOn = Reference($6SR-Order)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-001)
* performer = Reference($1Org-Labor)
* specimen = Reference($6Spec-Specimen)
* result = Reference($6Obs-Influenza)

Alias: $6Obs-Influenza = urn:uuid:f090ba3c-39e8-43a9-8563-797bd4d274e6
Instance: 6Obs-Influenza
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#76078-5 "Influenza virus A RNA [Presence] in Nasopharynx by NAA with probe detection"
* subject = Reference($Pat-001)
* effectiveDateTime = "2023-09-10T14:20:00+02:00"
* performer = Reference($1Org-Labor)
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($6Spec-Specimen)

Alias: $6Spec-Specimen = urn:uuid:084ad069-a3c9-4a5e-896f-a7299c4e7313
Instance: 6Spec-Specimen
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-001)
* collection.collectedDateTime = "2023-09-08"

Alias: $6SR-Order = urn:uuid:ae438a43-5c68-42ce-bb08-2bcf5123c070
Instance: 6SR-Order
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#76078-5 "Influenza virus A RNA [Presence] in Nasopharynx by NAA with probe detection"
* subject = Reference($Pat-001)
* requester = Reference($PR-Orderer-Practice)
* specimen = Reference($6Spec-Specimen)

Instance: Publish-6Doc-Influenza
InstanceOf: PublishDocumentReferenceStrict
Usage: #example
Title: "Publish 6Doc-Influenza"
Description: "Reporting Influenza"
* insert TestDataLabel
* contained = 6Doc-Influenza
* status = #current
* identifier[0].system = "urn:ietf:rfc:3986"
* identifier[0].value = "urn:uuid:1901332d-6012-443f-9690-9291adb23a5c"
* content.attachment.language = #de-CH
* content.attachment.url = "#6Doc-Influenza" 