Instance: 58Doc-Coxiella
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "58Doc - Coxiella"
Description: "Example Document for reporting titer ratio"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a55cb56b-12f2-4b59-9316-f6f0ff27d89d"
* type = #document
* timestamp = "2025-01-20T12:00:00+02:00"
* insert Entry(58Doc-Coxiella-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(58Doc-Coxiella-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(58Doc-Coxiella-Spec)
* insert Entry(58Doc-Coxiella-SR)
* insert Entry(58Doc-Coxiella-DR)

Alias: $58Doc-Coxiella-Comp = urn:uuid:f549d7ab-addb-4e8e-a5bb-9b634bc79e10
Instance: 58Doc-Coxiella-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a55cb56b-12f2-4b59-9316-f6f0ff27d89d"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2025-01-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.01.2025"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($58Doc-Coxiella-Obs)

Alias: $58Doc-Coxiella-Obs = urn:uuid:6f1bf5ff-d70d-4134-9322-a9901bdd7be5
Instance: 58Doc-Coxiella-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#9709-7
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2025-01-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* valueRatio.numerator = 1 '1'
* valueRatio.denominator = 200 '1'
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($58Doc-Coxiella-Spec)

Alias: $58Doc-Coxiella-Spec = urn:uuid:00a015ef-2f15-4c5a-af8b-c6cfe387ee57
Instance: 58Doc-Coxiella-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2025-01-15T14:20:00+02:00"

Alias: $58Doc-Coxiella-SR = urn:uuid:192cc837-38e6-4a72-92cb-bbf277df2193
Instance: 58Doc-Coxiella-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#9709-7
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($58Doc-Coxiella-Spec)

Alias: $58Doc-Coxiella-DR = urn:uuid:43533a85-803a-4b4f-9698-439dd5cf5485
Instance: 58Doc-Coxiella-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($58Doc-Coxiella-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a55cb56b-12f2-4b59-9316-f6f0ff27d89d"
* basedOn = Reference($58Doc-Coxiella-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($58Doc-Coxiella-Spec)
* result = Reference($58Doc-Coxiella-Obs)
