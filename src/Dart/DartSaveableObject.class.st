Class {
	#name : 'DartSaveableObject',
	#superclass : 'Object',
	#instVars : [
		'saveMethod'
	],
	#category : 'Dart-Core',
	#package : 'Dart',
	#tag : 'Core'
}

{ #category : 'initialization' }
DartSaveableObject >> initialize [

	super initialize.
	self initializeSaveMethod.
]

{ #category : 'initialization' }
DartSaveableObject >> initializeSaveMethod [

	| possibleSaveMethod context |
	context := thisContext.
	self flag: #TODO. "Not cool method for finding the source method."
	1 to: 20 do: [ :i |
			context sender ifNil: [ ^ self ].
			possibleSaveMethod := context sender method.
			(possibleSaveMethod hasPragmaNamed: self savePragma) ifTrue: [
					self saveMethod: possibleSaveMethod.
					^ self ].
			context := context sender ]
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
