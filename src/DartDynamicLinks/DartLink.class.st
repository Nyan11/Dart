Class {
	#name : 'DartLink',
	#superclass : 'Object',
	#instVars : [
		'linkedRequirementReference',
		'linkedSelector',
		'linkedMethod',
		'configuration',
		'linkedClass',
		'storeMethod'
	],
	#category : 'DartDynamicLinks',
	#package : 'DartDynamicLinks'
}

{ #category : 'as yet unclassified' }
DartLink class >> defaultConfiguration [

	^ DartLinkConfiguration new
]

{ #category : 'as yet unclassified' }
DartLink class >> toRequirement: aRequirementReference andClass: aClass withSelector: aSelector [

	^ self
		toRequirement: aRequirementReference
		andClass: aClass
		withSelector: aSelector
		withConfiguration: self defaultConfiguration
]

{ #category : 'as yet unclassified' }
DartLink class >> toRequirement: aRequirementReference andClass: aClass withSelector: aSelector withConfiguration: aConfiguration [

	| method |
	method := (aClass lookupSelector: aSelector) ifNil: [
		          ^ Error new signal: 'No method found.' ].
	^ self new
		  linkedRequirementReference: aRequirementReference;
		  linkedMethod: method;
		  linkedClass: aClass;
		  linkedSelector: aSelector;
		  configuration: aConfiguration;
		  yourself
]

{ #category : 'accessing' }
DartLink >> configuration [

	^ configuration
]

{ #category : 'accessing' }
DartLink >> configuration: anObject [

	configuration := anObject
]

{ #category : 'initialization' }
DartLink >> initialize [

	| possibleStoreMethod |
	super initialize.
	possibleStoreMethod := thisContext sender sender method.
	(possibleStoreMethod hasPragmaNamed: #DartLink) ifTrue: [
		self storeMethod: possibleStoreMethod ]
]

{ #category : 'accessing' }
DartLink >> linkedClass [

	^ linkedClass
]

{ #category : 'accessing' }
DartLink >> linkedClass: anObject [

	linkedClass := anObject
]

{ #category : 'accessing' }
DartLink >> linkedMethod [

	^ linkedMethod
]

{ #category : 'accessing' }
DartLink >> linkedMethod: anObject [

	linkedMethod := anObject
]

{ #category : 'accessing' }
DartLink >> linkedRequirementReference [

	^ linkedRequirementReference
]

{ #category : 'accessing' }
DartLink >> linkedRequirementReference: anObject [

	linkedRequirementReference := anObject
]

{ #category : 'accessing' }
DartLink >> linkedSelector [

	^ linkedSelector
]

{ #category : 'accessing' }
DartLink >> linkedSelector: anObject [

	linkedSelector := anObject
]

{ #category : 'accessing' }
DartLink >> storeMethod [

	^ storeMethod
]

{ #category : 'accessing' }
DartLink >> storeMethod: anObject [

	storeMethod := anObject
]
