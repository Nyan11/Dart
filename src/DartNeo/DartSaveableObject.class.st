Class {
	#name : 'DartSaveableObject',
	#superclass : 'Object',
	#instVars : [
		'saveMethod'
	],
	#category : 'DartNeo',
	#package : 'DartNeo'
}

{ #category : 'initialization' }
DartSaveableObject >> initialize [

	| possibleSaveMethod |
	super initialize.

	possibleSaveMethod := thisContext sender sender method.
	(possibleSaveMethod hasPragmaNamed: self savePragma) ifTrue: [
		self saveMethod: possibleSaveMethod ]
]

{ #category : 'as yet unclassified' }
DartSaveableObject >> saveFinish: anEvent [

	anEvent = self saveMethod ifFalse: [ ^ self ].
	self saveMethod: anEvent newMethod.
	SystemAnnouncer uniqueInstance unsubscribe: self
]

{ #category : 'accessing' }
DartSaveableObject >> saveMethod [

	^ saveMethod
]

{ #category : 'accessing' }
DartSaveableObject >> saveMethod: anObject [

	saveMethod := anObject
]

{ #category : 'as yet unclassified' }
DartSaveableObject >> saveName [

	^ self subclassResponsibility
]

{ #category : 'as yet unclassified' }
DartSaveableObject >> saveOn: aClass [

	| body |
	aClass isClass ifFalse: [
		^ Error signal: 'Class needed but not provided.' ].
	body := '<1s><r><r><t>%<<2s>><r><t>^ <3s>'
		        expandMacrosWith: self saveName
		        with: self savePragma
		        with: (Stash new serialize: self).
	SystemAnnouncer uniqueInstance unsubscribe: self.
	SystemAnnouncer uniqueInstance weak
		when: MethodModified
		send: #saveFinish:
		to: self.
	aClass classSide
		compile: body
		classified: ('generated-' , self savePragma asLowercase) asSymbol
]

{ #category : 'as yet unclassified' }
DartSaveableObject >> savePragma [

	^ self subclassResponsibility
]
