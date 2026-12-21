Class {
	#name : 'DartLinkResult',
	#superclass : 'Object',
	#instVars : [
		'metadata',
		'object',
		'link',
		'receiver',
		'arguments',
		'returnValue'
	],
	#category : 'DartDynamicLinks',
	#package : 'DartDynamicLinks'
}

{ #category : 'accessing' }
DartLinkResult >> arguments [

	^ arguments
]

{ #category : 'accessing' }
DartLinkResult >> arguments: anObject [

	arguments := anObject
]

{ #category : 'accessing' }
DartLinkResult >> dateAndTime [

	^ self metadata at: #afterExecutionTime.
]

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

{ #category : 'accessing' }
DartLinkResult >> receiver [

	^ receiver
]

{ #category : 'accessing' }
DartLinkResult >> receiver: anObject [

	receiver := anObject
]

{ #category : 'accessing' }
DartLinkResult >> returnValue [

	^ returnValue
]

{ #category : 'accessing' }
DartLinkResult >> returnValue: anObject [

	returnValue := anObject
]
