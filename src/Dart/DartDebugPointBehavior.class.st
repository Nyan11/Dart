Class {
	#name : 'DartDebugPointBehavior',
	#superclass : 'DebugPointMetaBehavior',
	#instVars : [
		'links',
		'isBeforeExecution',
		'pendingVerifications',
		'repository'
	],
	#category : 'Dart-Instrumentation - DebugPoint',
	#package : 'Dart',
	#tag : 'Instrumentation - DebugPoint'
}

{ #category : 'execution' }
DartDebugPointBehavior >> execute [

	self isBeforeExecution ifTrue: [ self executeBefore ] ifFalse: [ self executeAfter ].
	^ true
]

{ #category : 'execution' }
DartDebugPointBehavior >> executeAfter [

	| context receiver arguments value |
	context := (self getArgument: #context).
	arguments := context arguments.
	receiver := context receiver.
	value := context basicSize = 0 ifTrue: [ receiver ] ifFalse: [ context top ].
	self links do: [ :link |
			self
				executeAfterWithReceiver: receiver
				arguments: arguments
				returnValue: value
				link: link ]
]

{ #category : 'execution' }
DartDebugPointBehavior >> executeAfterWithReceiver: receiver arguments: args returnValue: value link: aLink [

	| verification |
	verification := self pendingVerifications
		                at: aLink
		                ifAbsent: [ ^ value ].
	verification returnValue: value.
	(aLink verificationConfiguration isContextValid: verification)
		ifFalse: [ ^ self ].
	verification timeAfterExecution: DateAndTime current asUnixTime.
	aLink verificationConfiguration afterCodeExecution: verification.
	self repository addVerification: verification.
	self pendingVerifications removeKey: aLink
]

{ #category : 'execution' }
DartDebugPointBehavior >> executeBefore [

	| receiver arguments |
	arguments := (self getArgument: #context) arguments.
	receiver := (self getArgument: #context) receiver.
	self links do: [ :link |
			self
				executeBeforeWithReceiver: receiver
				arguments: arguments
				link: link ]
]

{ #category : 'initialization' }
DartDebugPointBehavior >> executeBeforeWithReceiver: receiver arguments: args link: aLink [

	| verification |
	verification := DartVerification new
		                receiver: receiver;
		                arguments: args;
		                link: aLink;
		                yourself.
	(aLink verificationConfiguration isContextValid: verification)
		ifFalse: [ ^ self ].
	verification timeBeforeExecution: DateAndTime current asUnixTime.
	self pendingVerifications at: aLink put: verification.
	aLink verificationConfiguration beforeCodeExecution: verification
]

{ #category : 'initialization' }
DartDebugPointBehavior >> initialize [

	super initialize.
	isBeforeExecution := false
]

{ #category : 'accessing' }
DartDebugPointBehavior >> isBeforeExecution [

	^ isBeforeExecution
]

{ #category : 'accessing' }
DartDebugPointBehavior >> isBeforeExecution: anObject [

	isBeforeExecution := anObject
]

{ #category : 'accessing' }
DartDebugPointBehavior >> links [

	^ links
]

{ #category : 'accessing' }
DartDebugPointBehavior >> links: anObject [

	links := anObject
]

{ #category : 'accessing' }
DartDebugPointBehavior >> pendingVerifications [

	^ pendingVerifications
]

{ #category : 'accessing' }
DartDebugPointBehavior >> pendingVerifications: anObject [

	pendingVerifications := anObject
]

{ #category : 'accessing' }
DartDebugPointBehavior >> repository [

	^ repository
]

{ #category : 'accessing' }
DartDebugPointBehavior >> repository: anObject [

	repository := anObject
]
