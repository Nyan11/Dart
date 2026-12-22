Class {
	#name : 'DartClassIsLinkedRule',
	#superclass : 'ReAbstractRule',
	#instVars : [
		'links'
	],
	#category : 'Dart-IDE',
	#package : 'Dart',
	#tag : 'IDE'
}

{ #category : 'accessing' }
DartClassIsLinkedRule class >> checksClass [

	^ true
]

{ #category : 'accessing' }
DartClassIsLinkedRule class >> severity [

	^ #information
]

{ #category : 'accessing' }
DartClassIsLinkedRule class >> uniqueIdentifierName [

	^ 'DartMethodIsLinkedRule'
]

{ #category : 'running' }
DartClassIsLinkedRule >> basicCheck: aClass [

	self links: (DartRepository allRepositories flatCollect: [ :each |
			 each linksForClass: aClass ]).
	^ self links isNotEmpty
]

{ #category : 'accessing' }
DartClassIsLinkedRule >> links [

	links ifNil: [ ^ #() ].
	^ links
]

{ #category : 'accessing' }
DartClassIsLinkedRule >> links: anObject [

	links := anObject
]

{ #category : 'accessing' }
DartClassIsLinkedRule >> rationale [

	^ ('I have <1s> link(s) to Dart''s requirements' expandMacrosWith:
		   self links size printString)
	  , ('' join: (self links collect: [ :each |
				    '<r><1s>' expandMacrosWith:
					    each requirement saveMethod printString ]))
]

{ #category : 'accessing' }
DartClassIsLinkedRule >> ruleName [

	^ 'I have <1s> link(s) to Dart''s requirements' expandMacrosWith:
		  self links size printString
]
