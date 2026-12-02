Instance: 41Doc-Ebola
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "41Doc - Ebola"
Description: "Example Document for Ebola virus"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:4685cc86-8191-42f4-9762-c2c192ede049"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(41Doc-Ebola-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(41Doc-Ebola-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(41Doc-Ebola-Spec)
* insert Entry(41Doc-Ebola-SR)
* insert Entry(41Doc-Ebola-DR)

Alias: $41Doc-Ebola-Comp = urn:uuid:af57f263-c5d9-460b-9382-11399cd01dc6
Instance: 41Doc-Ebola-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:4685cc86-8191-42f4-9762-c2c192ede049"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($41Doc-Ebola-Obs)

Alias: $41Doc-Ebola-Obs = urn:uuid:9511e0bb-e34d-4299-a2ca-61de5497465c
Instance: 41Doc-Ebola-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#86518-8
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($41Doc-Ebola-Spec)

Alias: $41Doc-Ebola-Spec = urn:uuid:d277d92a-578c-4727-bbf7-4922428a1fd5
Instance: 41Doc-Ebola-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $41Doc-Ebola-SR = urn:uuid:aab4c540-85db-47ca-b617-22502a17efc4
Instance: 41Doc-Ebola-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#86518-8
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($41Doc-Ebola-Spec)

Alias: $41Doc-Ebola-DR = urn:uuid:0dc0f3ce-2436-4e42-b1a7-e3ea710739a5
Instance: 41Doc-Ebola-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($41Doc-Ebola-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:4685cc86-8191-42f4-9762-c2c192ede049"
* basedOn = Reference($41Doc-Ebola-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($41Doc-Ebola-Spec)
* result = Reference($41Doc-Ebola-Obs)
