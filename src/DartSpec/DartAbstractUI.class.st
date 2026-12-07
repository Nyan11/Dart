Class {
	#name : 'DartAbstractUI',
	#superclass : 'SpPresenter',
	#instVars : [
		'selectionHandled',
		'callbackBlock',
		'listPresenter',
		'linkRepository'
	],
	#category : 'DartSpec',
	#package : 'DartSpec'
}

{ #category : 'accessing' }
DartAbstractUI >> callbackBlock [

	^ callbackBlock
]

{ #category : 'initialization' }
DartAbstractUI >> contextMenu [

	^ SpMenuPresenter new addGroup: [ :group |
			  group addItem: [ :item |
					  item
						  name: 'Inspect selected items';
						  action: [ self selectedItems inspect ] ] ]
]

{ #category : 'initialization' }
DartAbstractUI >> initializePresenters [

	super initializePresenters.
	selectionHandled := false.
	callbackBlock := [ :_ |  ].

	listPresenter := self newTable.
	listPresenter beMultipleSelection.
	listPresenter whenSelectionChangedDo: [ :selection |
		self selectedItemsChanged: selection selectedItems ].
	listPresenter addColumns: self listPresenterColumns.
	listPresenter contextMenu: self contextMenu
]

{ #category : 'api' }
DartAbstractUI >> items: aCollection [

	self listPresenter items: aCollection
]

{ #category : 'api - selection' }
DartAbstractUI >> itemsInRepository [

	self subclassResponsibility
]

{ #category : 'accessing' }
DartAbstractUI >> linkRepository [

	^ linkRepository
]

{ #category : 'accessing' }
DartAbstractUI >> linkRepository: anObject [

	linkRepository := anObject.
	linkRepository ifNil: [ ^ self ].
	self items: self itemsInRepository
]

{ #category : 'initialization' }
DartAbstractUI >> listPresenter [

	^ listPresenter
]

{ #category : 'initialization' }
DartAbstractUI >> listPresenterColumns [

	^ self subclassResponsibility
]

{ #category : 'as yet unclassified' }
DartAbstractUI >> restoreItems [

	self linkRepository ifNil: [ ^ self ].
	self items: self itemsInRepository
]

{ #category : 'api - selection' }
DartAbstractUI >> selectFirst [

	self listPresenter selectFirst
]

{ #category : 'accessing' }
DartAbstractUI >> selectedItems [

	^ listPresenter selectedItems
]

{ #category : 'layout' }
DartAbstractUI >> selectedItemsChanged: anItem [

	self selectionHandled ifTrue: [ ^ self ].
	self selectionHandled: true.
	self updateSelection: anItem.
	self callbackBlock value: anItem.
	self selectionHandled: false
]

{ #category : 'accessing' }
DartAbstractUI >> selectionHandled [

	^ selectionHandled
]

{ #category : 'accessing' }
DartAbstractUI >> selectionHandled: anObject [

	selectionHandled := anObject
]

{ #category : 'layout' }
DartAbstractUI >> updateSelection: anItem [

	self subclassResponsibility
]

{ #category : 'enumerating' }
DartAbstractUI >> whenSelectedItemChangedDo: aFullBlockClosure [

	callbackBlock := aFullBlockClosure
]
