Class {
	#name : 'DartLink',
	#superclass : 'Object',
	#instVars : [
		'linkedRequirementReference',
		'linkedBehavior',
		'configuration',
		'linkedClass'
	],
	#category : 'DartDynamicLinks',
	#package : 'DartDynamicLinks'
}

{ #category : 'accessing' }
DartLink >> configuration [

	^ configuration
]

{ #category : 'accessing' }
DartLink >> configuration: anObject [

	configuration := anObject
]

{ #category : 'accessing' }
DartLink >> linkedBehavior [

	^ linkedBehavior
]

{ #category : 'accessing' }
DartLink >> linkedBehavior: anObject [

	linkedBehavior := anObject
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
DartLink >> linkedRequirementReference [

	^ linkedRequirementReference
]

{ #category : 'accessing' }
DartLink >> linkedRequirementReference: anObject [

	linkedRequirementReference := anObject
]
