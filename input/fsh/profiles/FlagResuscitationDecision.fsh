Profile: ChEmrFlagResuscitationDecision
Parent: $IpsFlagAlert
Id: ch-emr-flag-resuscitation-decision
Title: "CH Emergency Record Flag Resuscitation Decision"
Description: "Flag profile for the patient's resuscitation decision (Reanimationsentscheid, REA-Status), e.g. for or not for attempted cardiopulmonary resuscitation. The resuscitation decision is a medical decision that the accountable physician takes, taking into account the patient's will and the medical assessment; it is typically documented in an ärztliche Notfallanordnung. The author of the Flag is therefore the accountable physician (Practitioner or PractitionerRole). The Flag references the advance directive(s) the decision is based on: the DocumentReference(s) (the ärztliche Notfallanordnung, if one exists, and e.g. the Patientenverfügung) and, if present, the corresponding Consent(s). The Flag is the at-a-glance alert that Creators and Consumers must support, also when the decision is additionally carried as a Consent."

* extension contains ChEmrAdvanceDirectiveReference named advanceDirective 0..*
* extension[advanceDirective] MS
* extension[advanceDirective] ^short = "Advance directive(s) (DocumentReference or Consent) this resuscitation decision is based on"
* extension[advanceDirective] ^comment = "If the decision is documented in an ärztliche Notfallanordnung, the Flag SHOULD reference its DocumentReference (CH Emergency Record Emergency Medical Order DocumentReference)."
* extension[advanceDirective] ^extension[$obligation][+].extension[code].valueCode = #SHALL:populate-if-known
* extension[advanceDirective] ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorCreator
* extension[advanceDirective] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* extension[advanceDirective] ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer
* extension[advanceDirective] ^extension[$obligation][+].extension[code].valueCode = #SHOULD:display
* extension[advanceDirective] ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer

* status MS
* category 1..1 MS
* category = $flag-category#advance-directive "Advance Directive"
* category ^short = "Advance Directive: distinguishes the resuscitation decision from other alert Flags"

* code 1..1 MS
* code from ChEmrResuscitationStatusVS (extensible)
* code ^short = "Resuscitation decision (e.g. for CPR, not for CPR)"
* code ^extension[$obligation][+].extension[code].valueCode = #SHALL:populate-if-known
* code ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorCreator
* code ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* code ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer
* code ^extension[$obligation][+].extension[code].valueCode = #SHOULD:display
* code ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer

* subject only Reference($ChIpsPatient)
* subject ^type.aggregation = #bundled
* period MS
* period ^short = "Period during which the resuscitation decision is valid"
* author 1..1 MS
* author only Reference($ChIpsPractitioner or $ChIpsPractitionerRole)
* author ^type.aggregation = #bundled
* author ^short = "Accountable physician who took the resuscitation decision"
* author ^comment = "The physician accountable for the decision, e.g. the author of the ärztliche Notfallanordnung, not the person or system that entered the data. A patient's own wish regarding resuscitation is recorded in the advance directive (DocumentReference or Consent), not as the author of this Flag."
* author ^extension[$obligation][+].extension[code].valueCode = #SHALL:populate
* author ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorCreator
* author ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* author ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer
* author ^extension[$obligation][+].extension[code].valueCode = #SHOULD:display
* author ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer
