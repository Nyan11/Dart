Class {
	#name : 'DartLinkRepositoryTest',
	#superclass : 'TestCase',
	#instVars : [
		'repository',
		'requirement'
	],
	#category : 'DartDynamicLinks-Tests',
	#package : 'DartDynamicLinks-Tests'
}

{ #category : 'as yet unclassified' }
DartLinkRepositoryTest >> repository [

	^ repository
]

{ #category : 'as yet unclassified' }
DartLinkRepositoryTest >> requirement [

	^ requirement
]

{ #category : 'as yet unclassified' }
DartLinkRepositoryTest >> setUp [

	super setUp.
	repository := DartLinkRepository new.
	repository setupForTesting.
	requirement := 'This is a requirement.'
]

{ #category : 'as yet unclassified' }
DartLinkRepositoryTest >> tearDown [

	repository stopTracing.
	super tearDown
]

{ #category : 'as yet unclassified' }
DartLinkRepositoryTest >> testAddLinkToRequirementAndClassWithSelector [

	| linkA linkB objectA objectB |
	linkA := self repository
		         addLinkToRequirement: self requirement
		         andClass: DartMockUpObject
		         withSelector: #testMethod.

	linkB := self repository
		         addLinkToRequirement: self requirement
		         andClass: DartMockUpObjectSubclass
		         withSelector: #testMethod.

	self repository startTracing.
	objectA := DartMockUpObject new.
	objectA testMethod.

	self assert: self repository results size equals: 1.
	self assert: self repository results first object equals: objectA.

	objectB := DartMockUpObjectSubclass new.
	objectB testMethod.

	self assert: self repository results size equals: 3.
	self assert: (self repository results at: 2) object equals: objectB.
	self assert: (self repository results at: 3) object equals: objectB
]

{ #category : 'as yet unclassified' }
DartLinkRepositoryTest >> testAddLinkToRequirementAndMethod [

	| link |
	link := self repository
		        addLinkToRequirement: self requirement
		        andMethod: DartMockUpObject >> #testMethod.
	self assert: link linkedRequirementReference equals: self requirement.
	self
		assert: link linkedMethod
		equals: DartMockUpObject >> #testMethod.
	self assert: link configuration beforeCodeExecution value equals: nil.
	self assert: link configuration afterCodeExecution value equals: nil.
	self assert: link configuration beforeAssertion value.
	self assert: link configuration afterAssertion value.
	self assert: link configuration isTracingReceiver.
	self deny: link configuration isTracingReturnValue
]

{ #category : 'as yet unclassified' }
DartLinkRepositoryTest >> testAddLinkToRequirementAndMethodWithConfiguration [

	| link configuration result |
	configuration := DartLinkConfiguration new
		                 beforeCodeExecution: [ :metadata :receiver :arguments |
			                 metadata at: #a put: true ];
		                 afterCodeExecution: [
			                 :metadata
			                 :receiver
			                 :arguments
			                 :returnValue | metadata at: #b put: true ];
		                 beforeAssertion: [ :metadata :receiver :arguments |
			                 metadata at: #c put: true ];
		                 afterAssertion: [
			                 :metadata
			                 :receiver
			                 :arguments
			                 :returnValue | metadata at: #d put: true ];
		                 traceBehaviorReturnValue;
		                 yourself.
	link := self repository
		        addLinkToRequirement: self requirement
		        andMethod: DartMockUpObject >> #testMethod
		        withConfiguration: configuration.
	self repository startTracing.
	DartMockUpObject new testMethod.
	self assert: self repository results size equals: 1.
	result := self repository results first.
	self assert: result object equals: 42.
	self assert: (result metadata at: #a).
	self assert: (result metadata at: #b).
	self assert: (result metadata at: #c).
	self assert: (result metadata at: #d)
]

{ #category : 'as yet unclassified' }
DartLinkRepositoryTest >> testInstrumentationIsStarted [

	self deny: self repository instrumentationIsStarted.
	self repository startTracing.
	self assert: self repository instrumentationIsStarted.
	self repository stopTracing.
	self deny: self repository instrumentationIsStarted
]

{ #category : 'as yet unclassified' }
DartLinkRepositoryTest >> testResults [

	| object |
	self repository
		addLinkToRequirement: requirement
		andMethod: DartMockUpObject >> #testMethod.

	self repository startTracing.

	self assert: self repository results isEmpty.
	object := DartMockUpObject new.
	object testMethod.
	self assert: self repository results size equals: 1.
	self assert: self repository results first object equals: object.
	self
		assert: self repository results first linkedRequirementReference
		equals: self requirement.
	object
		testMethod;
		testMethod;
		testMethod;
		testMethod.
	self
		assert: self repository results size
		equals: 5
]
