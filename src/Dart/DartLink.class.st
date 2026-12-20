Class {
	#name : 'DartLink',
	#superclass : 'DartSaveableObject',
	#instVars : [
		'requirement',
		'method',
		'methodSelector',
		'methodClass',
		'verificationConfiguration'
	],
	#category : 'Dart',
	#package : 'Dart'
}

{ #category : 'accessing' }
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

	^ method
]

{ #category : 'accessing' }
DartLink >> method: anObject [

	method := anObject
]

{ #category : 'accessing' }
DartLink >> methodClass [

	^ methodClass
]

{ #category : 'accessing' }
DartLink >> methodClass: anObject [

	methodClass := anObject.
	self updateLink
]

{ #category : 'accessing' }
DartLink >> methodSelector [

	^ methodSelector
]

{ #category : 'accessing' }
DartLink >> methodSelector: anObject [

	methodSelector := anObject.
	self updateLink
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
DartLink >> updateLink [

	| findMethod |
	self methodClass ifNil: [ ^ self ].
	self methodSelector ifNil: [ ^ self ].
	findMethod := (self methodClass lookupSelector:
		               self methodSelector asSymbol) ifNil: [
		              ^ Error new signal: 'No method found.' ].
	self method: findMethod
]

{ #category : 'as yet unclassified' }
DartLink >> updateLinkWith: aLink [

	self updateLink.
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
