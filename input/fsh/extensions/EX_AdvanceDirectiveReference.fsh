Extension: ChEmrAdvanceDirectiveReference
Id: ch-emr-advance-directive-reference
Title: "CH EMR Advance Directive Reference"
Description: "Links a Flag to the advance directive(s) the flagged information is based on, either as DocumentReference (the directive document) or as Consent (a structured representation of the directive). FHIR R4 Flag has no element for referencing supporting information, so this extension is used."
* ^context[0].type = #element
* ^context[0].expression = "Flag"
* value[x] only Reference(ChEmrDocumentReferenceAdvanceDirective or Consent)
