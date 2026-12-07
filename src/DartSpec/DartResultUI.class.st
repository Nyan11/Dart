Class {
	#name : 'DartResultUI',
	#superclass : 'DartAbstractUI',
	#instVars : [
		'resultInspectorPresenter',
		'selectionScriptPresenter',
		'notebook'
	],
	#category : 'DartSpec',
	#package : 'DartSpec'
}

{ #category : 'layout' }
DartResultUI >> defaultLayout [

	^ SpPanedLayout newVertical
		  add: self listPresenter;
		  add: self notebook;
		  yourself
]

{ #category : 'layout' }
DartResultUI >> initializePresenters [

	super initializePresenters.
	resultInspectorPresenter := StInspectorPresenter new.
	selectionScriptPresenter := self newCode.
	selectionScriptPresenter whenSubmitDo: [ :code |
			| allPossibleObjects selection |
			selection := self selectedItems collect: #object.
			self selectedItems size = 1 ifTrue: [ selection := selection first ].
			allPossibleObjects := Smalltalk compiler
				                      source: code;
				                      receiver: selection;
				                      evaluate.
			allPossibleObjects isCollection
				ifTrue: [
						self selectedItemsChanged:
							(self itemsInRepository select: [ :result |
								 allPossibleObjects includes: result object ]) ]
				ifFalse: [
				self inform: 'The evaluation must return a collection.' ] ].
	notebook := self newNotebook.
	notebook
		addPage: (SpNotebookPage
				 title: 'Inspect'
				 icon: (self iconNamed: #inspect)
				 provider: [ resultInspectorPresenter ]);
		addPage: (SpNotebookPage
				 title: 'Selection Script'
				 icon: (self iconNamed: #scriptManager)
				 provider: [ selectionScriptPresenter ])
]

{ #category : 'api - selection' }
DartResultUI >> itemsInRepository [

	^ self linkRepository results
]

{ #category : 'initialization' }
DartResultUI >> listPresenterColumns [

	^ { (SpStringTableColumn
		   title: 'Object'
		   evaluated: [ :item | item object printString ]) }
]

{ #category : 'layout' }
DartResultUI >> notebook [

	^ notebook
]

{ #category : 'accessing' }
DartResultUI >> resultInspectorPresenter [

	^ resultInspectorPresenter
]

{ #category : 'accessing' }
DartResultUI >> selectionScriptPresenter [

	^ selectionScriptPresenter
]

{ #category : 'layout' }
DartResultUI >> updateSelection: aDartLinkResult [

	self resultInspectorPresenter model:
		(StInspectorModel on: aDartLinkResult).
	self listPresenter selectItems: aDartLinkResult.

	aDartLinkResult ifEmpty: [
			self selectionScriptPresenter text: ''.
			^ self ].

	aDartLinkResult size = 1 ifTrue: [
			self selectionScriptPresenter text: '{ self }'.
			self selectionScriptPresenter beForObject:
				(aDartLinkResult collect: #object) first.
			^ self ].

	self selectionScriptPresenter beForObject:
		(aDartLinkResult collect: #object).
	self selectionScriptPresenter text: 'self'
]
