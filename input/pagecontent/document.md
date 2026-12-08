This exchange format is defined as a document type that corresponds to a Bundle as a FHIR resource. A Bundle contains a list of entries. The first entry is the Composition, in which all contained entries are then referenced.

### Bundle structure

<div>{% include document.svg %}</div>

*Fig. 2: Schematic document structure of CH EMR*

### Profile 
[CH Emergency Record Bundle](StructureDefinition-ch-emr-bundle.html) definition for the FHIR representation of the emergency record in Switzerland.
[CH Emergency Record Composition](StructureDefinition-ch-emr-composition.html) definition for the FHIR representation of the clinical content of the emergency record in Switzerland.
 

### Advance directives and resuscitation decision

Advance directives and the resuscitation decision (Reanimationsentscheid, REA-Status) are recorded as follows:

* **DocumentReference** ([CH Emergency Record Advance Directive DocumentReference](StructureDefinition-ch-emr-documentreference-advance-directive.html)), in the section Advance Directives (LOINC 42348-3): references the advance directive documents themselves (e.g. Patientenverfügung, ärztliche Notfallanordnung). This is the primary way of recording advance directives in CH EMR.
* **DocumentReference for the ärztliche Notfallanordnung** ([CH Emergency Record Emergency Medical Order DocumentReference](StructureDefinition-ch-emr-documentreference-emergency-medical-order.html)), in the same section: an ärztliche Notfallanordnung (ÄNO, emergency medical order) records the decisions for an emergency, such as the resuscitation decision, that the accountable physician has taken together with the patient or their representative. Unlike a Patientenverfügung, which records the patient's will, it is a medical order. It SHALL conform to this profile, which fixes `type` to LOINC 93037-0 (Portable medical order form) and requires the accountable physician (`Practitioner` or `PractitionerRole`) as `author`.
* **Flag** ([CH Emergency Record Flag Resuscitation Decision](StructureDefinition-ch-emr-flag-resuscitation-decision.html)), in the section Alerts (LOINC 104605-1): records the resulting resuscitation decision (e.g. for attempted cardiopulmonary resuscitation) in coded form so that it can be found at a glance in an emergency. The IPS Advance Directives section is open-sliced, but its entries are restricted to the types Consent and DocumentReference (`Composition.section:sectionAdvanceDirectives.entry` = Reference(Consent | DocumentReference)). A Flag therefore cannot be placed there, so it is an IPS alert ([Flag (IPS)](http://hl7.org/fhir/uv/ips/StructureDefinition-Flag-alert-uv-ips.html)) in the Alerts section, distinguished from the risks to healthcare personnel (`Flag.category` = `safety`) by `Flag.category` = `advance-directive`; its code is bound (extensible) to the [resuscitation status value set](ValueSet-ch-emr-resuscitation-status-vs.html). It points to the advance directive DocumentReference(s) it is based on using the extension [CH EMR Advance Directive Reference](StructureDefinition-ch-emr-advance-directive-reference.html), since FHIR R4 Flag has no element for referencing supporting documents. The resuscitation decision is a medical decision of the accountable physician, who weighs the patient's will together with the medical assessment. The `author` of the Flag is therefore required and restricted to `Practitioner` or `PractitionerRole`: it names the physician accountable for the decision (e.g. the author of the ärztliche Notfallanordnung), not the person or system that entered the data. A patient's own wish regarding resuscitation is recorded in the advance directive (DocumentReference or Consent). If an ärztliche Notfallanordnung exists, the Flag SHOULD reference it. The Flag summarizes the decision; the legally relevant source is the referenced document.
* **Consent** (optional), in the section Advance Directives (LOINC 42348-3), using the Consent slice inherited from the IPS: a Creator whose system records advance directives in structured form MAY include them as Consent, e.g. the resuscitation decision with `Consent.scope` = `adr` and a nested rule `Consent.provision.provision` with `code` = SNOMED CT 89666000 (Cardiopulmonary resuscitation) and `type` = `permit` (for attempted CPR) or `deny` (not for attempted CPR). In FHIR R4, `provision.type` is not permitted in the root rule, hence the nested rule. See the [example Consent](Consent-EX-Consent-Resuscitation.html).

The Flag remains the at-a-glance alert for the resuscitation decision, which Creators and Consumers must support. A Consent is an addition, not an alternative: if the resuscitation decision is known, a Creator SHALL include the Flag also when it includes a Consent, and the Flag SHOULD reference the Consent and the DocumentReference(s) it is based on. A Consumer SHALL be able to rely on the Flag alone and MAY process the Consent.

### Points of attention for implementers

#### Patient.communication.language

The patient's language is important in an emergency situation, as it determines how the treating team can communicate with the patient. For this reason, `Patient.communication.language` carries the following expectations in the [CH Emergency Record Bundle](StructureDefinition-ch-emr-bundle.html) (entry slice `Patient`):

* Creators: SHALL populate `Patient.communication.language` if the information is known (`SHALL:populate-if-known`).
* Consumers: SHALL handle `Patient.communication.language` (`SHALL:handle`) and SHOULD display it (`SHOULD:display`).

These expectations are deliberately expressed on the Bundle entry and not in a dedicated CH EMR Patient profile. The Patient constraints belong in the CH IPS Patient profile, which CH EMR uses unchanged (`$ChIpsPatient`). An additional Patient profile would only add burden for implementers (an extra profile to declare and validate against) and its conformance cannot be checked programmatically, since resources are referenced from several places (e.g. `Composition.subject`) and not only from the Bundle. The same expectations apply to [CH EMR RelatedPerson](StructureDefinition-ch-emr-relatedperson.html), where they are defined on the profile itself.

### Example bundle

A complete example of an [emergency record Bundle](Bundle-EX-Bundle.html) shows the practical implementation of the document structure.

