Instance: 49Doc-HIV
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "49Doc - HIV"
Description: "Example Document for HIV"
* insert TestData
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9690-6334adb23aac"
* type = #document
* timestamp = "2024-11-06T12:00:00+02:00"
* insert Entry(49Doc-HIV-Comp)
* insert Entry(Pat-HIV-H5)
* insert Entry(Org-Lab)
* insert Entry(49Doc-HIV-Obs)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)
* insert Entry(PR-Orderer-Practice)
* insert Entry(49Doc-HIV-Spec)
* insert Entry(49Doc-HIV-SR)
* insert Entry(49Doc-HIV-DR)

Alias: $49Doc-HIV-Comp = urn:uuid:ad5b009e-e30d-44cd-b31c-40184db12f75
Instance: 49Doc-HIV-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9690-6334adb23aac"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-HIV-H5)
* date = "2024-11-06T12:00:00+02:00"
* author = Reference($Org-Lab)
* title = "Laborbericht vom 6.11.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($49Doc-HIV-Obs)

Alias: $49Doc-HIV-Obs = urn:uuid:764505ae-179c-41cf-9571-68a244bbb3ad
Instance: 49Doc-HIV-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $sct#89293008
* subject = Reference($Pat-HIV-H5)
* effectiveDateTime = "2024-11-04T14:20:00+02:00"
* performer = Reference($Org-Lab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($49Doc-HIV-Spec)

Alias: $49Doc-HIV-Spec = urn:uuid:778a7135-7ed1-42f0-988e-e2caa1fbd468
Instance: 49Doc-HIV-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-HIV-H5)
* collection.collectedDateTime = "2024-11-01T14:20:00+02:00"

Alias: $49Doc-HIV-SR = urn:uuid:7b5a5853-17b4-406f-950d-a5dcd18267d1
Instance: 49Doc-HIV-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $sct#89293008
* subject = Reference($Pat-HIV-H5)
* requester = Reference($PR-Orderer-Practice)
* specimen = Reference($49Doc-HIV-Spec)

Alias: $49Doc-HIV-DR = urn:uuid:72918e42-02d9-4043-a2f0-0a66eabe90dc
Instance: 49Doc-HIV-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($49Doc-HIV-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9690-6334adb23aac"
* basedOn = Reference($49Doc-HIV-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-HIV-H5)
* performer = Reference($Org-Lab)
* specimen = Reference($49Doc-HIV-Spec)
* result = Reference($49Doc-HIV-Obs)
