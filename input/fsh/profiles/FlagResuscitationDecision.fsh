Profile: ChEmrFlagResuscitationDecision
Parent: $IpsFlagAlert
Id: ch-emr-flag-resuscitation-decision
Title: "CH Emergency Record Flag Resuscitation Decision"
Description: "Flag profile for the patient's resuscitation decision (Reanimationsentscheid, REA-Status), e.g. for or not for attempted cardiopulmonary resuscitation. The Flag references the advance directive(s) the decision is based on: the DocumentReference(s) (e.g. Patientenverfügung, ärztliche Notfallanordnung) and, if present, the corresponding Consent(s). The Flag is the at-a-glance alert that Creators and Consumers must support, also when the decision is additionally carried as a Consent."

* extension contains ChEmrAdvanceDirectiveReference named advanceDirective 0..*
* extension[advanceDirective] MS
* extension[advanceDirective] ^short = "Advance directive(s) (DocumentReference or Consent) this resuscitation decision is based on"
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
* author only Reference($ChIpsPractitioner or $ChIpsPractitionerRole or $ChIpsOrganization or $ChIpsPatient)
* author ^type.aggregation = #bundled
