Instance: 17Doc-Neisseria
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "17Doc - Neisseria meningitidis – microscopic finding"
Description: "Example Document for a microscopic observation of Neisseria meningitidis by primary lab"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:ac01252d-6012-443f-9690-9291adb23433"
* type = #document
* timestamp = "2024-07-14T11:00:00+02:00"
* insert Entry(17Doc-Neisseria-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(17Doc-Neisseria-Obs)
* insert Entry(Pract-MonikaGiacometti)
* insert Entry(Org-KantonsspitalABC)
* insert Entry(PR-MonikaGiacometti)
* insert Entry(17Doc-Neisseria-Spec)
* insert Entry(17Doc-Neisseria-SR)
* insert Entry(17Doc-Neisseria-DR)

Alias: $17Doc-Neisseria-Comp = urn:uuid:85e43f88-e236-44d5-919f-96ff51b6ce18
Instance: 17Doc-Neisseria-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:ac01252d-6012-443f-9690-9291adb23433"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-07-14T11:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 14.7.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($17Doc-Neisseria-Obs)

Alias: $17Doc-Neisseria-Obs = urn:uuid:74821d60-4fee-4b15-8516-54a769130574
Instance: 17Doc-Neisseria-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#14357-8
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-07-07T09:15:00+02:00"
* performer = Reference($Org-SanLab)
* valueCodeableConcept = $sct#17872004
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($17Doc-Neisseria-Spec)

Alias: $17Doc-Neisseria-Spec = urn:uuid:c2975b1d-dc7e-4679-918c-51157fbae47e
Instance: 17Doc-Neisseria-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-07-05T09:15:00+02:00"

Alias: $17Doc-Neisseria-SR = urn:uuid:22826159-6c65-4de5-b8ef-06c2da7ddf90
Instance: 17Doc-Neisseria-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "50002610"
* status = #completed
* intent = #order
* code = $loinc#14357-8
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-MonikaGiacometti)
* specimen = Reference($17Doc-Neisseria-Spec)

Alias: $17Doc-Neisseria-DR = urn:uuid:5ee5c604-979e-4264-ba6c-09f533581202
Instance: 17Doc-Neisseria-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($17Doc-Neisseria-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:ac01252d-6012-443f-9690-9291adb23433"
* basedOn = Reference($17Doc-Neisseria-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($17Doc-Neisseria-Spec)
* result = Reference($17Doc-Neisseria-Obs)
