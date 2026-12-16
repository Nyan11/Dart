Class {
	#name : 'DartSource',
	#superclass : 'DartSaveableObject',
	#instVars : [
		'file'
	],
	#category : 'DartNeo',
	#package : 'DartNeo'
}

{ #category : 'accessing' }
DartSource >> contents [

	 ^ self file contents
]

{ #category : 'accessing' }
DartSource >> file [

	^ file
]

{ #category : 'accessing' }
DartSource >> file: anObject [

	file := anObject
]

{ #category : 'testing' }
DartSource >> isSimilarTo: aSource [

	(self contents hash = aSource contents hash) ifFalse: [ ^ false ].
	^ self contents = aSource contents
]

{ #category : 'as yet unclassified' }
DartSource >> saveName [

	^ self saveMethod selector
]

{ #category : 'as yet unclassified' }
DartSource >> savePragma [

	^ #DartSource
]
