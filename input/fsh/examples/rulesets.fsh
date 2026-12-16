RuleSet: Entry(name)
* entry[+].fullUrl = ${name}
* entry[=].resource = {name}

RuleSet: LabReportCompositionType
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"

// Marks the examples as test data: HTEST "test health data", a purpose of use code in v3-ActReason,
// https://terminology.hl7.org/CodeSystem-v3-ActReason.html. Documents carry it in meta.security,
// DocumentReferences in securityLabel (https://hl7.org/fhir/R4/security-labels.html).
// A contained resource must not have a security label (dom-5). A document that is also contained in a
// DocumentReference therefore has a second instance -Standalone, which is the example and has the label.
RuleSet: TestData
* meta.security = http://terminology.hl7.org/CodeSystem/v3-ActReason#HTEST "test health data"

RuleSet: TestDataLabel
* securityLabel = http://terminology.hl7.org/CodeSystem/v3-ActReason#HTEST "test health data"
