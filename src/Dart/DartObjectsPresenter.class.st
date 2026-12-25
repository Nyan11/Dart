Class {
	#name : 'DartObjectsPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'listPresenter',
		'codePresenter',
		'callbackBlock',
		'repository',
		'contextClass'
	],
	#category : 'Dart-UI',
	#package : 'Dart',
	#tag : 'UI'
}

{ #category : 'accessing' }
DartObjectsPresenter >> callbackBlock [

	^ callbackBlock
]

{ #category : 'accessing' }
DartObjectsPresenter >> callbackBlock: anObject [

	callbackBlock := anObject
]

{ #category : 'accessing' }
DartObjectsPresenter >> codePresenter [

	^ codePresenter
]

{ #category : 'accessing' }
DartObjectsPresenter >> contextClass [

	^ contextClass
]

{ #category : 'accessing' }
DartObjectsPresenter >> contextClass: anObject [

	contextClass := anObject
]

{ #category : 'initialization' }
DartObjectsPresenter >> defaultColumns [

	^ {
		  ((SpStringTableColumn
			    title: 'Object'
			    evaluated: [ :asso | asso key printString ]) sortFunction:
			   [ :assoA :assoB |
			   assoA key printString threeWayCompareTo: assoB key printString ]
				   ascending).
		  (SpStringTableColumn
			   title: 'nb verif.'
			   evaluated: [ :asso | asso value size printString ]).
		  (SpStringTableColumn
			   title: 'nb req.'
			   evaluated: [ :asso | (asso value collect: #requirement) asSet size printString ]) }
]

{ #category : 'layout' }
DartObjectsPresenter >> defaultLayout [

	^ SpPanedLayout newVertical
		  add: self listPresenter;
		  add: self codePresenter;
		  yourself
]

{ #category : 'initialization' }
DartObjectsPresenter >> initializePresenters [

	callbackBlock := [ :_ |  ].

	listPresenter := self newTable.
	listPresenter addColumns: self defaultColumns.
	listPresenter beMultipleSelection.
	listPresenter whenSelectionChangedDo: [ :selection |
		self selectedItemsChanged: selection selectedItems ].
	codePresenter := self newCode
		                 whenSubmitDo: [ :code |
				                 | allPossibleObjects selection |
				                 selection := self listPresenter items
					                              asArray collect: #key.
				                 allPossibleObjects := Smalltalk compiler
					                                       source: code;
					                                       receiver: selection;
					                                       evaluate.
				                 allPossibleObjects isCollection
					                 ifTrue: [
					                 self listPresenter selectItems:
						                 allPossibleObjects ]
					                 ifFalse: [
						                 self inform:
							                 'The evaluation must return a selection of the objects.' ] ];
		                 yourself
]

{ #category : 'accessing' }
DartObjectsPresenter >> listPresenter [

	^ listPresenter
]

{ #category : 'accessing' }
DartObjectsPresenter >> repository [

	^ repository
]

{ #category : 'accessing' }
DartObjectsPresenter >> repository: anObject [

	repository := anObject.
	self updatePresenter
]

{ #category : 'initialization' }
DartObjectsPresenter >> selectedItemsChanged: aCollection [

	self callbackBlock value: aCollection.
]

{ #category : 'accessing' }
DartObjectsPresenter >> updatePresenter [

	self repository ifNil: [ ^ self ].
	self listPresenter items: self repository dictionaryObjectsVerification associations.
	self listPresenter selectFirst
]
