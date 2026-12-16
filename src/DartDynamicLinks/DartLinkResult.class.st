Class {
	#name : 'DartLinkResult',
	#superclass : 'Object',
	#instVars : [
		'metadata',
		'object',
		'link'
	],
	#category : 'DartDynamicLinks',
	#package : 'DartDynamicLinks'
}

{ #category : 'initialization' }
DartLinkResult >> initialize [

	super initialize.
	metadata := Dictionary new
]

{ #category : 'accessing' }
DartLinkResult >> link [

	^ link
]

{ #category : 'accessing' }
DartLinkResult >> link: anObject [

	link := anObject
]

{ #category : 'as yet unclassified' }
DartLinkResult >> linkedRequirementReference [

	^ self link linkedRequirementReference
]

{ #category : 'initialization' }
DartLinkResult >> metadata [

	^ metadata
]

{ #category : 'accessing' }
DartLinkResult >> object [

	^ object
]

{ #category : 'accessing' }
DartLinkResult >> object: anObject [

	object := anObject
]
