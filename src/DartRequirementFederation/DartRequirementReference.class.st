Class {
	#name : 'DartRequirementReference',
	#superclass : 'Object',
	#instVars : [
		'contents',
		'requirementCollector',
		'documentReference',
		'requirementNumber',
		'storeMethod',
		'validation'
	],
	#category : 'DartRequirementFederation',
	#package : 'DartRequirementFederation'
}

{ #category : 'comparing' }
DartRequirementReference >> = anObject [
	"Answer whether the receiver and anObject represent the same object."

	self == anObject ifTrue: [ ^ true ].
	self class = anObject class ifFalse: [ ^ false ].
	^ storeMethod = anObject storeMethod
]

{ #category : 'accessing' }
DartRequirementReference >> contents [

	^ contents
]

{ #category : 'accessing' }
DartRequirementReference >> contents: anObject [

	contents := anObject
]

{ #category : 'accessing' }
DartRequirementReference >> documentReference [

	^ documentReference
]

{ #category : 'accessing' }
DartRequirementReference >> documentReference: anObject [

	documentReference := anObject
]

{ #category : 'comparing' }
DartRequirementReference >> hash [
	"Answer an integer value that is related to the identity of the receiver."

	^ storeMethod hash
]

{ #category : 'initialization' }
DartRequirementReference >> initialize [

	| possibleStoreMethod |
	super initialize.
	possibleStoreMethod := thisContext sender sender method.
	(possibleStoreMethod hasPragmaNamed: #DartRequirement) ifTrue: [
		self storeMethod: possibleStoreMethod ]
]

{ #category : 'testing' }
DartRequirementReference >> isDocumentReference [

	^ false
]

{ #category : 'testing' }
DartRequirementReference >> isRequirementReference [

	^ true
]

{ #category : 'testing' }
DartRequirementReference >> isRequirementValidated [

	^ self validation isNotNil
]

{ #category : 'accessing' }
DartRequirementReference >> requirementCollector [

	^ requirementCollector
]

{ #category : 'accessing' }
DartRequirementReference >> requirementCollector: anObject [

	requirementCollector := anObject
]

{ #category : 'accessing' }
DartRequirementReference >> requirementNumber [

	^ requirementNumber
]

{ #category : 'accessing' }
DartRequirementReference >> requirementNumber: anObject [

	requirementNumber := anObject
]

{ #category : 'sav' }
DartRequirementReference >> saveName [

	| documentRequirementString requirementNumberString |
	requirementNumberString := '0000'
	                           , self requirementNumber printString
		                           last: 4.
	documentRequirementString := '0000'
	                             ,
	                             self documentReference documentNumber
		                             printString last: 4.
	^ 'req_<1s>_<2s>'
		  expandMacrosWith: documentRequirementString
		  with: requirementNumberString
]

{ #category : 'as yet unclassified' }
DartRequirementReference >> saveOn: aClass [

	| body |
	aClass isClass ifFalse: [
		^ Error signal: 'Class needed but not provided.' ].
	body := '<1s><r><r><t>%<DartRequirement><r><t>^ <2s>'
		        expandMacrosWith: self saveName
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

{ #category : 'accessing' }
DartRequirementReference >> storeMethod [

	^ storeMethod
]

{ #category : 'accessing' }
DartRequirementReference >> storeMethod: anObject [

	storeMethod := anObject
]

{ #category : 'accessing' }
DartRequirementReference >> unvalidate [

	validation := nil.
	self storeIn: self storeMethod methodClass instanceSide.
]

{ #category : 'accessing' }
DartRequirementReference >> validate [

	validation := DartRequirementValidation new.
	self storeIn: self storeMethod methodClass instanceSide.
]
