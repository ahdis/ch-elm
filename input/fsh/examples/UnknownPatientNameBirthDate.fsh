Instance: UnknownPatientNameBirthDate
InstanceOf: Bundle
Usage: #example
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a701332d-6012-443f-9690-9291adb2aa89"
* type = #document
* timestamp = "2024-07-25T08:30:00+02:00"
* entry[0].fullUrl = "http://test.fhir.ch/r4/Composition/UnknownPatientNameBirthDate-Comp"
* entry[=].resource = UnknownPatientNameBirthDate-Comp
* entry[+].fullUrl = "http://test.fhir.ch/r4/Patient/Pat-UnknownPatientNameBirthDate"
* entry[=].resource = Pat-UnknownPatientNameBirthDate
* entry[+].fullUrl = "http://test.fhir.ch/r4/Organization/Org-SanLab"
* entry[=].resource = Org-SanLab
* entry[+].fullUrl = "http://test.fhir.ch/r4/Observation/UnknownPatientNameBirthDate-Obs"
* entry[=].resource = UnknownPatientNameBirthDate-Obs
* entry[+].fullUrl = "http://test.fhir.ch/r4/Practitioner/Pract-JeanneMoreau-2"
* entry[=].resource = Pract-JeanneMoreau-2
* entry[+].fullUrl = "http://test.fhir.ch/r4/Organization/Org-HopitalRegionalSoleil"
* entry[=].resource = Org-HopitalRegionalSoleil
* entry[+].fullUrl = "http://test.fhir.ch/r4/PractitionerRole/PR-JeanneMoreau-2"
* entry[=].resource = PR-JeanneMoreau-2
* entry[+].fullUrl = "http://test.fhir.ch/r4/Specimen/UnknownPatientNameBirthDate-Spec"
* entry[=].resource = UnknownPatientNameBirthDate-Spec
* entry[+].fullUrl = "http://test.fhir.ch/r4/ServiceRequest/UnknownPatientNameBirthDate-SR"
* entry[=].resource = UnknownPatientNameBirthDate-SR
* entry[+].fullUrl = "http://test.fhir.ch/r4/DiagnosticReport/UnknownPatientNameBirthDate-DR"
* entry[=].resource = UnknownPatientNameBirthDate-DR

Instance: UnknownPatientNameBirthDate-Comp
InstanceOf: Composition
Usage: #inline
* language = #fr-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a701332d-6012-443f-9690-9291adb2aa89"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference(Pat-UnknownPatientNameBirthDate)
* date = "2024-07-25T08:30:00+02:00"
* author = Reference(Org-SanLab)
* title = "Rapport de laboratoire du 25.7.2024"
* section.title = "Résultats de l'analyse microbiologique"
* section.code = $loinc#18725-2 "Microbiology studies (set)"
* section.entry = Reference(UnknownPatientNameBirthDate-Obs)

Instance: UnknownPatientNameBirthDate-Obs
InstanceOf: Observation
Usage: #inline
* status = #final
* category = $observation-category#laboratory "Laboratory"
* code = $loinc#6811-4
* subject = Reference(Pat-UnknownPatientNameBirthDate)
* effectiveDateTime = "2024-07-24T07:40:00+02:00"
* performer = Reference(Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#U
* specimen = Reference(UnknownPatientNameBirthDate-Spec)

Instance: UnknownPatientNameBirthDate-Spec
InstanceOf: Specimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference(Pat-UnknownPatientNameBirthDate)
* collection.collectedDateTime = "2024-07-22T07:40:00+02:00"

Instance: UnknownPatientNameBirthDate-SR
InstanceOf: ServiceRequest
Usage: #inline
* identifier.value = "28541215633"
* status = #completed
* intent = #order
* code = $loinc#6811-4
* subject = Reference(Pat-UnknownPatientNameBirthDate)
* requester = Reference(PR-JeanneMoreau-2)
* specimen = Reference(UnknownPatientNameBirthDate-Spec)

Instance: UnknownPatientNameBirthDate-DR
InstanceOf: DiagnosticReport
Usage: #inline
* extension.url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension.valueReference = Reference(UnknownPatientNameBirthDate-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a701332d-6012-443f-9690-9291adb2aa89"
* basedOn = Reference(UnknownPatientNameBirthDate-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference(Pat-UnknownPatientNameBirthDate)
* performer = Reference(Org-SanLab)
* specimen = Reference(UnknownPatientNameBirthDate-Spec)
* result = Reference(UnknownPatientNameBirthDate-Obs)
