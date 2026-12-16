Extension { #name : 'DartRequirementReference' }

{ #category : '*DartRequirementFederation-Serialization' }
DartRequirementReference >> methodChanged: anEvent [

	anEvent = self storeMethod ifFalse: [ ^ self ].
	self storeMethod: anEvent newMethod.
	SystemAnnouncer uniqueInstance unsubscribe: self
]

{ #category : '*DartRequirementFederation-Serialization' }
DartRequirementReference >> stashAccessors [

	<stashAccessors>
	^ {
		  #contents.
		  [ :req |
			  'documentReference: self <1s>' expandMacrosWith:
				  self documentReference storeName ] onlySetOnStash.
		  #requirementNumber }
]

{ #category : '*DartRequirementFederation-Serialization' }
DartRequirementReference >> stashValidationAccessors [

	<stashAccessors>
	self validation ifNil: [ ^ {  } ].
	^ {
		  #validation
		  }
]

{ #category : '*DartRequirementFederation-Serialization' }
DartRequirementReference >> storeIn: aClass [

	| body |
	aClass isClass ifFalse: [
		^ Error signal: 'Class needed but not provided.' ].
	body := '<1s><r><r><t>%<DartRequirement><r><t>^ <2s>'
		        expandMacrosWith: self storeName
		        with: (Stash new serialize: self).
	SystemAnnouncer uniqueInstance unsubscribe: self.
	SystemAnnouncer uniqueInstance weak
		when: MethodAdded , MethodModified , MethodRemoved
		send: #methodChanged:
		to: self.
	aClass classSide
		compile: body
		classified: #'generated-requirement-reference'
]

{ #category : '*DartRequirementFederation-Serialization' }
DartRequirementReference >> storeName [

	| documentRequirementString requirementNumberString |
	requirementNumberString := '0000' , self requirementNumber printString last: 4.
	documentRequirementString := '0000' , self documentReference documentNumber printString last: 4.
	^ 'req_<1s>_<2s>'
		  expandMacrosWith: documentRequirementString
		  with: requirementNumberString
]

{ #category : '*DartRequirementFederation-Serialization' }
DartRequirementReference >> validation [

	^ validation
]

{ #category : '*DartRequirementFederation-Serialization' }
DartRequirementReference >> validation: anObject [

	validation := anObject
]
