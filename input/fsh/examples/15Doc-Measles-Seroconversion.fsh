Instance: 15Doc-Measles-Seroconversion
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "15Doc - Measles Seroconversion"
Description: "Example Document Measles Seroconversion"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9690-9291adb23aa3"
* type = #document
* timestamp = "2024-08-05T12:00:00+02:00"
* insert Entry(15Doc-Measles-Seroconversion-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(15Doc-Measles-Seroconversion-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(15Doc-Measles-Seroconversion-Spec)
* insert Entry(15Doc-Measles-Seroconversion-SR)
* insert Entry(15Doc-Measles-Seroconversion-DR)

Alias: $15Doc-Measles-Seroconversion-Comp = urn:uuid:df3847a2-f452-402b-bf9f-227a661ac593
Instance: 15Doc-Measles-Seroconversion-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9690-9291adb23aa3"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-08-05T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 2.8.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($15Doc-Measles-Seroconversion-Obs)

Alias: $15Doc-Measles-Seroconversion-Obs = urn:uuid:951b21e0-5da0-4847-8eec-4cf2f407bd97
Instance: 15Doc-Measles-Seroconversion-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#44012-3
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-07-25T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $sct#1290194006
* specimen = Reference($15Doc-Measles-Seroconversion-Spec)

Alias: $15Doc-Measles-Seroconversion-Spec = urn:uuid:adc82d3c-2316-466b-ac93-562e9a4fa7dd
Instance: 15Doc-Measles-Seroconversion-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-07-22T14:20:00+02:00"

Alias: $15Doc-Measles-Seroconversion-SR = urn:uuid:d9c7aa42-7a5f-4ce1-8273-9ca5edcd84cb
Instance: 15Doc-Measles-Seroconversion-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#44012-3
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($15Doc-Measles-Seroconversion-Spec)

Alias: $15Doc-Measles-Seroconversion-DR = urn:uuid:2b5e9adb-521f-440d-b0b3-e80dd64d2e9f
Instance: 15Doc-Measles-Seroconversion-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($15Doc-Measles-Seroconversion-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9690-9291adb23aa3"
* basedOn = Reference($15Doc-Measles-Seroconversion-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($15Doc-Measles-Seroconversion-Spec)
* result = Reference($15Doc-Measles-Seroconversion-Obs)
