Instance: 25Doc-Tick-borne-encephalitis
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "25Doc - Tick-borne encephalitis"
Description: "Example Document for Tick-borne encephalitis"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:55031c6e-b6af-4a20-af80-66ce0845c4d8"
* type = #document
* timestamp = "2024-08-14T11:00:00+02:00"
* insert Entry(25Doc-Tick-borne-encephalitis-Comp)
* insert Entry(Pat-MonikaDelemat-Initials)
* insert Entry(Org-SanLab)
* insert Entry(25Doc-Tick-borne-encephalitis-Obs)
* insert Entry(Pract-MonikaGiacometti)
* insert Entry(Org-KantonsspitalABC)
* insert Entry(PR-MonikaGiacometti)
* insert Entry(25Doc-Tick-borne-encephalitis-Spec)
* insert Entry(25Doc-Tick-borne-encephalitis-SR)
* insert Entry(25Doc-Tick-borne-encephalitis-DR)

Alias: $25Doc-Tick-borne-encephalitis-Comp = urn:uuid:b04aadca-8686-4d72-846e-000333757ad4
Instance: 25Doc-Tick-borne-encephalitis-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:55031c6e-b6af-4a20-af80-66ce0845c4d8"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-MonikaDelemat-Initials)
* date = "2024-08-14T11:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 14.8.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($25Doc-Tick-borne-encephalitis-Obs)

Alias: $25Doc-Tick-borne-encephalitis-Obs = urn:uuid:e9234e17-e128-41fb-a72b-217eb75695da
Instance: 25Doc-Tick-borne-encephalitis-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#31828-7
* subject = Reference($Pat-MonikaDelemat-Initials)
* effectiveDateTime = "2024-08-12T09:15:00+02:00"
* performer = Reference($Org-SanLab)
* valueCodeableConcept = $sct#91508008
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($25Doc-Tick-borne-encephalitis-Spec)

Alias: $25Doc-Tick-borne-encephalitis-Spec = urn:uuid:e5f26526-dac0-452e-ae7d-0e27ca94b815
Instance: 25Doc-Tick-borne-encephalitis-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-MonikaDelemat-Initials)
* collection.collectedDateTime = "2024-08-10T09:15:00+02:00"

Alias: $25Doc-Tick-borne-encephalitis-SR = urn:uuid:80bdbcf2-38ba-4064-a115-5114400c307c
Instance: 25Doc-Tick-borne-encephalitis-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "50002755"
* status = #completed
* intent = #order
* code = $loinc#31828-7
* subject = Reference($Pat-MonikaDelemat-Initials)
* requester = Reference($PR-MonikaGiacometti)
* specimen = Reference($25Doc-Tick-borne-encephalitis-Spec)

Alias: $25Doc-Tick-borne-encephalitis-DR = urn:uuid:f9ca31de-d25f-4d8e-9d65-c12efafe4918
Instance: 25Doc-Tick-borne-encephalitis-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($25Doc-Tick-borne-encephalitis-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:55031c6e-b6af-4a20-af80-66ce0845c4d8"
* basedOn = Reference($25Doc-Tick-borne-encephalitis-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-MonikaDelemat-Initials)
* performer = Reference($Org-SanLab)
* specimen = Reference($25Doc-Tick-borne-encephalitis-Spec)
* result = Reference($25Doc-Tick-borne-encephalitis-Obs)
