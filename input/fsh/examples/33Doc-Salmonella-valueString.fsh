Instance: 33Doc-Salmonella-valueString
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "33Doc - Salmonella valueString"
Description: "Example Document for Salmonella reporting a (new) serotype for which no coding exists"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9a90-6331adb23aab"
* type = #document
* timestamp = "2024-10-06T12:00:00+02:00"
* insert Entry(33Doc-Salmonella-valueString-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(33Doc-Salmonella-valueString-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(33Doc-Salmonella-valueString-Spec)
* insert Entry(33Doc-Salmonella-valueString-SR)
* insert Entry(33Doc-Salmonella-valueString-DR)

Alias: $33Doc-Salmonella-valueString-Comp = urn:uuid:32f36b9f-4fbe-4dac-ad45-45be23067880
Instance: 33Doc-Salmonella-valueString-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9a90-6331adb23aab"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-06T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 6.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($33Doc-Salmonella-valueString-Obs)

Alias: $33Doc-Salmonella-valueString-Obs = urn:uuid:6d989aa5-91a4-4830-9c25-321889d0a891
Instance: 33Doc-Salmonella-valueString-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#56475-7
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-04T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* valueString = "9,12:-:1,5"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($33Doc-Salmonella-valueString-Spec)

Alias: $33Doc-Salmonella-valueString-Spec = urn:uuid:9bec3bc9-c775-4fea-b53d-70428f190a11
Instance: 33Doc-Salmonella-valueString-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-01T14:20:00+02:00"

Alias: $33Doc-Salmonella-valueString-SR = urn:uuid:6b48454a-7321-4ddf-b395-38feb9605637
Instance: 33Doc-Salmonella-valueString-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#56475-7
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($33Doc-Salmonella-valueString-Spec)

Alias: $33Doc-Salmonella-valueString-DR = urn:uuid:d3ae1b83-a74d-4646-b8dd-e317e9fc12c4
Instance: 33Doc-Salmonella-valueString-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($33Doc-Salmonella-valueString-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9a90-6331adb23aab"
* basedOn = Reference($33Doc-Salmonella-valueString-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($33Doc-Salmonella-valueString-Spec)
* result = Reference($33Doc-Salmonella-valueString-Obs)
