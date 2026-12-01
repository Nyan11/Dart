Class {
	#name : 'DartLinkRepository',
	#superclass : 'Object',
	#instVars : [
		'instrumentationIsStarted',
		'backend',
		'links',
		'results',
		'federation'
	],
	#category : 'DartDynamicLinks',
	#package : 'DartDynamicLinks'
}

{ #category : 'actions' }
DartLinkRepository >> addLinkToRequirement: aRequirementReference andBehavior: aBehaviour [

	^ self
		  addLinkToRequirement: aRequirementReference
		  andBehavior: aBehaviour
		  withConfiguration: self defaultConfiguration
]

{ #category : 'actions' }
DartLinkRepository >> addLinkToRequirement: aRequirementReference andBehavior: aBehaviour withConfiguration: aConfiguration [

	| link |
	link := DartLink new
		        linkedRequirementReference: aRequirementReference;
		        linkedBehavior: aBehaviour;
		        configuration: aConfiguration;
		        yourself.
	self links add: link.
	^ link
]

{ #category : 'adding' }
DartLinkRepository >> addResult: aDartLinkResult [

	self results add: aDartLinkResult
]

{ #category : 'accessing' }
DartLinkRepository >> backend [

	^ backend
]

{ #category : 'accessing' }
DartLinkRepository >> backend: aDartLinkRepositoryBackend [

	backend := aDartLinkRepositoryBackend.
	aDartLinkRepositoryBackend linkRepository: self.
]

{ #category : 'as yet unclassified' }
DartLinkRepository >> behaviorDictionary [

	| dictionary |
	dictionary := Dictionary new.
	self links do: [ :link |
		dictionary at: link linkedBehavior ifPresent: [ :col | col add: link ] ifAbsentPut: [ OrderedCollection with: link ].
	].
	^ dictionary
]

{ #category : 'initialization' }
DartLinkRepository >> defaultBackendClass [

	^ DartDynamicLinkMpBackend
]

{ #category : 'actions' }
DartLinkRepository >> defaultConfiguration [

	^ DartLinkConfiguration new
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
	results := OrderedCollection new.

	self backend: self defaultBackendClass new
]

{ #category : 'accessing' }
DartLinkRepository >> instrumentationIsStarted [

	^ self backend instrumentationIsStarted
]

{ #category : 'as yet unclassified' }
DartLinkRepository >> links [

	^ links
]

{ #category : 'initialization' }
DartLinkRepository >> results [

	^ results
]

{ #category : 'actions' }
DartLinkRepository >> startTracing [

	self backend startTracing
]

{ #category : 'actions' }
DartLinkRepository >> stopTracing [

	self backend stopTracing
]
