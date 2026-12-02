Instance: UnknownPatientNameBirthDate
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "Example Document with unknown patient name and birthdate"
Description: "Laboratory Report where patient name and birthdate are unknown"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a701332d-6012-443f-9690-9291adb2aa89"
* type = #document
* timestamp = "2024-07-25T08:30:00+02:00"
* insert Entry(UnknownPatientNameBirthDate-Comp)
* insert Entry(Pat-UnknownNameBirthDate)
* insert Entry(Org-SanLab)
* insert Entry(UnknownPatientNameBirthDate-Obs)
* insert Entry(Pract-JeanneMoreau)
* insert Entry(Org-HopitalRegionalSoleil)
* insert Entry(PR-JeanneMoreau-HopitalRegionalSoleil)
* insert Entry(UnknownPatientNameBirthDate-Spec)
* insert Entry(UnknownPatientNameBirthDate-SR)
* insert Entry(UnknownPatientNameBirthDate-DR)

Alias: $UnknownPatientNameBirthDate-Comp = urn:uuid:f2a3fa4a-4be9-42df-b1fd-82e5b916a6c6
Instance: UnknownPatientNameBirthDate-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #fr-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a701332d-6012-443f-9690-9291adb2aa89"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-UnknownNameBirthDate)
* date = "2024-07-25T08:30:00+02:00"
* author = Reference($Org-SanLab)
* title = "Rapport de laboratoire du 25.7.2024"
* section[lab-no-subsections].title = "Résultats de l'analyse microbiologique"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($UnknownPatientNameBirthDate-Obs)

Alias: $UnknownPatientNameBirthDate-Obs = urn:uuid:e182edec-d784-4999-a0d5-7452de75ae29
Instance: UnknownPatientNameBirthDate-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#6811-4
* subject = Reference($Pat-UnknownNameBirthDate)
* effectiveDateTime = "2024-07-24T07:40:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#U
* specimen = Reference($UnknownPatientNameBirthDate-Spec)

Alias: $UnknownPatientNameBirthDate-Spec = urn:uuid:42c2f71b-bae6-4295-ba67-4b2ddbb13f7b
Instance: UnknownPatientNameBirthDate-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-UnknownNameBirthDate)
* collection.collectedDateTime = "2024-07-22T07:40:00+02:00"

Alias: $UnknownPatientNameBirthDate-SR = urn:uuid:c8767765-9fb0-4e91-85ad-1a90c7ea3a83
Instance: UnknownPatientNameBirthDate-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "28541215633"
* status = #completed
* intent = #order
* code = $loinc#6811-4
* subject = Reference($Pat-UnknownNameBirthDate)
* requester = Reference($PR-JeanneMoreau-HopitalRegionalSoleil)
* specimen = Reference($UnknownPatientNameBirthDate-Spec)

Alias: $UnknownPatientNameBirthDate-DR = urn:uuid:751788f0-22fb-4e61-a363-5ef662b4547f
Instance: UnknownPatientNameBirthDate-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($UnknownPatientNameBirthDate-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a701332d-6012-443f-9690-9291adb2aa89"
* basedOn = Reference($UnknownPatientNameBirthDate-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-UnknownNameBirthDate)
* performer = Reference($Org-SanLab)
* specimen = Reference($UnknownPatientNameBirthDate-Spec)
* result = Reference($UnknownPatientNameBirthDate-Obs)
