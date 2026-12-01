Class {
	#name : 'DartLinkRepository',
	#superclass : 'Object',
	#instVars : [
		'instrumentationIsStarted',
		'backendClass',
		'links',
		'dynamicLinkExecutionResults',
		'federation'
	],
	#category : 'DartDynamicLinks',
	#package : 'DartDynamicLinks'
}

{ #category : 'adding' }
DartLinkRepository >> addDynamicLinkExecutionResult: arg1 [

	self dynamicLinkExecutionResults add: arg1
]

{ #category : 'actions' }
DartLinkRepository >> addLinkToRequirement: aRequirementReference andBehavior: aBehaviour [

	^ self
		  addLinkToRequirement: aRequirementReference
		  andBehavior: aBehaviour
		  withConfiguration: self defaultConfiguration
]

{ #category : 'actions' }
DartLinkRepository >> addLinkToRequirement: arg1 andBehavior: arg2 withConfiguration: arg3 [

	| tmp1 tmp2 tmp4 tmp6 |
	tmp4 := self backendClass new.
	tmp4 linkRepository: self.
	tmp2 := tmp4 yourself.
	tmp6 := DartLink new.
	tmp6
		backend: tmp2;
		linkedRequirementReference: arg1;
		linkedBehavior: arg2.
	tmp1 := tmp6 configuration: arg3.
	self links add: tmp1.
	self instrumentationIsStarted ifTrue: [ tmp1 startInstrumentation ].
	^ tmp1
]

{ #category : 'accessing' }
DartLinkRepository >> backendClass [

	^ backendClass
]

{ #category : 'accessing' }
DartLinkRepository >> backendClass: anObject [

	backendClass := anObject
]

{ #category : 'initialization' }
DartLinkRepository >> defaultBackendClass [

	^ DartDynamicLinkMpBackend
]

{ #category : 'actions' }
DartLinkRepository >> defaultConfiguration [

	^ DartLinkConfiguration new
]

{ #category : 'initialization' }
DartLinkRepository >> dynamicLinkExecutionResults [

	^ dynamicLinkExecutionResults
]

{ #category : 'accessing' }
DartLinkRepository >> federation [

	^ federation
]

{ #category : 'accessing' }
DartLinkRepository >> federation: anObject [

	federation := anObject
]

{ #category : 'initialization' }
DartLinkRepository >> initialize [

	super initialize.
	instrumentationIsStarted := false.
	links := OrderedCollection new.
	dynamicLinkExecutionResults := OrderedCollection new.
	backendClass := self defaultBackendClass
]

{ #category : 'accessing' }
DartLinkRepository >> instrumentationIsStarted [

	^ instrumentationIsStarted
]

{ #category : 'accessing' }
DartLinkRepository >> instrumentationIsStarted: anObject [

	instrumentationIsStarted := anObject
]

{ #category : 'as yet unclassified' }
DartLinkRepository >> links [

	^ links
]

{ #category : 'initialization' }
DartLinkRepository >> results [

	^ dynamicLinkExecutionResults
]

{ #category : 'actions' }
DartLinkRepository >> startDynamicTracing [

	self instrumentationIsStarted: true.
	self links do: [ :arg1 | arg1 startDynamicTracing ]
]

{ #category : 'actions' }
DartLinkRepository >> stopDynamicTracing [

	self instrumentationIsStarted: false.
	self links do: [ :arg1 | arg1 stopDynamicTracing ]
]
