Instance: EX-Consent-Resuscitation
InstanceOf: Consent
Usage: #example
Title: "EX-Consent-Resuscitation"
Description: "General example of the resuscitation decision of a Patientenverfügung as Consent (for attempted CPR), carried in addition to the resuscitation Flag"

* status = #active
* scope = $consentscope#adr "Advanced Care Directive"
* category = $consentcategorycodes#acd "Advance Directive"
* patient = Reference(EX-Patient)
* dateTime = "2024-01-15T14:30:00+01:00"
* performer = Reference(EX-Patient)
// Swiss Civil Code (ZGB), Art. 370 ff.: Patientenverfügung
* policy.uri = "https://www.fedlex.admin.ch/eli/cc/24/233_245_233/de#art_370"
* sourceReference = Reference(EX-AdvanceDirective)
// R4: provision.type is not permitted in the root rule, so the decision is a nested rule
* provision.provision[0].type = #permit
* provision.provision[0].code = $sct#89666000
