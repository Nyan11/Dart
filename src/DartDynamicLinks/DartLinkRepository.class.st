Class {
	#name : 'DartLinkRepository',
	#superclass : 'Object',
	#instVars : [
		'instrumentationIsStarted',
		'backend',
		'links',
		'results',
		'federation',
		'storeMethod',
		'setupForTesting'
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

	^ self
		  addLinkToRequirement: aRequirementReference
		  andClass: aClass
		  withSelector: #initialize
		  withConfiguration: aConfiguration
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

	| link |
	link := DartLink
		        toRequirement: aRequirementReference
		        andClass: aClass
		        withSelector: aSelector
		        withConfiguration: aConfiguration.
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
DartLinkRepository >> addLinks: aCollection [

	self links addAll: aCollection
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
			dictionary
				at: link linkedMethod
				ifPresent: [ :col | col add: link ]
				ifAbsentPut: [ OrderedCollection with: link ] ].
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

{ #category : 'testing' }
DartLinkRepository >> includesClass: aClass [

	^ self links anySatisfy: [ :link | link linkedClass = aClass ]
]

{ #category : 'initialization' }
DartLinkRepository >> initialize [

	| possibleStoreMethod |
	super initialize.
	instrumentationIsStarted := false.
	setupForTesting := false.
	links := OrderedCollection new.
	results := OrderedCollection new.

	self backend: self defaultBackendClass new.

	possibleStoreMethod := thisContext sender sender method.
	(possibleStoreMethod hasPragmaNamed: #DartLinkRepository) ifTrue: [
		self storeMethod: possibleStoreMethod ]
]

{ #category : 'accessing' }
DartLinkRepository >> instrumentationIsStarted [

	^ self backend instrumentationIsStarted
]

{ #category : 'testing' }
DartLinkRepository >> isClassValidated: aClass [

	^ self links anySatisfy: [ :link | link linkedClass = aClass and: [ link isValidated ] ]
]

{ #category : 'testing' }
DartLinkRepository >> isRequirementLinked: aRequirement [

	^ self links anySatisfy: [ :link |
		  link linkedRequirementReference = aRequirement ]
]

{ #category : 'testing' }
DartLinkRepository >> isRequirementVerified: aRequirement [

	^ self results anySatisfy: [ :result |
		  result linkedRequirementReference = aRequirement ]
]

{ #category : 'actions' }
DartLinkRepository >> isSetupForTesting [

	^ setupForTesting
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

{ #category : 'as yet unclassified' }
DartLinkRepository >> requirementVerification: aDartRequirementReference [ 
	^ self results select: [ :result | result linkedRequirementReference = aDartRequirementReference ].
]

{ #category : 'initialization' }
DartLinkRepository >> results [

	^ results
]

{ #category : 'initialization' }
DartLinkRepository >> setupForTesting [

	setupForTesting := true
]

{ #category : 'actions' }
DartLinkRepository >> startTracing [

	self isSetupForTesting ifFalse: [
			SpAlertDialog new
				title: 'Stop tracing';
				label:
					'You are not allowed to modify the Pharo environment while the code is instrumented. Disable the tracing first.';
				acceptLabel: 'Disable the tracing';
				onAccept: [ self stopTracing ];
				openModal ].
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
