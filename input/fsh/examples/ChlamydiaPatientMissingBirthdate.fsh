Instance: ChlamydiaPatientMissingBirthdate
InstanceOf: Bundle
Usage: #example
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:dc4af815-87e6-469a-8209-61e48ab9f240"
* type = #document
* timestamp = "2026-03-15T13:49:29+00:00"
* entry[0].fullUrl = "http://test.fhir.ch/r4/Composition/ChlamydiaPatientMissingBirthdate-Comp"
* entry[=].resource = ChlamydiaPatientMissingBirthdate-Comp
* entry[+].fullUrl = "http://test.fhir.ch/r4/DiagnosticReport/ChlamydiaPatientMissingBirthdate-DR"
* entry[=].resource = ChlamydiaPatientMissingBirthdate-DR
* entry[+].fullUrl = "http://test.fhir.ch/r4/Patient/Pat-QB"
* entry[=].resource = Pat-QB
* entry[+].fullUrl = "http://test.fhir.ch/r4/Observation/ChlamydiaPatientMissingBirthdate-Obs"
* entry[=].resource = ChlamydiaPatientMissingBirthdate-Obs
* entry[+].fullUrl = "http://test.fhir.ch/r4/Specimen/ChlamydiaPatientMissingBirthdate-Spec"
* entry[=].resource = ChlamydiaPatientMissingBirthdate-Spec
* entry[+].fullUrl = "http://test.fhir.ch/r4/ServiceRequest/ChlamydiaPatientMissingBirthdate-SR"
* entry[=].resource = ChlamydiaPatientMissingBirthdate-SR
* entry[+].fullUrl = "http://test.fhir.ch/r4/Organization/Org-LaboratoryJJ"
* entry[=].resource = Org-LaboratoryJJ
* entry[+].fullUrl = "http://test.fhir.ch/r4/Practitioner/Pract-MusterTestArztName"
* entry[=].resource = Pract-MusterTestArztName
* entry[+].fullUrl = "http://test.fhir.ch/r4/PractitionerRole/PR-MusterTestArztName"
* entry[=].resource = PR-MusterTestArztName

Instance: ChlamydiaPatientMissingBirthdate-Comp
InstanceOf: Composition
Usage: #inline
* meta.profile[0] = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-composition"
* meta.profile[+] = "http://hl7.eu/fhir/laboratory/StructureDefinition/Composition-eu-lab"
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:dc4af815-87e6-469a-8209-61e48ab9f240"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laborbericht"
* subject = Reference(Pat-QB)
* date = "2026-03-15T13:49:29+00:00"
* author = Reference(Org-LaboratoryJJ)
* title = "Laborbericht vom 07-11-2024"
* section.title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section.code = $loinc#18725-2 "Microbiology studies (set)"
* section.entry = Reference(ChlamydiaPatientMissingBirthdate-Obs)

Instance: ChlamydiaPatientMissingBirthdate-DR
InstanceOf: DiagnosticReport
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-diagnosticreport"
* extension.url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension.valueReference = Reference(ChlamydiaPatientMissingBirthdate-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:dc4af815-87e6-469a-8209-61e48ab9f240"
* basedOn = Reference(ChlamydiaPatientMissingBirthdate-SR)
* status = #final
* code = $loinc#11502-2 "Laborbericht"
* subject = Reference(Pat-QB)
* performer = Reference(Org-LaboratoryJJ)
* specimen = Reference(ChlamydiaPatientMissingBirthdate-Spec)
* result = Reference(ChlamydiaPatientMissingBirthdate-Obs)

Instance: ChlamydiaPatientMissingBirthdate-Obs
InstanceOf: Observation
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-observation-results-laboratory"
* status = #final
* category = $observation-category#laboratory "Laboratory"
* code = $loinc#16600-9 "Chlamydia trachomatis rRNA [Presence] in Genital specimen by Probe"
* subject = Reference(Pat-QB)
* effectiveDateTime = "2026-04-17T13:49:29+00:00"
* performer = Reference(Org-LaboratoryJJ)
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference(ChlamydiaPatientMissingBirthdate-Spec)

Instance: ChlamydiaPatientMissingBirthdate-Spec
InstanceOf: Specimen
Usage: #inline
* subject = Reference(Pat-QB)
* collection.collectedDateTime = "2026-03-15T13:49:29+00:00"

Instance: ChlamydiaPatientMissingBirthdate-SR
InstanceOf: ServiceRequest
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-servicerequest-laboratory-order"
* identifier.value = "6665554444"
* status = #completed
* intent = #order
* code = $loinc#16600-9 "Chlamydia trachomatis rRNA [Presence] in Genital specimen by Probe"
* subject = Reference(Pat-QB)
* requester = Reference(PR-MusterTestArztName)
* specimen = Reference(ChlamydiaPatientMissingBirthdate-Spec)
