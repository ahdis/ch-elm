Alias: $Pract-AndreaGasser = urn:uuid:cac75344-6a9e-4a4f-8eb7-b1ab5cffba3e
Instance: Pract-AndreaGasser
InstanceOf: ChElmPractitionerOrderer
Usage: #inline
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601002331470"
* name.family = "Gasser"
* name.given = "Andrea"
* telecom[email].system = #email
* telecom[email].value = "andrea.gasser@sanlab.ch"

Alias: $Pract-MonikaGiacometti = urn:uuid:dc19c4b5-7f94-43eb-9dbe-8259b6790df5
Instance: Pract-MonikaGiacometti
InstanceOf: ChElmPractitionerOrderer
Usage: #inline
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601000234438"
* name.family = "Giacometti"
* name.given = "Monika"
* telecom[phone].system = #phone
* telecom[phone].value = "+41 79 111 44 55"
* telecom[email].system = #email
* telecom[email].value = "m.giacometti@ks-abc.ch"

Alias: $Pract-MusterTestArztName = urn:uuid:b26ed102-b069-4569-942e-cf0249d356fb
Instance: Pract-MusterTestArztName
InstanceOf: ChElmPractitionerOrderer
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-practitioner-orderer"
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601000435903"
* name.family = "Test Arzt Name"
* name.given = "Muster"
* telecom[phone].system = #phone
* telecom[phone].value = "0310000000"
* address.use = #work
* address.line = "Koagulat 55"
* address.city = "Hermaphrodikon"
* address.postalCode = "2222"
* address.country = "CH"

Alias: $PR-AndreaGasser = urn:uuid:3b48e9fd-a997-42bc-9331-e62b5d477be8
Instance: PR-AndreaGasser
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($Pract-AndreaGasser)
* organization = Reference($Org-SanLabFribourg)

Alias: $PR-JeanneMoreau-HopitalRegionalSoleil = urn:uuid:91e76e18-5f7b-453b-a3fe-32eaa06f35af
Instance: PR-JeanneMoreau-HopitalRegionalSoleil
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($Pract-JeanneMoreau)
* organization = Reference($Org-HopitalRegionalSoleil)

Alias: $PR-MonikaGiacometti = urn:uuid:ad0219fd-9e10-40c5-9d32-082437810b91
Instance: PR-MonikaGiacometti
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($Pract-MonikaGiacometti)
* organization = Reference($Org-KantonsspitalABC)

Alias: $PR-MusterTestArztName = urn:uuid:de5efc17-0a48-4d5c-836c-b8dba037d6d9
Instance: PR-MusterTestArztName
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-practitionerrole-orderer"
* practitioner = Reference($Pract-MusterTestArztName)
