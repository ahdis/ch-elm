RuleSet: 1Obs-NeisseriaGonorrhoeae-Content
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#697-3 "Neisseria gonorrhoeae [Presence] in Urethra by Organism specific culture"
* effectiveDateTime = "2023-07-14T11:10:00+02:00"
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"

Alias: $1Obs-NeisseriaGonorrhoeae = urn:uuid:b0c99d36-c208-4570-aacc-97fc28a8d748
Instance: 1Obs-NeisseriaGonorrhoeae
InstanceOf: ChElmObservationResultsLaboratoryMicrobiologyStrict
Usage: #inline
* insert 1Obs-NeisseriaGonorrhoeae-Content
* subject = Reference($Pat-001)
* performer = Reference($1Org-Labor)
* specimen = Reference($1Spec-Specimen)

Instance: 1Obs-NeisseriaGonorrhoeae-Standalone
InstanceOf: ChElmObservationResultsLaboratoryMicrobiologyStrict
Usage: #example
Title: "1Obs - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM Observation Results: Laboratory"
* id = "1Obs-NeisseriaGonorrhoeae"
* insert 1Obs-NeisseriaGonorrhoeae-Content
* subject = Reference(Pat-001)
* performer = Reference(1Org-Labor)
* specimen = Reference(1Spec-Specimen)
