Class {
	#name : 'DartLink',
	#superclass : 'DartSaveableObject',
	#instVars : [
		'requirement',
		'methodSelector',
		'methodClass',
		'verificationConfiguration'
	],
	#category : 'Dart-Core',
	#package : 'Dart',
	#tag : 'Core'
}

{ #category : 'initialization' }
DartLink >> initialize [

	super initialize.
	verificationConfiguration := DartVerificationConfiguration new
]

{ #category : 'testing' }
DartLink >> isSimilarTo: aDartLinkNeo [

	(aDartLinkNeo requirement isSimilarTo: self requirement) ifFalse: [ ^ false ].
	aDartLinkNeo methodClass = self methodClass ifFalse: [ ^ false ].
	^ aDartLinkNeo methodSelector = self methodSelector
]

{ #category : 'accessing' }
DartLink >> method [

	^ (self methodClass lookupSelector: self methodSelector asSymbol)
		  ifNil: [ Error new signal: 'No method found.' ]
]

{ #category : 'accessing' }
DartLink >> methodClass [

	^ methodClass
]

{ #category : 'accessing' }
DartLink >> methodClass: anObject [

	methodClass := anObject
]

{ #category : 'accessing' }
DartLink >> methodSelector [

	^ methodSelector
]

{ #category : 'accessing' }
DartLink >> methodSelector: anObject [

	methodSelector := anObject
]

{ #category : 'accessing' }
DartLink >> requirement [

	^ requirement
]

{ #category : 'accessing' }
DartLink >> requirement: anObject [

	requirement := anObject
]

{ #category : 'as yet unclassified' }
DartLink >> saveName [

	^ 'link_<1s>_<2s>_<3s>'
		  expandMacrosWith: self requirement saveName
		  with: self methodClass instanceSide printString asLowercase
		  with: (self methodSelector asString copyReplaceAll: ':' with: '')
]

{ #category : 'as yet unclassified' }
DartLink >> savePragma [

	^ #DartLink
]

{ #category : 'accessing' }
DartLink >> stashAccessors [

	<stashAccessors>
	| accessors |
	accessors := OrderedCollection new.
	accessors add: #methodClass.
	accessors add: #methodSelector.
	accessors add: [ :link |
		'requirement: self <1s>' expandMacrosWith: link requirement saveName ]
			onlySetOnStash.
	^ accessors
]

{ #category : 'as yet unclassified' }
DartLink >> updateLinkWith: aLink [

	self methodSelector: aLink methodSelector.
	self methodClass: aLink methodClass.
	self verificationConfiguration: aLink verificationConfiguration
]

{ #category : 'accessing' }
DartLink >> verificationConfiguration [

	^ verificationConfiguration
]

{ #category : 'accessing' }
DartLink >> verificationConfiguration: anObject [

	verificationConfiguration := anObject
]
