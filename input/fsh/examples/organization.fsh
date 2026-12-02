Instance: Organization-OrdererWithBERUIDB
InstanceOf: ChElmOrganizationOrderer
Usage: #example
Title: "Org: Orderer with BER and UIDB"
Description: "Example for a CH ELM Organization: Orderer"
* name = "Praxis Dr. Hauser"
* address.line = "Hauptstrasse 10"
* address.line.extension[streetName].valueString = "Hauptstrasse"
* address.line.extension[houseNumber].valueString = "10"
* address.city = "Solothurn"
* address.postalCode = "4500"
* identifier[UIDB].system = "urn:oid:2.16.756.5.35"
* identifier[UIDB].value = "CHE109322551"
* identifier[BER].system = "urn:oid:2.16.756.5.45"
* identifier[BER].value = "A62088168"

Alias: $Org-HopitalRegionalSoleil = urn:uuid:b9ccfb84-0f86-43db-9794-35a8f72394b0
Instance: Org-HopitalRegionalSoleil
InstanceOf: ChElmOrganizationOrderer
Usage: #inline
* identifier[BER].system = "urn:oid:2.16.756.5.45"
* identifier[BER].value = "A99086638"
* name = "hôpital régional soleil"
* address.line = "rue des alpes 35"
* address.line.extension[streetName].valueString = "rue des alpes"
* address.line.extension[houseNumber].valueString = "35"
* address.city = "Genève"
* address.postalCode = "1202"

Alias: $Org-KantonsspitalABC = urn:uuid:c00f16e0-c90d-447d-853d-7da323e5a992
Instance: Org-KantonsspitalABC
InstanceOf: ChElmOrganizationOrderer
Usage: #inline
* identifier[BER].system = "urn:oid:2.16.756.5.45"
* identifier[BER].value = "A99684215"
* name = "Kantonsspital ABC"
* address.line = "Aortastrasse 22"
* address.line.extension[streetName].valueString = "Aortastrasse"
* address.line.extension[houseNumber].valueString = "22"
* address.line.extension[postOfficeBoxNumber].valueString = "Postfach 18"
* address.city = "Bern"
* address.postalCode = "3000"

Alias: $Org-LaboratoryJJ = urn:uuid:1a3029c7-e7ee-43de-8be7-51cc8ab2e4f6
Instance: Org-LaboratoryJJ
InstanceOf: ChElmOrganizationLab
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-organization-lab"
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601000435903"
* name = "Laboratory JJ"
* telecom[0].system = #phone
* telecom[=].value = "+41 00 111 11 00"
* telecom[+].system = #email
* telecom[=].value = "info@abc.ch"
* address.use = #work
* address.line = "Lab-Road 14"
* address.city = "Testikon"
* address.postalCode = "3100"
* address.country = "CH"

Alias: $Org-NationalesZentrumFurMeningokokken = urn:uuid:2d001bb7-f207-4074-aae5-572df1e7160b
Instance: Org-NationalesZentrumFurMeningokokken
InstanceOf: ChElmOrganizationLab
Usage: #inline
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601002131193"
* name = "Nationales Zentrum für Meningokokken"

Alias: $Org-SanLabFribourg = urn:uuid:f3ef665e-e095-4b56-b5f2-c759c1650ad1
Instance: Org-SanLabFribourg
InstanceOf: ChElmOrganizationOrderer
Usage: #inline
* identifier[BER].system = "urn:oid:2.16.756.5.45"
* identifier[BER].value = "A99179004"
* name = "SanLab"
* address.line = "rue de l'église 10"
* address.line.extension[streetName].valueString = "rue de l'église"
* address.line.extension[houseNumber].valueString = "10"
* address.city = "Fribourg"
* address.postalCode = "1700"

Alias: $Org-SanLab = urn:uuid:c233dd0e-7536-4b5f-91ac-407277f40742
Instance: Org-SanLab
InstanceOf: ChElmOrganizationLab
Usage: #inline
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601002331470"
* name = "SanLab"
