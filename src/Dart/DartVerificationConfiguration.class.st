Class {
	#name : 'DartVerificationConfiguration',
	#superclass : 'Object',
	#instVars : [
		'shouldTraceSubclasses'
	],
	#category : 'Dart-Core',
	#package : 'Dart',
	#tag : 'Core'
}

{ #category : 'accessing' }
DartVerificationConfiguration >> afterCodeExecution: aDartVerification [

	Transcript crShow: 'after: ' , aDartVerification asTrascriptString
]

{ #category : 'accessing' }
DartVerificationConfiguration >> beforeCodeExecution: aDartVerification [

	Transcript crShow: 'before: ' , aDartVerification asTrascriptString
]

{ #category : 'accessing' }
DartVerificationConfiguration >> initialize [

	super initialize.
	shouldTraceSubclasses := true
]

{ #category : 'accessing' }
DartVerificationConfiguration >> isContextValid: aDartVerificaiton [

	aDartVerificaiton receiver class = aDartVerificaiton link methodClass ifTrue: [ ^ true ].
	self shouldTraceSubclasses ifFalse: [ ^ false ].
	^ aDartVerificaiton receiver class inheritsFrom:
		  aDartVerificaiton link methodClass
]

{ #category : 'accessing' }
DartVerificationConfiguration >> isDefaultConfiguration [

	^ self shouldTraceSubclasses 
]

{ #category : 'accessing' }
DartVerificationConfiguration >> shouldTraceSubclasses [

	^ shouldTraceSubclasses
]

{ #category : 'accessing' }
DartVerificationConfiguration >> traceExactClass [

	shouldTraceSubclasses := false
]

{ #category : 'accessing' }
DartVerificationConfiguration >> traceSublclasses [

	shouldTraceSubclasses := true
]
