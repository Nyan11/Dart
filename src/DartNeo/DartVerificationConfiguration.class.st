Class {
	#name : 'DartVerificationConfiguration',
	#superclass : 'Object',
	#instVars : [
		'shouldTraceSubclasses'
	],
	#category : 'DartNeo',
	#package : 'DartNeo'
}

{ #category : 'accessing' }
DartVerificationConfiguration >> afterCodeExecution: aDartVerification [

	
]

{ #category : 'accessing' }
DartVerificationConfiguration >> beforeCodeExecution: aDartVerification [

	
]

{ #category : 'accessing' }
DartVerificationConfiguration >> initialize [

	super initialize.
	shouldTraceSubclasses := true
]

{ #category : 'accessing' }
DartVerificationConfiguration >> isContextValid: aDartVerificaiton [

	aDartVerificaiton receiver class = aDartVerificaiton link methodClass class
		ifTrue: [ ^ true ].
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
