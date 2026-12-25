Class {
	#name : 'DartLinksPresenter',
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
DartLinksPresenter >> callbackBlock [

	^ callbackBlock
]

{ #category : 'accessing' }
DartLinksPresenter >> callbackBlock: anObject [

	callbackBlock := anObject
]

{ #category : 'accessing' }
DartLinksPresenter >> codePresenter [

	^ codePresenter
]

{ #category : 'accessing' }
DartLinksPresenter >> contextClass [

	^ contextClass
]

{ #category : 'accessing' }
DartLinksPresenter >> contextClass: anObject [

	contextClass := anObject
]

{ #category : 'initialization' }
DartLinksPresenter >> defaultColumns [

	^ {
		  ((SpStringTableColumn
			    title: 'Link - Class'
			    evaluated: [ :link | link methodClass printString ])
			   displayColor: [ :link |
					   | textColor |
					   textColor := self theme textColor.
					   self contextClass ifNotNil: [
								   (self repository linksForClass: self contextClass)
									   ifEmpty: [ textColor := self theme lineNumberColor ] ].
					   textColor ];
			   sortFunction:
				   [ :linkA :linkB |
				   linkA methodClass name threeWayCompareTo: linkB methodClass name ] ascending).

		  ((SpStringTableColumn
			    title: 'Link - Method'
			    evaluated: [ :link | link methodSelector printString ])
			   displayColor: [ :link |
					   | textColor |
					   textColor := self theme textColor.
					   self contextClass ifNotNil: [
								   (self repository linksForClass: self contextClass)
									   ifEmpty: [ textColor := self theme lineNumberColor ] ].
					   textColor ];
			   sortFunction:
				   [ :linkA :linkB | linkA methodSelector threeWayCompareTo: linkB methodSelector ]
					   ascending).
		  ((SpImageTableColumn new evaluated: [ :link |
				    (self repository verificationsForLink: link)
					    ifNotEmpty: [ self iconNamed: #remotesManagerAddRemote ]
					    ifEmpty: [ self iconNamed: #remotesManagerRemoveRemote ] ])
			   width: 20).
		  (SpStringTableColumn new
			   title: 'nb exec.';
			   evaluated: [ :link |
					   (self repository verificationsForLink: link)
						   ifNotEmpty: [ :verif | verif size printString ]
						   ifEmpty: [ '' ] ];
			   width: 55).
		  (SpStringTableColumn new
			   title: 'mean time';
			   evaluated: [ :link |
					   (self repository verificationsForLink: link)
						   ifNotEmpty: [ :verif |
								   | cummulatedTime |
								   cummulatedTime := 0 asDuration asMilliSeconds.
								   verif do: [ :each |
										   cummulatedTime := cummulatedTime
										                     + each timeOfExecutionInMs ].
								   (cummulatedTime / verif size) printString , ' ms' ]
						   ifEmpty: [ '' ] ];
			   width: 70).
		  (SpStringTableColumn new
			   title: 'max time';
			   evaluated: [ :link |
					   (self repository verificationsForLink: link)
						   ifNotEmpty: [ :verif |
								   | maxTime |
								   maxTime := 0 asDuration asMilliSeconds.
								   verif do: [ :each |
										   maxTime := maxTime max: each timeOfExecutionInMs ].
								   maxTime printString , ' ms' ]
						   ifEmpty: [ '' ] ];
			   width: 70) }
]

{ #category : 'layout' }
DartLinksPresenter >> defaultLayout [

	^ SpPanedLayout newVertical
		  add: self listPresenter;
		  add: self codePresenter;
		  yourself
]

{ #category : 'initialization' }
DartLinksPresenter >> initializePresenters [

	callbackBlock := [ :_ | ].

	listPresenter := self newTable.
	listPresenter addColumns: self defaultColumns.
	listPresenter beMultipleSelection.
	listPresenter whenSelectionChangedDo: [ :selection |
		self selectedItemsChanged: selection selectedItems ].
	codePresenter := self newCode.
]

{ #category : 'accessing' }
DartLinksPresenter >> listPresenter [

	^ listPresenter
]

{ #category : 'accessing' }
DartLinksPresenter >> repository [

	^ repository
]

{ #category : 'accessing' }
DartLinksPresenter >> repository: anObject [

	repository := anObject.
	self updatePresenter
]

{ #category : 'initialization' }
DartLinksPresenter >> selectedItemsChanged: aCollection [

	self callbackBlock value: aCollection.
	aCollection ifEmpty: [
			self codePresenter text: '"Select at least one link."'.
			^ self ].
	aCollection size = 1 ifTrue: [
			self codePresenter beForMethod: aCollection first method.
			self codePresenter text: aCollection first method sourceCode.
			^ self ].
	self codePresenter beForScripting.
	self codePresenter text:
		('{<r><t><1s><r>}' expandMacrosWith: ('.<r><t>' join:
				  (aCollection collect: [ :each | each method printString ])))
			expandMacros
]

{ #category : 'accessing' }
DartLinksPresenter >> updatePresenter [

	self repository ifNil: [ ^ self ].
	self listPresenter items: (self repository links sorted: [ :a :b |
				 a methodClass = b methodClass
					 ifFalse: [ a methodClass name < b methodClass name ]
					 ifTrue: [ a methodSelector = b methodSelector ] ]).
	self listPresenter selectFirst
]
