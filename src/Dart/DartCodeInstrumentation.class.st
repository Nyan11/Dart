Class {
	#name : 'DartCodeInstrumentation',
	#superclass : 'Object',
	#instVars : [
		'isStarted',
		'isTesting',
		'repository'
	],
	#category : 'Dart-Core',
	#package : 'Dart',
	#tag : 'Core'
}

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> initialize [

	super initialize.
	isStarted := false.
	isTesting := false.
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> isStarted [

	^ isStarted
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> isTesting [

	^ isTesting
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> isTesting: aBoolean [

	isTesting := aBoolean
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> openAlertDialog [

	SpAlertDialog new
		title: 'Instrumentation is Started';
		label:
			'You are not allowed to modify the Pharo environment while the code is instrumented. Disable the instrumentation by clicking: Stop.';
		acceptLabel: 'Stop';
		onAccept: [ self stopCodeInstrumentation ];
		openModal
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> privateStart [

	self subclassResponsibility
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> privateStop [

	self subclassResponsibility
]

{ #category : 'accessing' }
DartCodeInstrumentation >> repository [

	^ repository
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> repository: anObject [

	repository := anObject
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> startCodeInstrumentation [

	self isTesting ifTrue: [ ^ self ].
	isStarted := true.
	self privateStart.
	self openAlertDialog
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> stopCodeInstrumentation [

	self privateStop.
	isStarted := false
]
