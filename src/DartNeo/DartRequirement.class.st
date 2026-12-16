Class {
	#name : 'DartRequirement',
	#superclass : 'DartSaveableObject',
	#instVars : [
		'contents',
		'source',
		'requirementNumber',
		'validation'
	],
	#category : 'DartNeo',
	#package : 'DartNeo'
}

{ #category : 'accessing' }
DartRequirement >> contents [

	^ contents
]

{ #category : 'accessing' }
DartRequirement >> contents: anObject [

	contents := anObject
]

{ #category : 'testing' }
DartRequirement >> isRequirementValidated [

	^ self validation isNotNil
]

{ #category : 'testing' }
DartRequirement >> isSimilarTo: aRequirement [
	
	aRequirement ifNil: [ ^ false ].
	(aRequirement requirementNumber = self requirementNumber) ifFalse: [ ^ false ].
	^ (aRequirement source isSimilarTo: self source)
]

{ #category : 'accessing' }
DartRequirement >> requirementNumber [

	^ requirementNumber
]

{ #category : 'accessing' }
DartRequirement >> requirementNumber: anObject [

	requirementNumber := anObject
]

{ #category : 'as yet unclassified' }
DartRequirement >> saveName [

	| sourceString requirementNumberString |
	requirementNumberString := '0000'
	                           , self requirementNumber printString
		                           last: 4.
	sourceString := self source saveName.
	^ 'req_<1s>_<2s>'
		  expandMacrosWith: sourceString
		  with: requirementNumberString
]

{ #category : 'as yet unclassified' }
DartRequirement >> savePragma [

	^ #DartRequirement
]

{ #category : 'accessing' }
DartRequirement >> source [

	^ source
]

{ #category : 'accessing' }
DartRequirement >> source: anObject [

	source := anObject
]

{ #category : 'as yet unclassified' }
DartRequirement >> stashAccessors [

	<stashAccessors>
	| accessors |
	accessors := OrderedCollection new.
	accessors add: #requirementNumber.
	accessors add: #contents.
	accessors add:
		[ :req | 'source: self <1s>' expandMacrosWith: req source saveName ]
			onlySetOnStash.
	self validation ifNotNil: [ accessors add: #validation ].
	^ accessors
]

{ #category : 'accessing' }
DartRequirement >> validate [

	validation := DartValidation new.
	self saveOn: self saveMethod methodClass instanceSide
]

{ #category : 'accessing' }
DartRequirement >> validation [

	^ validation
]

{ #category : 'accessing' }
DartRequirement >> validation: anObject [

	validation := anObject
]
