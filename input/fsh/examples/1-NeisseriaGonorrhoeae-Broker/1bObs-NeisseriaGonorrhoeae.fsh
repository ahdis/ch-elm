RuleSet: 1bObs-NeisseriaGonorrhoeae-Content
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#697-3 "Neisseria gonorrhoeae [Presence] in Urethra by Organism specific culture"
* effectiveDateTime = "2023-07-14T11:10:00+02:00"
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"

Alias: $1bObs-NeisseriaGonorrhoeae = urn:uuid:0cb95ccd-fb1e-4546-9601-13a5b28f07ec
Instance: 1bObs-NeisseriaGonorrhoeae
InstanceOf: ChElmObservationResultsLaboratoryMicrobiologyStrict
Usage: #inline
* insert 1bObs-NeisseriaGonorrhoeae-Content
* subject = Reference($Pat-001)
* performer = Reference($1bOrg-Labor)
* specimen = Reference($1bSpec-Specimen)

Instance: 1bObs-NeisseriaGonorrhoeae-Standalone
InstanceOf: ChElmObservationResultsLaboratoryMicrobiologyStrict
Usage: #example
Title: "1bObs - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM Observation Results: Laboratory"
* id = "1bObs-NeisseriaGonorrhoeae"
* insert 1bObs-NeisseriaGonorrhoeae-Content
* subject = Reference(Pat-001)
* performer = Reference(1bOrg-Labor)
* specimen = Reference(1bSpec-Specimen)
