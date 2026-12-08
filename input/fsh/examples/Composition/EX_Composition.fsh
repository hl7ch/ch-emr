Instance: EX-Composition
InstanceOf: ChEmrComposition
Usage: #example
Title: "EX-Composition"
Description: "General composition for the Emergency Record"

* language = #de-CH
* confidentiality.extension.url = "http://fhir.ch/ig/ch-core/StructureDefinition/ch-ext-epr-confidentialitycode"
* confidentiality.extension.valueCodeableConcept = $sct#17621005
* confidentiality = #N

* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:7afc1e97-67f8-49a8-91f5-46af596d0609"

* status = #final
* type = $loinc#60591-5

* subject = Reference(EX-Patient)
* date = "2025-09-10T08:00:00+02:00"

* author = Reference(EX-PractitionerRole)
* title = "Elektronischer Notfallpass - Anna Schmidt"

// Related person section
* section[sectionEmergencyContacts].title = "Notfallkontakte"
* section[sectionEmergencyContacts].code = $loinc#56864-2
* section[sectionEmergencyContacts].text.status = #generated
* section[sectionEmergencyContacts].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Peter Schmidt (Ehemann) +41 44 321 65 87</p></div>"
* section[sectionEmergencyContacts].entry[relatedPerson][0] = Reference(EX-RelatedPerson)

// Care Team section
* section[sectionCareTeam].title = "Behandelnde Gesundheitsfachperson"
* section[sectionCareTeam].code = $loinc#85847-2
* section[sectionCareTeam].text.status = #generated
* section[sectionCareTeam].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Dr. med. Sarah Huber - Gynecologist (GLN: 7601007922000)</p></div>"
* section[sectionCareTeam].entry[practitioner][0] = Reference(EX-Practitioner)

// Medication section
* section[sectionMedications].title = "Medikation"
* section[sectionMedications].code = $loinc#10160-0
* section[sectionMedications].text.status = #generated
* section[sectionMedications].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><ul><li>Metformin 500mg 1-0-1</li></ul></div>"
* section[sectionMedications].entry[medicationStatementOrRequest][0] = Reference(EX-MedicationStatement)

// Immunization section
* section[sectionImmunizations].title = "Impfungen"
* section[sectionImmunizations].code = $loinc#11369-6
* section[sectionImmunizations].text.status = #generated
* section[sectionImmunizations].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><ul><li>COVID-19: 12.09.2024</li></ul></div>"
* section[sectionImmunizations].entry[immunization][0] = Reference(EX-Immunization)

// Allergies section
* section[sectionAllergies].title = "Allergien und Unverträglichkeiten"
* section[sectionAllergies].code = $loinc#48765-2
* section[sectionAllergies].text.status = #generated
* section[sectionAllergies].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><ul><li>Kontrastmittelallergie</li></ul></div>"
* section[sectionAllergies].entry[allergyOrIntolerance][0] = Reference(EX-AllergyIntolerance)

// Problem list section
* section[sectionProblems].title = "Problemliste"
* section[sectionProblems].code = $loinc#11450-4
* section[sectionProblems].text.status = #generated
* section[sectionProblems].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><ul><li>Diabetes mellitus Typ 2</li></ul></div>"
* section[sectionProblems].entry[problem][0] = Reference(EX-Condition)

// Advance directive and emergency medical directive section
* section[sectionAdvanceDirectives].title = "Patientenverfügung und Ärztliche Notfallanordnungen"
* section[sectionAdvanceDirectives].code = $loinc#42348-3
* section[sectionAdvanceDirectives].text.status = #generated
* section[sectionAdvanceDirectives].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Patientenverfügung:</p><ul><li>Patientenverfügung im Schlafzimmer</li><li>Reanimation: ja (gemäss Patientenverfügung)</li></ul></div>"
* section[sectionAdvanceDirectives].entry[advanceDirective][0] = Reference(EX-AdvanceDirective)
* section[sectionAdvanceDirectives].entry[advanceDirectivesConsent][0] = Reference(EX-Consent-Resuscitation)

// Alerts section: resuscitation decision and risk to healthcare personnel
* section[sectionAlerts].title = "Warnhinweise"
* section[sectionAlerts].code = $loinc#104605-1
* section[sectionAlerts].text.status = #generated
* section[sectionAlerts].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Reanimationsstatus:</p><ul><li>For attempted cardiopulmonary resuscitation (gemäss Patientenverfügung)</li></ul><p>Risiken für Behandelnde:</p><ul><li>Viral hepatitis type B</li></ul></div>"
* section[sectionAlerts].entry[alertsFlag][0] = Reference(EX-Resuscitation)
* section[sectionAlerts].entry[alertsFlag][+] = Reference(EX-RiskToHealthcarePersonnel)

// Document references section
* section[sectionOtherDocuments].title = "Andere Dokumente"
* section[sectionOtherDocuments].code = $loinc#55108-5
* section[sectionOtherDocuments].text.status = #generated
* section[sectionOtherDocuments].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><ul><li>Organspendeausweis: Organspendeausweis ist im Portemonnaie</li></ul></div>"
* section[sectionOtherDocuments].entry[document][0] = Reference(EX-DocumentReferences)

// Medical devices section
* section[sectionMedicalDevices].title = "Implantate"
* section[sectionMedicalDevices].code = $loinc#46264-8
* section[sectionMedicalDevices].text.status = #generated
* section[sectionMedicalDevices].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Implantate:</p><ul><li>Herzschrittmacher</li></ul></div>"
* section[sectionMedicalDevices].entry[deviceStatement][0] = Reference(EX-DeviceUseStatement)

// Pregnancy section
* section[sectionPregnancyHx].title = "Schwangerschaft"
* section[sectionPregnancyHx].code = $loinc#10162-6
* section[sectionPregnancyHx].text.status = #generated
* section[sectionPregnancyHx].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><p>Schwangerschaft:</p><ul><li>Ja</li></ul></div>"
* section[sectionPregnancyHx].entry[pregnancyStatus][0] = Reference(EX-Pregnancy)



// Functional status (disabilities)
* section[sectionFunctionalStatus].title = "Funktionsstatus"
* section[sectionFunctionalStatus].code = $loinc#47420-5
* section[sectionFunctionalStatus].text.status = #generated
* section[sectionFunctionalStatus].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'><ul><li>Demenz</li><li>Gehbehinderung</li></ul></div>"
* section[sectionFunctionalStatus].entry[disability][0] = Reference(EX-Condition-CognitiveDisability)
* section[sectionFunctionalStatus].entry[disability][1] = Reference(EX-Condition-PhysicalDisability)
