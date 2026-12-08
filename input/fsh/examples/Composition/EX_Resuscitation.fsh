Instance: EX-Resuscitation
InstanceOf: ChEmrFlagResuscitationDecision
Usage: #example
Title: "EX-Resuscitation"
Description: "General example of a resuscitation decision flag (for CPR), based on the advance directive"

* extension[advanceDirective][0].valueReference = Reference(EX-AdvanceDirective)
* extension[advanceDirective][+].valueReference = Reference(EX-Consent-Resuscitation)
* status = #active
* category = $flag-category#advance-directive "Advance Directive"
* code = $sct#450475007
* subject = Reference(EX-Patient)
* period.start = "2025-10-08"
* author = Reference(EX-Practitioner)
