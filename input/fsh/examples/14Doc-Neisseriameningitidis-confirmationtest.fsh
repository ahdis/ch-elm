Instance: 14Doc-Neisseriameningitidis-confirmationtest
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "14Doc - Neisseria meningitidis - confirmation test"
Description: "Example Document for a confirmation test of Neisseria meningitidis by secondary lab (reference laboratory)"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901252d-6012-443f-9690-9291adb234fe"
* type = #document
* timestamp = "2024-08-04T11:00:00+02:00"
* insert Entry(14Doc-Neisseriameningitidis-confirmationtest-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-NationalesZentrumFurMeningokokken)
* insert Entry(14Doc-Neisseriameningitidis-confirmationtest-Obs)
* insert Entry(Pract-AndreaGasser)
* insert Entry(Org-SanLabFribourg)
* insert Entry(PR-AndreaGasser)
* insert Entry(14Doc-Neisseriameningitidis-confirmationtest-Spec)
* insert Entry(14Doc-Neisseriameningitidis-confirmationtest-SR)
* insert Entry(14Doc-Neisseriameningitidis-confirmationtest-DR)

Alias: $14Doc-Neisseriameningitidis-confirmationtest-Comp = urn:uuid:f5e6fae0-766d-4b15-9809-2e15437cc6c4
Instance: 14Doc-Neisseriameningitidis-confirmationtest-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901252d-6012-443f-9690-9291adb234fe"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-08-04T11:00:00+02:00"
* author = Reference($Org-NationalesZentrumFurMeningokokken)
* title = "Laborbericht vom 4.8.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($14Doc-Neisseriameningitidis-confirmationtest-Obs)

Alias: $14Doc-Neisseriameningitidis-confirmationtest-Obs = urn:uuid:6a1f3253-dcb2-40d6-9ce0-7b178fb5cb44
Instance: 14Doc-Neisseriameningitidis-confirmationtest-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#86581-6
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-08-04T09:15:00+02:00"
* performer = Reference($Org-NationalesZentrumFurMeningokokken)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($14Doc-Neisseriameningitidis-confirmationtest-Spec)

Alias: $14Doc-Neisseriameningitidis-confirmationtest-Spec = urn:uuid:9cc6f337-1961-4bfd-ab76-fffea6ebea3e
Instance: 14Doc-Neisseriameningitidis-confirmationtest-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-08-02T09:15:00+02:00"

Alias: $14Doc-Neisseriameningitidis-confirmationtest-SR = urn:uuid:17fc7fcb-4e9f-49ca-b386-d53603b54287
Instance: 14Doc-Neisseriameningitidis-confirmationtest-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "98236973414"
* requisition.value = "50002610"
* status = #completed
* intent = #order
* code = $loinc#86581-6
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-AndreaGasser)
* specimen = Reference($14Doc-Neisseriameningitidis-confirmationtest-Spec)

Alias: $14Doc-Neisseriameningitidis-confirmationtest-DR = urn:uuid:5cdce6ab-0e5e-4ee2-a16a-71294af4f81b
Instance: 14Doc-Neisseriameningitidis-confirmationtest-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($14Doc-Neisseriameningitidis-confirmationtest-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901252d-6012-443f-9690-9291adb234fe"
* basedOn = Reference($14Doc-Neisseriameningitidis-confirmationtest-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-NationalesZentrumFurMeningokokken)
* specimen = Reference($14Doc-Neisseriameningitidis-confirmationtest-Spec)
* result = Reference($14Doc-Neisseriameningitidis-confirmationtest-Obs)
