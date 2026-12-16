Class {
	#name : 'DartLinkNeo',
	#superclass : 'DartSaveableObject',
	#instVars : [
		'requirement',
		'method',
		'methodSelector',
		'methodClass'
	],
	#category : 'DartNeo',
	#package : 'DartNeo'
}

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
	self updateMethod
]

{ #category : 'accessing' }
DartLinkNeo >> methodSelector [

	^ methodSelector
]

{ #category : 'accessing' }
DartLinkNeo >> methodSelector: anObject [

	methodSelector := anObject.
	self updateMethod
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
	^ {
		  #methodClass.
		  #methodSelector.
		  [ :link | 'requirement: self <1s>' expandMacrosWith: link requirement saveName ]
			onlySetOnStash. }
]

{ #category : 'as yet unclassified' }
DartLinkNeo >> updateMethod [

	| findMethod |
	self methodClass ifNil: [ ^ self ].
	self methodSelector ifNil: [ ^ self ].
	findMethod := (self methodClass lookupSelector:
		               self methodSelector asSymbol) ifNil: [
		              ^ Error new signal: 'No method found.' ].
	self method: findMethod
]
