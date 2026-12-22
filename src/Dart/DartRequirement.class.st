Class {
	#name : 'DartRequirement',
	#superclass : 'DartSaveableObject',
	#instVars : [
		'contents',
		'source',
		'validation',
		'uuid'
	],
	#category : 'Dart-Core',
	#package : 'Dart',
	#tag : 'Core'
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
	aRequirement uuid = self uuid ifFalse: [
		^ false ].
	aRequirement source ifNil: [ ^ self source isNil ].
	self source ifNil: [ ^ false ].
	^ aRequirement source isSimilarTo: self source
]

{ #category : 'as yet unclassified' }
DartRequirement >> saveName [

	| sourceString requirementNumberString |
	requirementNumberString := self uuid asString asLowercase copyReplaceAll: '-' with: '' ..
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
	accessors add: #uuid.
	accessors add: #contents.
	accessors add:
		[ :req | 'source: self <1s>' expandMacrosWith: req source saveName ]
			onlySetOnStash.
	self validation ifNotNil: [ accessors add: #validation ].
	^ accessors
]

{ #category : 'accessing' }
DartRequirement >> uuid [

	^ uuid
]

{ #category : 'accessing' }
DartRequirement >> uuid: anObject [

	uuid := anObject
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
