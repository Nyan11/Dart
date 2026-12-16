Class {
	#name : 'DartLinkNeo',
	#superclass : 'DartSaveableObject',
	#instVars : [
		'requirement',
		'method',
		'methodSelector',
		'methodClass',
		'verificationConfiguration'
	],
	#category : 'DartNeo',
	#package : 'DartNeo'
}

{ #category : 'accessing' }
DartLinkNeo >> initialize [

	super initialize.
	verificationConfiguration := DartVerificationConfiguration new
]

{ #category : 'testing' }
DartLinkNeo >> isSimilarTo: aDartLinkNeo [

	(aDartLinkNeo requirement isSimilarTo: self requirement) ifFalse: [ ^ false ].
	aDartLinkNeo methodClass = self methodClass ifFalse: [ ^ false ].
	^ aDartLinkNeo methodSelector = self methodSelector
]

{ #category : 'accessing' }
DartLinkNeo >> method [

	^ method
]

{ #category : 'accessing' }
DartLinkNeo >> method: anObject [

	method := anObject
]

{ #category : 'accessing' }
DartLinkNeo >> methodClass [

	^ methodClass
]

{ #category : 'accessing' }
DartLinkNeo >> methodClass: anObject [

	methodClass := anObject.
	self updateLink
]

{ #category : 'accessing' }
DartLinkNeo >> methodSelector [

	^ methodSelector
]

{ #category : 'accessing' }
DartLinkNeo >> methodSelector: anObject [

	methodSelector := anObject.
	self updateLink
]

{ #category : 'accessing' }
DartLinkNeo >> requirement [

	^ requirement
]

{ #category : 'accessing' }
DartLinkNeo >> requirement: anObject [

	requirement := anObject
]

{ #category : 'as yet unclassified' }
DartLinkNeo >> saveName [

	^ 'link_<1s>_<2s>_<3s>'
		  expandMacrosWith: self requirement saveName
		  with: self methodClass instanceSide printString asLowercase
		  with: self methodSelector asString
]

{ #category : 'as yet unclassified' }
DartLinkNeo >> savePragma [

	^ #DartLink
]

{ #category : 'accessing' }
DartLinkNeo >> stashAccessors [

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
DartLinkNeo >> updateLink [

	| findMethod |
	self methodClass ifNil: [ ^ self ].
	self methodSelector ifNil: [ ^ self ].
	findMethod := (self methodClass lookupSelector:
		               self methodSelector asSymbol) ifNil: [
		              ^ Error new signal: 'No method found.' ].
	self method: findMethod
]

{ #category : 'as yet unclassified' }
DartLinkNeo >> updateLinkWith: aLink [

	self updateLink.
	self verificationConfiguration: aLink verificationConfiguration
]

{ #category : 'accessing' }
DartLinkNeo >> verificationConfiguration [

	^ verificationConfiguration
]

{ #category : 'accessing' }
DartLinkNeo >> verificationConfiguration: anObject [

	verificationConfiguration := anObject
]
