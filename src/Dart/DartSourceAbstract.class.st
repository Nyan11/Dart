Class {
	#name : 'DartSourceAbstract',
	#superclass : 'DartSaveableObject',
	#category : 'Dart-Core',
	#package : 'Dart',
	#tag : 'Core'
}

{ #category : 'accessing' }
DartSourceAbstract >> contents [

	^ self subclassResponsibility 
]

{ #category : 'testing' }
DartSourceAbstract >> isSimilarTo: aSource [

	(self contents hash = aSource contents hash) ifFalse: [ ^ false ].
	^ self contents = aSource contents
]

{ #category : 'as yet unclassified' }
DartSourceAbstract >> saveName [

	^ self saveMethod selector
]

{ #category : 'as yet unclassified' }
DartSourceAbstract >> savePragma [

	^ #DartSource
]
