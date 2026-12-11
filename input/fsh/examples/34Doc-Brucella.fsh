Instance: 34Doc-Brucella
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "34Doc - Brucella"
Description: "Example Document for Brucella"
* insert TestData
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:eecd5db9-077c-458f-8412-53ae7147b12b"
* type = #document
* timestamp = "2024-10-14T11:00:00+02:00"
* insert Entry(34Doc-Brucella-Comp)
* insert Entry(Pat-B-Initials)
* insert Entry(Org-Lab)
* insert Entry(34Doc-Brucella-Obs)
* insert Entry(Pract-Orderer)
* insert Entry(Org-Hospital)
* insert Entry(PR-Orderer)
* insert Entry(34Doc-Brucella-Spec)
* insert Entry(34Doc-Brucella-SR)
* insert Entry(34Doc-Brucella-DR)

Alias: $34Doc-Brucella-Comp = urn:uuid:4eccdcda-d744-489c-b06d-6079cf0a0163
Instance: 34Doc-Brucella-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:eecd5db9-077c-458f-8412-53ae7147b12b"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-B-Initials)
* date = "2024-10-14T11:00:00+02:00"
* author = Reference($Org-Lab)
* title = "Laborbericht vom 14.10.92024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($34Doc-Brucella-Obs)

Alias: $34Doc-Brucella-Obs = urn:uuid:8807b7d0-be94-4666-a9c8-757c7e5f4e43
Instance: 34Doc-Brucella-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#101802-7
* subject = Reference($Pat-B-Initials)
* effectiveDateTime = "2024-10-12T09:15:00+02:00"
* performer = Reference($Org-Lab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($34Doc-Brucella-Spec)

Alias: $34Doc-Brucella-Spec = urn:uuid:0dffbc93-faae-4003-b30e-7f54b3f06faf
Instance: 34Doc-Brucella-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-B-Initials)
* collection.collectedDateTime = "2024-10-10T09:15:00+02:00"

Alias: $34Doc-Brucella-SR = urn:uuid:fd6dc733-d492-450a-91b9-fba3b7b9a163
Instance: 34Doc-Brucella-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "50002755"
* status = #completed
* intent = #order
* code = $loinc#101802-7
* subject = Reference($Pat-B-Initials)
* requester = Reference($PR-Orderer)
* specimen = Reference($34Doc-Brucella-Spec)

Alias: $34Doc-Brucella-DR = urn:uuid:8811d6d1-05ab-4476-886b-bd8077abc18a
Instance: 34Doc-Brucella-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($34Doc-Brucella-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:eecd5db9-077c-458f-8412-53ae7147b12b"
* basedOn = Reference($34Doc-Brucella-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-B-Initials)
* performer = Reference($Org-Lab)
* specimen = Reference($34Doc-Brucella-Spec)
* result = Reference($34Doc-Brucella-Obs)
