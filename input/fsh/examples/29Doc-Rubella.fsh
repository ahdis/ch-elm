Instance: 29Doc-Rubella
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "29Doc - Rubella"
Description: "Example Document for Rubella"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:20a95be5-cd71-438c-ace2-240aa1494b59"
* type = #document
* timestamp = "2024-09-05T12:00:00+02:00"
* insert Entry(29Doc-Rubella-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(29Doc-Rubella-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(29Doc-Rubella-Spec)
* insert Entry(29Doc-Rubella-SR)
* insert Entry(29Doc-Rubella-DR)

Alias: $29Doc-Rubella-Comp = urn:uuid:5f0ffdd3-af72-4215-afa0-47b2b5f02279
Instance: 29Doc-Rubella-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:20a95be5-cd71-438c-ace2-240aa1494b59"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-09-05T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 2.9.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($29Doc-Rubella-Obs)

Alias: $29Doc-Rubella-Obs = urn:uuid:5e4af093-dbc7-4cee-8b7a-0ea4518b84e7
Instance: 29Doc-Rubella-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#20458-6
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-07-25T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $sct#1290194006
* specimen = Reference($29Doc-Rubella-Spec)

Alias: $29Doc-Rubella-Spec = urn:uuid:ada373ad-3fb0-4316-9e4f-90206e7cd0a9
Instance: 29Doc-Rubella-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-07-23T14:20:00+02:00"

Alias: $29Doc-Rubella-SR = urn:uuid:caf4333a-aabf-4e1d-9d61-af090cfc2be3
Instance: 29Doc-Rubella-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#20458-6
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($29Doc-Rubella-Spec)

Alias: $29Doc-Rubella-DR = urn:uuid:e8f3b326-16c0-4c89-a9a6-4d7be7ad3aad
Instance: 29Doc-Rubella-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($29Doc-Rubella-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:20a95be5-cd71-438c-ace2-240aa1494b59"
* basedOn = Reference($29Doc-Rubella-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($29Doc-Rubella-Spec)
* result = Reference($29Doc-Rubella-Obs)
