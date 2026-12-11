Alias: $Pract-Orderer-B = urn:uuid:cac75344-6a9e-4a4f-8eb7-b1ab5cffba3e
Instance: Pract-Orderer-B
InstanceOf: ChElmPractitionerOrderer
Usage: #inline
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601999999042"
* name.family = "Gasser"
* name.given = "Andrea"
* telecom[email].system = #email
* telecom[email].value = "andrea.gasser@sanlab.example"

RuleSet: Pract-Orderer-FamilyName
* name.family = "Giacometti"

RuleSet: Pract-Orderer-Content
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601999999028"
* insert Pract-Orderer-FamilyName
* name.given = "Monika"
* telecom[phone].system = #phone
* telecom[phone].value = "+41 78 999 00 12"
* telecom[email].system = #email
* telecom[email].value = "m.giacometti@ks-abc.example"

Alias: $Pract-Orderer = urn:uuid:dc19c4b5-7f94-43eb-9dbe-8259b6790df5
Instance: Pract-Orderer
InstanceOf: ChElmPractitionerOrderer
Usage: #inline
* insert Pract-Orderer-Content

Alias: $Pract-Orderer-C = urn:uuid:b26ed102-b069-4569-942e-cf0249d356fb
Instance: Pract-Orderer-C
InstanceOf: ChElmPractitionerOrderer
Usage: #inline
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601999999103"
* name.family = "Test Arzt Name"
* name.given = "Muster"
* telecom[phone].system = #phone
* telecom[phone].value = "+41 78 999 00 14"
* address.use = #work
* address.line = "Teststrasse 55"
* address.city = "Solothurn"
* address.postalCode = "4500"
* address.country = "CH"

Alias: $PR-Orderer-B = urn:uuid:3b48e9fd-a997-42bc-9331-e62b5d477be8
Instance: PR-Orderer-B
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($Pract-Orderer-B)
* organization = Reference($Org-Orderer-Lab)

Alias: $PR-Orderer-Hospital-B = urn:uuid:91e76e18-5f7b-453b-a3fe-32eaa06f35af
Instance: PR-Orderer-Hospital-B
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($Pract-Orderer-Hospital-B)
* organization = Reference($Org-Hospital-B)

Alias: $PR-Orderer = urn:uuid:ad0219fd-9e10-40c5-9d32-082437810b91
Instance: PR-Orderer
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($Pract-Orderer)
* organization = Reference($Org-Hospital)

Alias: $PR-Orderer-C = urn:uuid:de5efc17-0a48-4d5c-836c-b8dba037d6d9
Instance: PR-Orderer-C
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($Pract-Orderer-C)

Alias: $PR-Orderer-Practice = urn:uuid:ab07665c-4238-4b0a-a967-beea7bfb9481
Instance: PR-Orderer-Practice
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($Pract-Orderer-Practice)
* organization = Reference($Org-Practice)

Instance: PR-Orderer-Practice-Standalone
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #example
Title: "PR - Peter Hauser @ Praxis Dr. Hauser"
Description: "Example for a CH ELM PractitionerRole: Orderer"
* id = "PR-PeterHauser"
* practitioner = Reference(Pract-Orderer-Practice-Standalone)
* organization = Reference(Org-Practice-Standalone)

RuleSet: Pract-Orderer-Practice-Content
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601999999011"
* name.family = "Hauser"
* name.given = "Peter"
* telecom[0].system = #email
* telecom[=].value = "peter.hauser@hauserpraxis.example"
* telecom[+].system = #phone
* telecom[=].value = "+41 78 999 00 11"

Alias: $Pract-Orderer-Practice = urn:uuid:27da1129-6c3f-48f0-b4a7-b1b7de3b6f5c
Instance: Pract-Orderer-Practice
InstanceOf: ChElmPractitionerOrderer
Usage: #inline
* insert Pract-Orderer-Practice-Content

Instance: Pract-Orderer-Practice-Standalone
InstanceOf: ChElmPractitionerOrderer
Usage: #example
Title: "Pract - Peter Hauser"
Description: "Example for a CH ELM Practitioner: Orderer"
* id = "Pract-PeterHauser"
* insert Pract-Orderer-Practice-Content

Alias: $PR-Orderer-Hospital-B-Department = urn:uuid:8cdaad83-5316-475a-9c7d-a1fb6ae90a2f
Instance: PR-Orderer-Hospital-B-Department
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($Pract-Orderer-Hospital-B)
* organization = Reference($Org-Hospital-B-Department)

Instance: PR-Orderer-Hospital-B-Department-Standalone
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #example
Title: "PR - Jeanne Moreau @ Hôpital régional soleil"
Description: "Example for a CH ELM PractitionerRole: Orderer"
* id = "PR-JeanneMoreau"
* practitioner = Reference(Pract-Orderer-Hospital-B-Standalone)
* organization = Reference(Org-Hospital-B-Department-Standalone)

RuleSet: Pract-Orderer-Hospital-B-Content
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601999999035"
* name.family = "Moreau"
* name.given = "Jeanne"
* telecom[0].system = #email
* telecom[=].value = "jm@hr-soleil.example"
* telecom[+].system = #phone
* telecom[=].value = "+41 78 999 00 13"

Alias: $Pract-Orderer-Hospital-B = urn:uuid:da551209-64c2-432a-82f7-8bbbc57c75a2
Instance: Pract-Orderer-Hospital-B
InstanceOf: ChElmPractitionerOrderer
Usage: #inline
* insert Pract-Orderer-Hospital-B-Content

Instance: Pract-Orderer-Hospital-B-Standalone
InstanceOf: ChElmPractitionerOrderer
Usage: #example
Title: "Pract - Jeanne Moreau"
Description: "Example for a CH ELM Practitioner: Orderer"
* id = "Pract-JeanneMoreau"
* insert Pract-Orderer-Hospital-B-Content
