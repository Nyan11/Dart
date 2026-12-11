Class {
	#name : 'DartLinkRepositoryBackend',
	#superclass : 'Object',
	#instVars : [
		'instrumentationIsStarted',
		'linkRepository'
	],
	#category : 'DartDynamicLinks',
	#package : 'DartDynamicLinks'
}

{ #category : 'accessing' }
DartLinkRepositoryBackend >> initialize [

	super initialize.
	instrumentationIsStarted := false.
]

{ #category : 'actions' }
DartLinkRepositoryBackend >> installInstrumentation [

	^ self subclassResponsibility
]

{ #category : 'accessing' }
DartLinkRepositoryBackend >> instrumentationIsStarted [

	^ instrumentationIsStarted
]

{ #category : 'accessing' }
DartLinkRepositoryBackend >> linkRepository [

	^ linkRepository
]

{ #category : 'accessing' }
DartLinkRepositoryBackend >> linkRepository: anObject [

	linkRepository := anObject
]

{ #category : 'actions' }
DartLinkRepositoryBackend >> startTracing [

	instrumentationIsStarted := true.
	self installInstrumentation
]

{ #category : 'actions' }
DartLinkRepositoryBackend >> stopTracing [

	self uninstallInstrumentation.
	instrumentationIsStarted := false.
]

{ #category : 'actions' }
DartLinkRepositoryBackend >> uninstallInstrumentation [

	^ self subclassResponsibility
]
