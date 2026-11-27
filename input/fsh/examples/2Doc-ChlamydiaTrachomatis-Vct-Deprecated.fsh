Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "2Doc - Chlamydia Trachomatis (VCT Deprecated)"
Description: "Laboratory Report collection material in addition to the leading LOINC code and Patient with Patient VCT code, note VCT code is deprecated in name.extension, use identifier"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:45d12e87-7fc8-44ad-9742-890bd4033834"
* type = #document
* timestamp = "2023-08-05T11:30:00+02:00"
* insert Entry(Composition, 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Comp)
* insert Entry(DiagnosticReport, 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-DR)
* insert Entry(Patient, Pat-VCT-Deprecated-Derendingen)
* insert Entry(Observation, 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Obs)
* insert Entry(Specimen, 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec)
* insert Entry(ServiceRequest, 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-SR)
* insert Entry(Organization, Org-SanLab)
* insert Entry(PractitionerRole, PR-PeterHauser)
* insert Entry(Practitioner, Pract-PeterHauser)
* insert Entry(Organization, Org-PeterHauser)

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:45d12e87-7fc8-44ad-9742-890bd4033834"
* status = #final
* insert LabReportCompositionType
* subject = Reference(Pat-VCT-Deprecated-Derendingen)
* subject.type = "Patient"
* date = "2023-08-05T11:30:00+02:00"
* author = Reference(Org-SanLab)
* author.type = "Organization"
* title = "Laborbericht vom 05.08.2023"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Obs)
* section[lab-no-subsections].entry.type = "Observation"

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Comp)
* extension[DiagnosticReportCompositionR5].valueReference.type = "Composition"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:45d12e87-7fc8-44ad-9742-890bd4033834"
* basedOn = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-SR)
* basedOn.type = "ServiceRequest"
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference(Pat-VCT-Deprecated-Derendingen)
* subject.type = "Patient"
* performer = Reference(Org-SanLab)
* performer.type = "Organization"
* specimen = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec)
* specimen.type = "Specimen"
* result = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Obs)
* result.type = "Observation"

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#6349-5 "Chlamydia trachomatis [Presence] in Specimen by Organism specific culture"
* subject = Reference(Pat-VCT-Deprecated-Derendingen)
* subject.type = "Patient"
* effectiveDateTime = "2023-08-04T08:25:00+02:00"
* performer = Reference(Org-SanLab)
* performer.type = "Organization"
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec)
* specimen.type = "Specimen"

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type = $sct#119393003 "Specimen from urethra (specimen)"
* subject = Reference(Pat-VCT-Deprecated-Derendingen)
* subject.type = "Patient"
* collection.collectedDateTime = "2023-07-29"

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Deprecated-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "7601002331521"
* status = #completed
* intent = #order
* code = $loinc#6349-5 "Chlamydia trachomatis [Presence] in Specimen by Organism specific culture"
* subject = Reference(Pat-VCT-Deprecated-Derendingen)
* subject.type = "Patient"
* requester = Reference(PR-PeterHauser)
* requester.type = "PractitionerRole"
* specimen = Reference(2Doc-ChlamydiaTrachomatis-Vct-Deprecated-Spec)
* specimen.type = "Specimen"
