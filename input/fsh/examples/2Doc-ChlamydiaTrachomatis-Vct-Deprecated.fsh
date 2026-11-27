Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated
InstanceOf: Bundle
Usage: #example
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1301332d-6012-443f-9690-929132b2e155"
* type = #document
* timestamp = "2023-08-05T11:30:00+02:00"
* entry[0].fullUrl = "http://test.fhir.ch/r4/Composition/2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Comp"
* entry[=].resource = 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Comp
* entry[+].fullUrl = "http://test.fhir.ch/r4/DiagnosticReport/2Doc-ChlamydiaTrachomatis-Vct-Deprecated-DR"
* entry[=].resource = 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-DR
* entry[+].fullUrl = "http://test.fhir.ch/r4/Patient/Pat-2Doc-ChlamydiaTrachomatis-Vct-Deprecated"
* entry[=].resource = Pat-2Doc-ChlamydiaTrachomatis-Vct-Deprecated
* entry[+].fullUrl = "http://test.fhir.ch/r4/Observation/2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Obs"
* entry[=].resource = 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Obs
* entry[+].fullUrl = "http://test.fhir.ch/r4/Specimen/2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec"
* entry[=].resource = 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec
* entry[+].fullUrl = "http://test.fhir.ch/r4/ServiceRequest/2Doc-ChlamydiaTrachomatis-Vct-Deprecated-SR"
* entry[=].resource = 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-SR
* entry[+].fullUrl = "http://test.fhir.ch/r4/Organization/Org-SanLab"
* entry[=].resource = Org-SanLab
* entry[+].fullUrl = "http://test.fhir.ch/r4/PractitionerRole/PR-PeterHauser-3"
* entry[=].resource = PR-PeterHauser-3
* entry[+].fullUrl = "http://test.fhir.ch/r4/Practitioner/Pract-PeterHauser-3"
* entry[=].resource = Pract-PeterHauser-3
* entry[+].fullUrl = "http://test.fhir.ch/r4/Organization/Org-PraxisDrHauser"
* entry[=].resource = Org-PraxisDrHauser

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Comp
InstanceOf: Composition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1301332d-6012-443f-9690-929132b2e155"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference(Pat-2Doc-ChlamydiaTrachomatis-Vct-Deprecated)
* subject.type = "Patient"
* date = "2023-08-05T11:30:00+02:00"
* author = Reference(Org-SanLab)
* author.type = "Organization"
* title = "Laborbericht vom 05.08.2023"
* section.title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section.code = $loinc#18725-2 "Microbiology studies (set)"
* section.entry = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Obs)
* section.entry.type = "Observation"

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-DR
InstanceOf: DiagnosticReport
Usage: #inline
* extension.url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension.valueReference = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Comp)
* extension.valueReference.type = "Composition"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1301332d-6012-443f-9690-929132b2e155"
* basedOn = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-SR)
* basedOn.type = "ServiceRequest"
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference(Pat-2Doc-ChlamydiaTrachomatis-Vct-Deprecated)
* subject.type = "Patient"
* performer = Reference(Org-SanLab)
* performer.type = "Organization"
* specimen = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec)
* specimen.type = "Specimen"
* result = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Obs)
* result.type = "Observation"

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Obs
InstanceOf: Observation
Usage: #inline
* status = #final
* category = $observation-category#laboratory "Laboratory"
* code = $loinc#6349-5 "Chlamydia trachomatis [Presence] in Specimen by Organism specific culture"
* subject = Reference(Pat-2Doc-ChlamydiaTrachomatis-Vct-Deprecated)
* subject.type = "Patient"
* effectiveDateTime = "2023-08-04T08:25:00+02:00"
* performer = Reference(Org-SanLab)
* performer.type = "Organization"
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec)
* specimen.type = "Specimen"

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec
InstanceOf: Specimen
Usage: #inline
* type = $sct#119393003 "Specimen from urethra (specimen)"
* subject = Reference(Pat-2Doc-ChlamydiaTrachomatis-Vct-Deprecated)
* subject.type = "Patient"
* collection.collectedDateTime = "2023-07-29"

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-SR
InstanceOf: ServiceRequest
Usage: #inline
* identifier.value = "7601002331521"
* status = #completed
* intent = #order
* code = $loinc#6349-5 "Chlamydia trachomatis [Presence] in Specimen by Organism specific culture"
* subject = Reference(Pat-2Doc-ChlamydiaTrachomatis-Vct-Deprecated)
* subject.type = "Patient"
* requester = Reference(PR-PeterHauser-3)
* requester.type = "PractitionerRole"
* specimen = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec)
* specimen.type = "Specimen"
