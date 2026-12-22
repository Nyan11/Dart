Class {
	#name : 'DartSourceFile',
	#superclass : 'DartSourceAbstract',
	#instVars : [
		'file'
	],
	#category : 'Dart-Core',
	#package : 'Dart',
	#tag : 'Core'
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
