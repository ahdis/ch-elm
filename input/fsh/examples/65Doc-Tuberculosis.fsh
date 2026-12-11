Instance: 65Doc-Tuberculosis
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "65Doc-Tuberculosis"
Description: "Example document for reporting mycobacterium culture"
* insert TestData
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2e83093f-ff6b-42d3-8188-8ff8fdda3182"
* type = #document
* timestamp = "2025-03-17T12:00:00+02:00"
* insert Entry(65Doc-Tuberculosis-Comp)
* insert Entry(Pat-006)
* insert Entry(Org-Lab)
* insert Entry(65Doc-Tuberculosis-Obs)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)
* insert Entry(PR-Orderer-Practice)
* insert Entry(65Doc-Tuberculosis-Spec)
* insert Entry(65Doc-Tuberculosis-SR)
* insert Entry(65Doc-Tuberculosis-DR)

Alias: $65Doc-Tuberculosis-Comp = urn:uuid:2c5eacce-1ac3-4b91-a806-92f0c25e550f
Instance: 65Doc-Tuberculosis-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2e83093f-ff6b-42d3-8188-8ff8fdda3182"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-006)
* date = "2025-03-17T12:00:00+02:00"
* author = Reference($Org-Lab)
* title = "Laborbericht vom 17.03.2025"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($65Doc-Tuberculosis-Obs)

Alias: $65Doc-Tuberculosis-Obs = urn:uuid:651ccc37-ceb7-4940-a2c0-d4901f4ba57e
Instance: 65Doc-Tuberculosis-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#9823-6
* subject = Reference($Pat-006)
* effectiveDateTime = "2025-01-19T14:20:00+02:00"
* performer = Reference($Org-Lab)
* valueCodeableConcept = $sct#51320008
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($65Doc-Tuberculosis-Spec)

Alias: $65Doc-Tuberculosis-Spec = urn:uuid:074acd60-82c8-4dd4-bcf4-e864803f9797
Instance: 65Doc-Tuberculosis-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-006)
* collection.collectedDateTime = "2025-01-17T14:20:00+02:00"

Alias: $65Doc-Tuberculosis-SR = urn:uuid:48620cc4-e5cc-4f2b-87fd-085de8671485
Instance: 65Doc-Tuberculosis-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "36500923675"
* status = #completed
* intent = #order
* code = $loinc#9823-6
* subject = Reference($Pat-006)
* requester = Reference($PR-Orderer-Practice)
* specimen = Reference($65Doc-Tuberculosis-Spec)

Alias: $65Doc-Tuberculosis-DR = urn:uuid:330f2b77-2786-45d0-b6b0-f204d64c776e
Instance: 65Doc-Tuberculosis-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($65Doc-Tuberculosis-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2e83093f-ff6b-42d3-8188-8ff8fdda3182"
* basedOn = Reference($65Doc-Tuberculosis-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-006)
* performer = Reference($Org-Lab)
* specimen = Reference($65Doc-Tuberculosis-Spec)
* result = Reference($65Doc-Tuberculosis-Obs)
