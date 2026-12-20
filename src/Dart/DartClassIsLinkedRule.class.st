Class {
	#name : 'DartClassIsLinkedRule',
	#superclass : 'ReAbstractRule',
	#instVars : [
		'links'
	],
	#category : 'Dart',
	#package : 'Dart'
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

	^ ('I''m linked to <1s> requirement(s)' expandMacrosWith:
		   self links size printString) , ('' join:
		  (self links collect: [ :each |
			   '<r><1s>' expandMacrosWith:
				   each requirement saveMethod printString ]))
]

{ #category : 'accessing' }
DartClassIsLinkedRule >> ruleName [

	^ 'I''m linked to <1s> requirement(s)' expandMacrosWith:
		  self links size printString
]
