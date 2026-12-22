Class {
	#name : 'DartValidation',
	#superclass : 'Object',
	#instVars : [
		'unixTime'
	],
	#category : 'Dart-Core',
	#package : 'Dart',
	#tag : 'Core'
}

{ #category : 'initialization' }
DartValidation >> initialize [

	super initialize.
	unixTime := DateAndTime now asUnixTime
]

{ #category : 'initialization' }
DartValidation >> stashAccessors [

	<stashAccessors>
	^ { #unixTime }
]

{ #category : 'accessing' }
DartValidation >> time [

	^ DateAndTime fromUnixTime: self unixTime
]

{ #category : 'accessing' }
DartValidation >> unixTime [

	^ unixTime
]

{ #category : 'accessing' }
DartValidation >> unixTime: anObject [

	unixTime := anObject
]
