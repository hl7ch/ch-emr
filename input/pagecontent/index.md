### Introduction
The **emergency record** contains all the important medical information needed in situations in which quick access or a quick overview of medical data is required. For example, in cases of unconsciousness, language barriers or limited health literacy.   
The emergency record combines key administrative and clinical data such as patient details, emergency contacts, medication, allergies, vaccinations, implants, diagnose, CPR status and references to living wills and other relevant documents.

The CH EMR implementation guide describes the FHIR representation of the electronic emergency record in Switzerland. It is dependent on [CH Core](http://fhir.ch/ig/ch-core/index.html) and [CH Term](http://fhir.ch/ig/ch-term/index.html), which describe the Swiss-specific context, particularly in relation to the Swiss Electronic Patient Record (EPR).   
This implementation guide is based on the concept for the exchange format of the electronic emergency record ([de](https://www.e-health-suisse.ch/upload/documents/Konzept_eNotfallpass_DE.pdf), [fr](https://www.e-health-suisse.ch/upload/documents/Konzept_Notfallpass_FR.pdf)).

<div markdown="1" class="stu-note">

This implementation guide is under STU ballot by [HL7 Switzerland](https://www.hl7.ch/de/) from August 4th, 2026 until end of 2026.   
Please add your feedback via the ‘Propose a change’-link in the footer on the page where you have comments.

[Changelog](changelog.html) with significant changes, open and closed issues.

</div>

**Download**: You can download this implementation guide in the [npm package format](https://confluence.hl7.org/display/FHIR/NPM+Package+Specification) from [here](../package.tgz).


### Dependencies Overview
The CH EMR (Emergency Record) implementation guide builds upon several Swiss FHIR specifications. The following diagram illustrates the relationships between these implementation guides:

<div>{% include dependencies.svg %}</div>

*Fig. 1: Schematic representation of the dependency mechanism of the implementation guides*

The **CH EMR** is primarily derived from the [CH IPS (International Patient Summary)](https://fhir.ch/ig/ch-ips/index.html), which provides the foundational clinical profiles for patient summaries in Switzerland. CH IPS itself is based on the international [IPS UV](https://hl7.org/fhir/uv/ips/) specification by HL7, ensuring cross-border interoperability.

Both CH EMR and CH IPS depend on [CH Core](https://fhir.ch/ig/ch-core/index.html), which defines the Swiss-specific base profiles (e.g. patient, practitioner, organization) including Swiss identifiers such as AHV, GLN and EPR-SPID. [CH Term](https://fhir.ch/ig/ch-term/index.html) provides the shared Swiss terminologies, value sets and code systems used across all Swiss FHIR implementation guides.

For the medication content, CH EMR additionally depends on [CH EMED](https://fhir.ch/ig/ch-emed/index.html), the Swiss eMedikation specification. CH EMR's Medication Statement reuses the CH EMED dosage profiles (`ch-emed-dosage` and `ch-emed-dosage-split`) so that dosing schedules in the Emergency Record follow the same structure as the rest of the Swiss eMedikation ecosystem.

Where CH IPS profiles were available and applicable, CH EMR profiles inherit from them (e.g. Patient, Medication, AllergyIntolerance, Condition, Immunization). For emergency-specific content not covered by IPS, such as the resuscitation decision, emergency contacts, risks to healthcare personnel and disabilities, CH EMR defines its own profiles based on CH Core or FHIR base resources.

### Must Support and Obligations

CH EMR follows the [Must Support and Obligations](https://hl7.org/fhir/uv/ips/STU2/Must-Support-and-Obligations.html) approach of the [IPS IG](https://hl7.org/fhir/uv/ips/) (hl7.fhir.uv.ips 2.0.0), which is imported as a dependency. The actors and the meaning of the obligation codes are defined there and are deliberately not repeated in this implementation guide, to avoid duplication and conflicts in future versions. In contrast to CH IPS, which does not flag additional elements as must support, CH EMR marks the elements that are relevant for an emergency record as must support and adds the corresponding obligations.

The following actors and obligations are used:

{:class="table table-bordered"}
| Actor | Obligation | Meaning |
|-------|------------|---------|
| [Creator](https://hl7.org/fhir/uv/ips/STU2/ActorDefinition-Creator.html) | `SHALL:populate-if-known` | The creating system populates the element if the information is known. |
| [Consumer](https://hl7.org/fhir/uv/ips/STU2/ActorDefinition-Consumer.html) | `SHALL:handle` | The receiving system processes the element without failing and without losing the information. |
| [Consumer](https://hl7.org/fhir/uv/ips/STU2/ActorDefinition-Consumer.html) | `SHOULD:display` | The receiving system should display the element to the user. |

The exact definitions are those of the IPS IG. The obligations are shown on the individual profile pages of this implementation guide.

### Objective

The emergency report is designed to give medical professionals quick and structured access to a patient's most important medical information in emergency situations. However, this medical information can also be used in unforeseen patient contacts where, for example, language barriers exist or health literacy is limited.

### Content scope

#### Core units

* **Patient information**: Demographic data and contact information
* **Emergency contacts**: Family and trusted persons
* **Care Team**: Treating Health care professional
* **Current medication**: Information and dosage of medications 
* **Vaccinations**: Current vaccinations
* **Allergies and intolerances**: Known allergic reactions and intolerances
* **Alerts**: Resuscitation decision and risks to healthcare personnel emanating from the patient (e.g. communicable disease), carried in the IPS Alerts section
* **Problem list**: Diagnoses and problems
* **Advance directive**: Information on advance directives or medical directives.
* **Other documents**: Other documents like organ donor cards
* **Implants**: Medical devices
* **Pregnancy**: Current pregnancy information
* **Functional status**: Disabilities (see [Disabilities](#disabilities))

#### Disabilities

The CH EMR Composition has no dedicated sections for disabilities. A disability is recorded as a Condition (CH IPS Condition) in the IPS section Functional Status (LOINC 47420-5), entry slice `disability`.

The value sets [Cognitive disability types](ValueSet-ch-emr-cognitive-disability-types-vs.html) and [Physical disability types](ValueSet-ch-emr-physical-disability-types-vs.html) are not bound to any element. They are implementer help: when a system finds a Condition in the functional status section, it can check whether the Condition.code is contained in one of these value sets to classify the disability as cognitive or physical and render it accordingly for users.

#### Profiles

The Implementation Guide defines the following main profiles:

{:class="table table-bordered"}
| Profile | Description | Parent |
|---------|-------------|--------|
| [CH Emergency Record Bundle](StructureDefinition-ch-emr-bundle.html) | Bundle profile for Emergency Record. | [CH IPS Document](http://fhir.ch/ig/ch-ips/StructureDefinition-ch-ips-document.html) |
| [CH Emergency Record Composition](StructureDefinition-ch-emr-composition.html) | Swiss Emergency Record based on International Patient Summary. | [CH IPS Composition](http://fhir.ch/ig/ch-ips/StructureDefinition-ch-ips-composition.html) |
| [CH Emergency Record Device Use Statement](StructureDefinition-ch-emr-deviceusestatement.html) | Use of an implanted device in the Emergency Record. | [IPS DeviceUseStatement](http://hl7.org/fhir/uv/ips/StructureDefinition-DeviceUseStatement-uv-ips.html) |
| [CH Emergency Record Device](StructureDefinition-ch-emr-device.html) | Device profile for implants in the Emergency Record. | [IPS Device](http://hl7.org/fhir/uv/ips/StructureDefinition-Device-uv-ips.html) |
| [CH Emergency Record RelatedPerson](StructureDefinition-ch-emr-relatedperson.html) | RelatedPerson profile for emergency contacts and family members in the Emergency Record. | [CH Core RelatedPerson](http://fhir.ch/ig/ch-core/StructureDefinition-ch-core-relatedperson.html) |
| [CH Emergency Record Flag Resuscitation Decision](StructureDefinition-ch-emr-flag-resuscitation-decision.html) | Flag profile for the patient's resuscitation decision (Reanimationsentscheid, REA-Status), referencing the underlying advance directive(s). | [IPS Flag (alert)](http://hl7.org/fhir/uv/ips/StructureDefinition-Flag-alert-uv-ips.html) |
| [CH Emergency Record Advance Directive DocumentReference](StructureDefinition-ch-emr-documentreference-advance-directive.html) | Reference to advance directives and emergency medical orders. | [CH Core DocumentReference](http://fhir.ch/ig/ch-core/StructureDefinition-ch-core-documentreference.html) |
| [CH Emergency Record Emergency Medical Order DocumentReference](StructureDefinition-ch-emr-documentreference-emergency-medical-order.html) | Reference to an ärztliche Notfallanordnung (emergency medical order), authored by the accountable physician. | [CH Emergency Record Advance Directive DocumentReference](StructureDefinition-ch-emr-documentreference-advance-directive.html) |
| [CH Emergency Record Risk to Healthcare Personnel](StructureDefinition-ch-emr-flag-risk-to-healthcare-personnel.html) | Risk to healthcare personnel emanating from the patient (e.g. communicable disease). | [IPS Flag (alert)](http://hl7.org/fhir/uv/ips/StructureDefinition-Flag-alert-uv-ips.html) |
| [CH Emergency Record DocumentReference](StructureDefinition-ch-emr-documentreference.html) | DocumentReference profile for information on documents in the Emergency Record. | [CH Core DocumentReference](http://fhir.ch/ig/ch-core/StructureDefinition-ch-core-documentreference.html) |
| [CH Emergency Record MedicationStatement](StructureDefinition-ch-emr-medicationstatement.html) | MedicationStatement profile for medication in the Emergency Record. | [CH IPS MedicationStatement](http://fhir.ch/ig/ch-ips/StructureDefinition-ch-ips-medicationstatement.html) |
 
### IP Statements
This document is licensed under Creative Commons "No Rights Reserved" ([CC0](https://creativecommons.org/publicdomain/zero/1.0/)).

HL7®, HEALTH LEVEL SEVEN®, FHIR® and the FHIR <img src="icon-fhir-16.png" style="float: none; margin: 0px; padding: 0px; vertical-align: bottom"/>&reg; are trademarks owned by Health Level Seven International, registered with the United States Patent and Trademark Office.

This implementation guide contains and references intellectual property owned by third parties ("Third Party IP"). Acceptance of these License Terms does not grant any rights with respect to Third Party IP. The licensee alone is responsible for identifying and obtaining any necessary licenses or authorizations to utilize Third Party IP in connection with the specification or otherwise.

{% include ip-statements.xhtml %}

### Cross Version Analysis

{% include cross-version-analysis.xhtml %}

### Dependency Table

{% include dependency-table.xhtml %}

### Globals Table

{% include globals-table.xhtml %}
