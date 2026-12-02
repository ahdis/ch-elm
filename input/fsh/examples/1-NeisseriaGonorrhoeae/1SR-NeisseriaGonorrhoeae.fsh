RuleSet: 1SR-Order-Content
* identifier.value = "22000938108"
* status = #completed
* intent = #order
* code = $loinc#697-3 "Neisseria gonorrhoeae [Presence] in Urethra by Organism specific culture"

Alias: $1SR-Order = urn:uuid:0886cde6-69a8-4537-b5a3-97be430629e4
Instance: 1SR-Order
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* insert 1SR-Order-Content
* subject = Reference($Pat-001)
* specimen = Reference($1Spec-Specimen)
* requester = Reference($1PR-KsAbc)

Instance: 1SR-Order-Standalone
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #example
Title: "1SR - Order"
Description: "Example for a CH ELM ServiceRequest: Laboratory Order"
* id = "1SR-Order"
* insert 1SR-Order-Content
* subject = Reference(Pat-001)
* specimen = Reference(1Spec-Specimen)
* requester = Reference(1PR-KsAbc)

