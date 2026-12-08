Profile: ChEmrDocumentReferenceEmergencyMedicalOrder
Parent: ChEmrDocumentReferenceAdvanceDirective
Id: ch-emr-documentreference-emergency-medical-order
Title: "CH Emergency Record Emergency Medical Order DocumentReference"
Description: "Reference to an ärztliche Notfallanordnung (ÄNO, emergency medical order): the decisions for an emergency, such as the resuscitation decision, that the accountable physician has taken and documented together with the patient or their representative. Unlike a Patientenverfügung, which records the patient's will, the ÄNO is a medical order, so its author is the accountable physician."

* type = $loinc#93037-0
* type ^short = "Portable medical order form (ärztliche Notfallanordnung)"

* author 1..* MS
* author only Reference($ChIpsPractitioner or $ChIpsPractitionerRole)
* author ^short = "Accountable physician who issued the emergency medical order"
* author ^extension[$obligation][+].extension[code].valueCode = #SHALL:populate
* author ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorCreator
* author ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* author ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer
* author ^extension[$obligation][+].extension[code].valueCode = #SHOULD:display
* author ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer
