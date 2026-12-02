Class {
	#name : 'DartLink',
	#superclass : 'Object',
	#instVars : [
		'linkedRequirementReference',
		'linkedBehavior',
		'configuration'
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
DartLink >> linkedRequirementReference [

	^ linkedRequirementReference
]

{ #category : 'accessing' }
DartLink >> linkedRequirementReference: anObject [

	linkedRequirementReference := anObject
]
