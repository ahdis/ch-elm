Instance: 13Doc-Shigella
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "13Doc - Shigella"
Description: "Example Document for Shigella"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-413f-9690-9291adb2cb3b"
* type = #document
* timestamp = "2024-04-20T07:35:00+02:00"
* insert Entry(13Doc-Shigella-Comp)
* insert Entry(Pat-DonnaMeier)
* insert Entry(Org-SanLab)
* insert Entry(13Doc-Shigella-Obs)
* insert Entry(Pract-MonikaGiacometti)
* insert Entry(Org-KantonsspitalABC)
* insert Entry(PR-MonikaGiacometti)
* insert Entry(13Doc-Shigella-Spec)
* insert Entry(13Doc-Shigella-SR)
* insert Entry(13Doc-Shigella-DR)

Alias: $13Doc-Shigella-Comp = urn:uuid:61bb27b7-1fa2-42cb-b2f5-3c378b44245b
Instance: 13Doc-Shigella-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-413f-9690-9291adb2cb3b"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-DonnaMeier)
* date = "2024-04-20T07:35:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.04.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($13Doc-Shigella-Obs)

Alias: $13Doc-Shigella-Obs = urn:uuid:8e583742-741c-420a-9030-3dca5e529cca
Instance: 13Doc-Shigella-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#46454-5
* subject = Reference($Pat-DonnaMeier)
* effectiveDateTime = "2024-04-20T07:35:00+02:00"
* performer = Reference($Org-SanLab)
* valueCodeableConcept = $sct#125020009
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($13Doc-Shigella-Spec)

Alias: $13Doc-Shigella-Spec = urn:uuid:c7eb4982-a514-4900-a1e3-5d1bd5c0f56e
Instance: 13Doc-Shigella-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-DonnaMeier)
* collection.collectedDateTime = "2024-04-18"

Alias: $13Doc-Shigella-SR = urn:uuid:26eeda57-9b1c-4436-8f50-075b24810190
Instance: 13Doc-Shigella-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26955847714"
* status = #completed
* intent = #order
* code = $loinc#46454-5
* subject = Reference($Pat-DonnaMeier)
* requester = Reference($PR-MonikaGiacometti)
* specimen = Reference($13Doc-Shigella-Spec)

Alias: $13Doc-Shigella-DR = urn:uuid:6bed202f-0e88-4a29-9d7f-f10bdcaab543
Instance: 13Doc-Shigella-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($13Doc-Shigella-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-413f-9690-9291adb2cb3b"
* basedOn = Reference($13Doc-Shigella-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-DonnaMeier)
* performer = Reference($Org-SanLab)
* specimen = Reference($13Doc-Shigella-Spec)
* result = Reference($13Doc-Shigella-Obs)
