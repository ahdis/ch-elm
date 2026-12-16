Instance: 1c-DocumentReferenceStrict
InstanceOf: PublishDocumentReferenceStrict
Usage: #example
Title: "Publish 1cDoc-NeisseriaGonorrhoeae (Strict)"
Description: "Reporting Neisseria Gonorhoeae with minimal orderer information (name, plz, city)"
* insert TestDataLabel
* contained = 1cDoc-NeisseriaGonorrhoeae
* status = #current
* identifier[0].system = "urn:ietf:rfc:3986"
* identifier[0].value = "urn:uuid:fa3f51bb-22ac-4cba-9e25-482a3bccb00b"
* content.attachment.language = #de-CH
* content.attachment.url = "#1cDoc-NeisseriaGonorrhoeae" 