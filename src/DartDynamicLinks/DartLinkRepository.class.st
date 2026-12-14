Class {
	#name : 'DartLinkRepository',
	#superclass : 'Object',
	#instVars : [
		'instrumentationIsStarted',
		'backend',
		'links',
		'results',
		'federation',
		'storeMethod'
	],
	#category : 'DartDynamicLinks',
	#package : 'DartDynamicLinks'
}

{ #category : 'actions' }
DartLinkRepository >> addLinkToRequirement: aRequirementReference andClass: aClass [

	^ self
		  addLinkToRequirement: aRequirementReference
		  andClass: aClass
		  withConfiguration: self defaultConfiguration
]

{ #category : 'actions' }
DartLinkRepository >> addLinkToRequirement: aRequirementReference andClass: aClass withConfiguration: aConfiguration [

	| link method |
	method := (aClass lookupSelector: #initialize) ifNil: [
		          ^ Error new signal: 'No method found.' ].
	link := DartLink new
		        linkedRequirementReference: aRequirementReference;
		        linkedBehavior: method;
		        linkedClass: aClass;
		        configuration: aConfiguration;
		        yourself.
	self links add: link.
	^ link
]

{ #category : 'actions' }
DartLinkRepository >> addLinkToRequirement: aRequirementReference andClass: aClass withSelector: aSelector [

	^ self
		  addLinkToRequirement: aRequirementReference
		  andClass: aClass
		  withSelector: aSelector
		  withConfiguration: self defaultConfiguration
]

{ #category : 'actions' }
DartLinkRepository >> addLinkToRequirement: aRequirementReference andClass: aClass withSelector: aSelector withConfiguration: aConfiguration [

	| link method |
	method := (aClass lookupSelector: aSelector) ifNil: [
		          ^ Error new signal: 'No method found.' ].
	link := DartLink new
		        linkedRequirementReference: aRequirementReference;
		        linkedBehavior: method;
		        linkedClass: aClass;
		        configuration: aConfiguration;
		        yourself.
	self links add: link.
	^ link
]

{ #category : 'actions' }
DartLinkRepository >> addLinkToRequirement: aRequirementReference andMethod: aMethod [

	^ self
		  addLinkToRequirement: aRequirementReference
		  andMethod: aMethod
		  withConfiguration: self defaultConfiguration
]

{ #category : 'actions' }
DartLinkRepository >> addLinkToRequirement: aRequirementReference andMethod: aMethod withConfiguration: aConfiguration [

	^ self
		  addLinkToRequirement: aRequirementReference
		  andClass: aMethod methodClass
		  withSelector: aMethod selector
		  withConfiguration: aConfiguration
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

{ #category : 'as yet unclassified' }
DartLinkRepository >> documentDictionary [

	| dictionary |
	dictionary := Dictionary new.
	self federation requirementReferences do: [ :req |
			dictionary
				at: req documentReference
				ifPresent: [ :col | col add: req ]
				ifAbsentPut: [ OrderedCollection with: req ] ].
	^ dictionary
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


	| possibleStoreMethod |
	super initialize.
	instrumentationIsStarted := false.
	links := OrderedCollection new.
	results := OrderedCollection new.

	self backend: self defaultBackendClass new.
	
	possibleStoreMethod := thisContext sender sender method.
	(possibleStoreMethod hasPragmaNamed: #DartRequirement) ifTrue: [
		self storeMethod: possibleStoreMethod ]
]

{ #category : 'accessing' }
DartLinkRepository >> instrumentationIsStarted [

	^ self backend instrumentationIsStarted
]

{ #category : 'as yet unclassified' }
DartLinkRepository >> links [

	^ links
]

{ #category : 'as yet unclassified' }
DartLinkRepository >> objectDictionary [

	| dictionary |
	dictionary := Dictionary new.
	self results do: [ :result |
			dictionary
				at: result object
				ifPresent: [ :col | col add: result ]
				ifAbsentPut: [ OrderedCollection with: result ] ].
	^ dictionary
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

{ #category : 'accessing' }
DartLinkRepository >> storeMethod [

	^ storeMethod
]

{ #category : 'accessing' }
DartLinkRepository >> storeMethod: anObject [

	storeMethod := anObject
]

{ #category : 'accessing' }
DartLinkRepository >> title [

	self storeMethod ifNil: [ ^ 'Link Repository' ].
	^ self storeMethod methodClass name
]
