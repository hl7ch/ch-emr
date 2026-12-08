Profile: ChEmrComposition
Parent: $ChIpsComposition
Id: ch-emr-composition
Title: "CH Emergency Record Composition"
Description: "Swiss Emergency Record based on International Patient Summary"

* subject only Reference($ChIpsPatient)
* subject ^type.aggregation = #bundled
* author only Reference($ChIpsPractitioner or $ChIpsPractitionerRole or $ChIpsOrganization or $ChIpsPatient or ChEmrRelatedPerson)
* author ^type.aggregation = #bundled

* section contains
    sectionEmergencyContacts 1..1 and
    sectionCareTeam 0..1 and
    sectionOtherDocuments 0..1

// Immunization
* section[sectionImmunizations].entry[immunization] ^type.aggregation = #bundled

// Device
* section[sectionMedicalDevices].entry[deviceStatement] only Reference(ChEmrDeviceUseStatement)
* section[sectionMedicalDevices].entry[deviceStatement] ^type.aggregation = #bundled

// Medication
* section[sectionMedications].entry[medicationStatementOrRequest] only Reference(ChEmrMedicationStatement)
* section[sectionMedications].entry[medicationStatementOrRequest] ^type.aggregation = #bundled

//Related person
* section[sectionEmergencyContacts].code = $loinc#56864-2
* section[sectionEmergencyContacts].entry ^slicing.discriminator.type = #profile
* section[sectionEmergencyContacts].entry ^slicing.discriminator.path = "resolve()"
* section[sectionEmergencyContacts].entry ^slicing.rules = #open
* section[sectionEmergencyContacts].entry contains relatedPerson 0..*
* section[sectionEmergencyContacts].entry[relatedPerson] only Reference(ChEmrRelatedPerson)
* section[sectionEmergencyContacts].entry[relatedPerson] ^type.aggregation = #bundled

// Care Team
* section[sectionCareTeam].code = $loinc#85847-2
* section[sectionCareTeam].entry ^slicing.discriminator.type = #profile
* section[sectionCareTeam].entry ^slicing.discriminator.path = "resolve()"
* section[sectionCareTeam].entry ^slicing.rules = #open
* section[sectionCareTeam].entry contains
    practitioner 0..* and
    practitionerRole 0..*
* section[sectionCareTeam].entry[practitioner] only Reference($ChIpsPractitioner)
* section[sectionCareTeam].entry[practitioner] ^type.aggregation = #bundled
* section[sectionCareTeam].entry[practitionerRole] only Reference($ChIpsPractitionerRole)
* section[sectionCareTeam].entry[practitionerRole] ^type.aggregation = #bundled


// Advance directive
* section[sectionAdvanceDirectives].code = $loinc#42348-3
* section[sectionAdvanceDirectives].entry ^slicing.discriminator.type = #profile
* section[sectionAdvanceDirectives].entry ^slicing.discriminator.path = "resolve()"
* section[sectionAdvanceDirectives].entry ^slicing.rules = #open
* section[sectionAdvanceDirectives].entry contains advanceDirective 0..*
* section[sectionAdvanceDirectives].entry[advanceDirective] only Reference(ChEmrDocumentReferenceAdvanceDirective)
* section[sectionAdvanceDirectives].entry[advanceDirective] ^type.aggregation = #bundled

// Alerts (IPS Alerts section, LOINC 104605-1): risks to healthcare personnel and resuscitation decision
// (The IPS Advance Directives section is open-sliced, but its entries are typed Reference(Consent | DocumentReference), so a Flag cannot be placed there; the resuscitation decision is carried here.)
// Both Flags derive from the IPS alert Flag, so they are carried in the inherited alertsFlag slice.
* section[sectionAlerts].code = $loinc#104605-1
* section[sectionAlerts].entry[alertsFlag] only Reference(ChEmrFlagRiskToHealthcarePersonnel or ChEmrFlagResuscitationDecision)
* section[sectionAlerts].entry[alertsFlag] MS
* section[sectionAlerts].entry[alertsFlag] ^type.aggregation = #bundled
* section[sectionAlerts].entry[alertsFlag] ^comment = "Risks to healthcare personnel and the resuscitation decision are carried in the re-slices riskToHealthcarePersonnel and resuscitationDecision. The two Flag profiles are distinguished by their fixed Flag.category (safety vs. advance-directive)."
* section[sectionAlerts].entry[alertsFlag] ^extension[$obligation][+].extension[code].valueCode = #SHALL:populate-if-known
* section[sectionAlerts].entry[alertsFlag] ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorCreator
* section[sectionAlerts].entry[alertsFlag] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* section[sectionAlerts].entry[alertsFlag] ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer
* section[sectionAlerts].entry[alertsFlag] ^extension[$obligation][+].extension[code].valueCode = #SHOULD:display
* section[sectionAlerts].entry[alertsFlag] ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer

// Re-slice alertsFlag by profile; Flag.category (safety | advance-directive) makes the two profiles mutually exclusive.
* section[sectionAlerts].entry[alertsFlag] contains
    riskToHealthcarePersonnel 0..* MS and
    resuscitationDecision 0..* MS
* section[sectionAlerts].entry[alertsFlag][riskToHealthcarePersonnel] only Reference(ChEmrFlagRiskToHealthcarePersonnel)
* section[sectionAlerts].entry[alertsFlag][riskToHealthcarePersonnel] ^type.aggregation = #bundled
* section[sectionAlerts].entry[alertsFlag][riskToHealthcarePersonnel] ^short = "Risk to healthcare personnel (Flag.category = safety)"
* section[sectionAlerts].entry[alertsFlag][riskToHealthcarePersonnel] ^comment = "Risks to healthcare personnel are recorded as CH Emergency Record Risk to Healthcare Personnel (http://fhir.ch/ig/ch-emr/StructureDefinition/ch-emr-flag-risk-to-healthcare-personnel)."
* section[sectionAlerts].entry[alertsFlag][resuscitationDecision] only Reference(ChEmrFlagResuscitationDecision)
* section[sectionAlerts].entry[alertsFlag][resuscitationDecision] ^type.aggregation = #bundled
* section[sectionAlerts].entry[alertsFlag][resuscitationDecision] ^short = "Resuscitation decision (Flag.category = advance-directive)"
* section[sectionAlerts].entry[alertsFlag][resuscitationDecision] ^comment = "The resuscitation decision is recorded as a CH Emergency Record Flag Resuscitation Decision (http://fhir.ch/ig/ch-emr/StructureDefinition/ch-emr-flag-resuscitation-decision), which points to the advance directive(s) it is based on. Earlier, no longer valid decisions may be included with Flag.status = inactive."

//OtherDocuments
* section[sectionOtherDocuments].code = $loinc#55108-5
* section[sectionOtherDocuments].entry ^slicing.discriminator.type = #profile
* section[sectionOtherDocuments].entry ^slicing.discriminator.path = "resolve()"
* section[sectionOtherDocuments].entry ^slicing.rules = #open
* section[sectionOtherDocuments].entry contains document 0..*
* section[sectionOtherDocuments].entry[document] only Reference(ChEmrDocumentReference)
* section[sectionOtherDocuments].entry[document] ^type.aggregation = #bundled

// Pregnancy
* section[sectionPregnancyHx].entry[pregnancyStatus] MS
* section[sectionPregnancyHx].entry[pregnancyStatus] ^type.aggregation = #bundled
* section[sectionPregnancyHx].entry[pregnancyStatus] ^extension[$obligation][+].extension[code].valueCode = #SHALL:populate-if-known
* section[sectionPregnancyHx].entry[pregnancyStatus] ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorCreator
* section[sectionPregnancyHx].entry[pregnancyStatus] ^extension[$obligation][+].extension[code].valueCode = #SHALL:handle
* section[sectionPregnancyHx].entry[pregnancyStatus] ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer
* section[sectionPregnancyHx].entry[pregnancyStatus] ^extension[$obligation][+].extension[code].valueCode = #SHOULD:display
* section[sectionPregnancyHx].entry[pregnancyStatus] ^extension[$obligation][=].extension[actor].valueCanonical = $IpsActorConsumer