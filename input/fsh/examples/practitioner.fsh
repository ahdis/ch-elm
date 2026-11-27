Instance: Pract-AndreaGasser
InstanceOf: ChElmPractitionerOrderer
Usage: #inline
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601002331470"
* name.family = "Gasser"
* name.given = "Andrea"
* telecom[email].system = #email
* telecom[email].value = "andrea.gasser@sanlab.ch"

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

Instance: PR-AndreaGasser
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference(Pract-AndreaGasser)
* organization = Reference(Org-SanLabFribourg)

Instance: PR-JeanneMoreau-HopitalRegionalSoleil
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference(Pract-JeanneMoreau)
* organization = Reference(Org-HopitalRegionalSoleil)

Instance: PR-MonikaGiacometti
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference(Pract-MonikaGiacometti)
* organization = Reference(Org-KantonsspitalABC)

Instance: PR-MusterTestArztName
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-practitionerrole-orderer"
* practitioner = Reference(Pract-MusterTestArztName)
