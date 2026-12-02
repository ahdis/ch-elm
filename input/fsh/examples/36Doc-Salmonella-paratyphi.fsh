Instance: 36Doc-Salmonella-paratyphi
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "36Doc - Salmonella paratyphi"
Description: "Example Document for Salmonella paratyphi"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:6401332d-6012-443f-9690-9331adb23aab"
* type = #document
* timestamp = "2024-09-05T12:00:00+02:00"
* insert Entry(36Doc-Salmonella-paratyphi-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(36Doc-Salmonella-paratyphi-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(36Doc-Salmonella-paratyphi-Spec)
* insert Entry(36Doc-Salmonella-paratyphi-SR)
* insert Entry(36Doc-Salmonella-paratyphi-DR)

Alias: $36Doc-Salmonella-paratyphi-Comp = urn:uuid:a6b91c10-b4d3-4b35-8ee3-0d97534b3722
Instance: 36Doc-Salmonella-paratyphi-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:6401332d-6012-443f-9690-9331adb23aab"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-09-05T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 2.9.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($36Doc-Salmonella-paratyphi-Obs)

Alias: $36Doc-Salmonella-paratyphi-Obs = urn:uuid:17d80d00-6aca-4b17-9a58-7218988d3d53
Instance: 36Doc-Salmonella-paratyphi-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#82301-3
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-08-28T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* valueCodeableConcept = $sct#79128009
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($36Doc-Salmonella-paratyphi-Spec)

Alias: $36Doc-Salmonella-paratyphi-Spec = urn:uuid:64ee340c-8a0b-4394-ba29-1ad0c88b4ffb
Instance: 36Doc-Salmonella-paratyphi-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-08-26T14:20:00+02:00"

Alias: $36Doc-Salmonella-paratyphi-SR = urn:uuid:4123f652-752d-4023-b3db-e4851314e8cd
Instance: 36Doc-Salmonella-paratyphi-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#82301-3
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($36Doc-Salmonella-paratyphi-Spec)

Alias: $36Doc-Salmonella-paratyphi-DR = urn:uuid:68fa50ca-d060-4e19-8d58-372de2903c1b
Instance: 36Doc-Salmonella-paratyphi-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($36Doc-Salmonella-paratyphi-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:6401332d-6012-443f-9690-9331adb23aab"
* basedOn = Reference($36Doc-Salmonella-paratyphi-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($36Doc-Salmonella-paratyphi-Spec)
* result = Reference($36Doc-Salmonella-paratyphi-Obs)
