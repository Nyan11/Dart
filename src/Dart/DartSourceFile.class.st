Class {
	#name : 'DartSourceFile',
	#superclass : 'DartSourceAbstract',
	#instVars : [
		'file'
	],
	#category : 'Dart',
	#package : 'Dart'
}

{ #category : 'accessing' }
DartSourceFile >> contents [

	 ^ self file contents
]

{ #category : 'accessing' }
DartSourceFile >> file [

	^ file
]

{ #category : 'accessing' }
DartSourceFile >> file: anObject [

	file := anObject
]
