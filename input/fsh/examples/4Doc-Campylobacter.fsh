RuleSet: 4Doc-Campylobacter-Content
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb2cb3b"
* type = #document
* timestamp = "2023-09-20T07:35:00+02:00"
* insert Entry(4Comp-Campylobacter)
* insert Entry(4DR-Campylobacter)
* insert Entry(Pat-002)
* insert Entry(4Obs-Campylobacter)
* insert Entry(4Spec-Specimen)
* insert Entry(4SR-Order)
* insert Entry(1Org-Labor)
* insert Entry(1PR-KsAbc)
* insert Entry(1Pract-KsAbc)
* insert Entry(1Org-KsAbc)

Instance: 4Doc-Campylobacter
InstanceOf: ChElmDocumentStrict
Usage: #inline
* insert 4Doc-Campylobacter-Content

Instance: 4Doc-Campylobacter-Standalone
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "4Doc - Campylobacter coli"
Description: "Example for a CH ELM Document: Laboratory Report"
* id = "4Doc-Campylobacter"
* insert TestData
* insert 4Doc-Campylobacter-Content

Alias: $4Comp-Campylobacter = urn:uuid:92a64d8e-649e-4da7-a57a-d4f88066e6f5
Instance: 4Comp-Campylobacter
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb2cb3b"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-002)
* date = "2023-09-20T07:35:00+02:00"
* author = Reference($1Org-Labor)
* title = "Laborbericht vom 20.09.2023"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($4Obs-Campylobacter)

Alias: $4DR-Campylobacter = urn:uuid:8cf473ab-5fe8-4a2b-9210-ef3fade0f503
Instance: 4DR-Campylobacter
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($4Comp-Campylobacter)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb2cb3b"
* basedOn = Reference($4SR-Order)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-002)
* performer = Reference($1Org-Labor)
* specimen = Reference($4Spec-Specimen)
* result = Reference($4Obs-Campylobacter)


Alias: $4Obs-Campylobacter = urn:uuid:b841c47a-52e9-4021-b32d-42bbe3eb3a5e
Instance: 4Obs-Campylobacter
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#103168-1 "Campylobacter coli+jejuni DNA [Presence] in Wound by NAA with probe detection"
* subject = Reference($Pat-002)
* effectiveDateTime = "2023-09-19T17:50:00+02:00"
* performer = Reference($1Org-Labor)
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($4Spec-Specimen)

Alias: $4Spec-Specimen = urn:uuid:ce52652c-46dc-4c3e-830d-41fe110152db
Instance: 4Spec-Specimen
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-002)
* collection.collectedDateTime = "2023-09-18"

Alias: $4SR-Order = urn:uuid:14aa4546-7a6f-4055-92ca-56d0abfb315f
Instance: 4SR-Order
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26955847714"
* status = #completed
* intent = #order
* code = $loinc#103168-1 "Campylobacter coli+jejuni DNA [Presence] in Wound by NAA with probe detection"
* subject = Reference($Pat-002)
* requester = Reference($1PR-KsAbc)
* specimen = Reference($4Spec-Specimen)

Instance: Publish-4Doc-Campylobacter
InstanceOf: PublishDocumentReferenceStrict
Usage: #example
Title: "Publish 4Doc-Campylobacter"
Description: "Reporting Campylobacter coli"
* insert TestDataLabel
* contained = 4Doc-Campylobacter
* status = #current
* identifier[0].system = "urn:ietf:rfc:3986"
* identifier[0].value = "urn:uuid:1901332d-6012-443f-9690-9291adb2cb3"
* content.attachment.language = #de-CH
* content.attachment.url = "#4Doc-Campylobacter" 