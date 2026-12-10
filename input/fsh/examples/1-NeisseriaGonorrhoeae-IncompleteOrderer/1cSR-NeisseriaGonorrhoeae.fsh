RuleSet: 1cSR-Order-Content
* identifier.value = "22000938108"
* status = #completed
* intent = #order
* code = $loinc#697-3 "Neisseria gonorrhoeae [Presence] in Urethra by Organism specific culture"

Alias: $1cSR-Order = urn:uuid:da698eb6-b8ee-4168-a7be-4d2edc1ba610
Instance: 1cSR-Order
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* insert 1cSR-Order-Content
* subject = Reference($Pat-001)
* specimen = Reference($1Spec-Specimen)
* requester = Reference($1cPR-KsAbc)

Instance: 1cSR-Order-Standalone
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #example
Title: "1cSR - Order"
Description: "Example for a CH ELM ServiceRequest: Laboratory Order"
* id = "1cSR-Order"
* insert 1cSR-Order-Content
* subject = Reference(Pat-001)
* specimen = Reference(1Spec-Specimen)
* requester = Reference(1cPR-KsAbc)
