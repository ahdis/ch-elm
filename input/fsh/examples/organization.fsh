Instance: Organization-OrdererWithBERUIDB
InstanceOf: ChElmOrganizationOrderer
Usage: #example
Title: "Org: Orderer with BER and UIDB"
Description: "Example for a CH ELM Organization: Orderer"
* identifier[UIDB].system = "urn:oid:2.16.756.5.35"
* identifier[UIDB].value = "CHE999999996"
* insert Org-Practice-Content

RuleSet: Org-Hospital-B-Content
* identifier[BER].system = "urn:oid:2.16.756.5.45"
* identifier[BER].value = "A77777777"
* name = "Hôpital régional soleil"
* address.line = "Place de Cornavin 7"
* address.line.extension[streetName].valueString = "Place de Cornavin"
* address.line.extension[houseNumber].valueString = "7"
* address.city = "Genève"
* address.postalCode = "1201"

Alias: $Org-Hospital-B = urn:uuid:b9ccfb84-0f86-43db-9794-35a8f72394b0
Instance: Org-Hospital-B
InstanceOf: ChElmOrganizationOrderer
Usage: #inline
* insert Org-Hospital-B-Content

RuleSet: Org-Hospital-Content
* identifier[BER].system = "urn:oid:2.16.756.5.45"
* identifier[BER].value = "A88888888"
* name = "Kantonsspital ABC"
* address.line = "Bahnhofplatz 10"
* address.line.extension[streetName].valueString = "Bahnhofplatz"
* address.line.extension[houseNumber].valueString = "10"
* address.line.extension[postOfficeBoxNumber].valueString = "18"
* address.city = "Bern"
* address.postalCode = "3011"

Alias: $Org-Hospital = urn:uuid:c00f16e0-c90d-447d-853d-7da323e5a992
Instance: Org-Hospital
InstanceOf: ChElmOrganizationOrderer
Usage: #inline
* insert Org-Hospital-Content

Alias: $Org-Lab-B = urn:uuid:1a3029c7-e7ee-43de-8be7-51cc8ab2e4f6
Instance: Org-Lab-B
InstanceOf: ChElmOrganizationLab
Usage: #inline
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601999999066"
* name = "Laboratory JJ"
* telecom[0].system = #phone
* telecom[=].value = "+41 78 999 00 21"
* telecom[+].system = #email
* telecom[=].value = "info@abc.example"
* address.use = #work
* address.line = "Bahnhofplatz 10"
* address.city = "Bern"
* address.postalCode = "3011"
* address.country = "CH"

Alias: $Org-ReferenceLab = urn:uuid:2d001bb7-f207-4074-aae5-572df1e7160b
Instance: Org-ReferenceLab
InstanceOf: ChElmOrganizationLab
Usage: #inline
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601999999073"
* name = "Nationales Zentrum für Meningokokken"

RuleSet: Org-Lab-Name
* name = "SanLab"

RuleSet: Org-Lab-Content
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601999999059"
* insert Org-Lab-Name

Alias: $Org-Orderer-Lab = urn:uuid:f3ef665e-e095-4b56-b5f2-c759c1650ad1
Instance: Org-Orderer-Lab
InstanceOf: ChElmOrganizationOrderer
Usage: #inline
* identifier[BER].system = "urn:oid:2.16.756.5.45"
* identifier[BER].value = "A66666666"
* insert Org-Lab-Name
* address.line = "Place de l'Hôtel-de-Ville 3"
* address.line.extension[streetName].valueString = "Place de l'Hôtel-de-Ville"
* address.line.extension[houseNumber].valueString = "3"
* address.city = "Fribourg"
* address.postalCode = "1700"

Alias: $Org-Lab = urn:uuid:c233dd0e-7536-4b5f-91ac-407277f40742
Instance: Org-Lab
InstanceOf: ChElmOrganizationLab
Usage: #inline
* insert Org-Lab-Content

RuleSet: Org-Practice-Content
* name = "Praxis Dr. Hauser"
* identifier[BER].system = "urn:oid:2.16.756.5.45"
* identifier[BER].value = "A99999999"
* address.line = "Centralbahnstrasse 10"
* address.line.extension[streetName].valueString = "Centralbahnstrasse"
* address.line.extension[houseNumber].valueString = "10"
* address.city = "Basel"
* address.postalCode = "4051"

Alias: $Org-Practice = urn:uuid:cf67b8f0-48e3-4f36-b787-762e31adf5f7
Instance: Org-Practice
InstanceOf: ChElmOrganizationOrderer
Usage: #inline
* insert Org-Practice-Content

Instance: Org-Practice-Standalone
InstanceOf: ChElmOrganizationOrderer
Usage: #example
Title: "Org - Praxis Dr. Hauser"
Description: "Example for a CH ELM Organization: Orderer"
* id = "Org-PeterHauser"
* insert Org-Practice-Content

RuleSet: Org-Hospital-B-Department-Content
* extension[department].valueString = "Médecine interne"
* insert Org-Hospital-B-Content

Alias: $Org-Hospital-B-Department = urn:uuid:cd8cc21b-1d06-406e-af73-cf70a81c8316
Instance: Org-Hospital-B-Department
InstanceOf: ChElmOrganizationOrderer
Usage: #inline
* insert Org-Hospital-B-Department-Content

Instance: Org-Hospital-B-Department-Standalone
InstanceOf: ChElmOrganizationOrderer
Usage: #example
Title: "Org - Hôpital régional soleil"
Description: "Example for a CH ELM Organization: Orderer"
* id = "Org-JeanneMoreau"
* insert Org-Hospital-B-Department-Content
