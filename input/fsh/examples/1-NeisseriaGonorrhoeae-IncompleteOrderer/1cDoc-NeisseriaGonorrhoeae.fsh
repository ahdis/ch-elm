RuleSet: 1cDoc-NeisseriaGonorrhoeae-Content
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:fa3f51bb-22ac-4cba-9e25-482a3bccb00b"
* type = #document
* timestamp = "2023-07-14T16:00:00+02:00"

* entry[Composition].fullUrl = $1cComp-NeisseriaGonorrhoeae
* entry[Composition].resource = 1cComp-NeisseriaGonorrhoeae
* entry[DiagnosticReport].fullUrl = $1cDR-NeisseriaGonorrhoeae
* entry[DiagnosticReport].resource = 1cDR-NeisseriaGonorrhoeae
* entry[Patient].fullUrl = $Pat-001
* entry[Patient].resource = Pat-001
* entry[Observation].fullUrl = $1Obs-NeisseriaGonorrhoeae
* entry[Observation].resource = 1Obs-NeisseriaGonorrhoeae
* entry[Specimen][0].fullUrl = $1Spec-Specimen
* entry[Specimen][=].resource = 1Spec-Specimen
* entry[ServiceRequest][0].fullUrl = $1cSR-Order
* entry[ServiceRequest][=].resource = 1cSR-Order

* entry[PractitionerRole][0].fullUrl = $1cPR-KsAbc
* entry[PractitionerRole][=].resource = 1cPR-KsAbc

* entry[Practitioner][0].fullUrl = $1cPract-KsAbc
* entry[Practitioner][=].resource = 1cPract-KsAbc

* entry[Organization][0].fullUrl = $1Org-Labor
* entry[Organization][=].resource = 1Org-Labor

Instance: 1cDoc-NeisseriaGonorrhoeae
InstanceOf: ChElmDocumentStrict
Usage: #inline
* insert 1cDoc-NeisseriaGonorrhoeae-Content

Instance: 1cDoc-NeisseriaGonorrhoeae-Standalone
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "1cDoc - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM Document: Laboratory Report with minimal orderer information (name, postal code, city)"
* id = "1cDoc-NeisseriaGonorrhoeae"
* insert TestData
* insert 1cDoc-NeisseriaGonorrhoeae-Content
