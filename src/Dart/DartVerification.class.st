Class {
	#name : 'DartVerification',
	#superclass : 'Object',
	#instVars : [
		'link',
		'receiver',
		'arguments',
		'returnValue',
		'timeBeforeExecution',
		'timeAfterExecution'
	],
	#category : 'Dart-Core',
	#package : 'Dart',
	#tag : 'Core'
}

{ #category : 'accessing' }
DartVerification >> arguments [

	^ arguments
]

{ #category : 'accessing' }
DartVerification >> arguments: anObject [

	arguments := anObject
]

{ #category : 'converting' }
DartVerification >> asTrascriptString [

	^ 'r: ', receiver printString, ' - a: ' , arguments printString , ' - rv: ' , returnValue printString
]

{ #category : 'accessing' }
DartVerification >> link [

	^ link
]

{ #category : 'accessing' }
DartVerification >> link: anObject [

	link := anObject
]

{ #category : 'accessing' }
DartVerification >> receiver [

	^ receiver
]

{ #category : 'accessing' }
DartVerification >> receiver: anObject [

	receiver := anObject
]

{ #category : 'accessing' }
DartVerification >> requirement [

	^ self link requirement
]

{ #category : 'accessing' }
DartVerification >> returnValue [

	^ returnValue
]

{ #category : 'accessing' }
DartVerification >> returnValue: anObject [

	returnValue := anObject
]

{ #category : 'accessing' }
DartVerification >> time [
	^ 'toto'
]

{ #category : 'accessing' }
DartVerification >> timeAfterExecution [

	^ timeAfterExecution
]

{ #category : 'accessing' }
DartVerification >> timeAfterExecution: anObject [

	timeAfterExecution := anObject
]

{ #category : 'accessing' }
DartVerification >> timeBeforeExecution [

	^ timeBeforeExecution
]

{ #category : 'accessing' }
DartVerification >> timeBeforeExecution: anObject [

	timeBeforeExecution := anObject
]

{ #category : 'as yet unclassified' }
DartVerification >> timeOfExecutionInMs [

	^ (self timeAfterExecution - self timeBeforeExecution) asDuration asMilliSeconds
]
