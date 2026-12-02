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
DartAbstractUI >> initializePresenters [

	super initializePresenters.
	selectionHandled := false.
	callbackBlock := [ :_ |  ].
	
	listPresenter := self newTable.
	listPresenter whenSelectedItemChangedDo: [ :selection |
		self selectedItemChanged: selection ]
]

{ #category : 'api' }
DartAbstractUI >> items: aCollection [

	self unselectAll.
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
DartAbstractUI >> selectedItem [

	^ listPresenter selectedItem
]

{ #category : 'layout' }
DartAbstractUI >> selectedItemChanged: anItem [

	self selectionHandled ifTrue: [ ^ self ].
	self selectionHandled: true.
	self listPresenter unselectAll.
	self unselectAll.
	anItem ifNil: [
			self selectionHandled: false.
			^ self ].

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

{ #category : 'api - selection' }
DartAbstractUI >> unselectAll [

	self subclassResponsibility
]

{ #category : 'layout' }
DartAbstractUI >> updateSelection: anItem [

	self subclassResponsibility
]

{ #category : 'enumerating' }
DartAbstractUI >> whenSelectedItemChangedDo: aFullBlockClosure [

	callbackBlock := aFullBlockClosure
]
