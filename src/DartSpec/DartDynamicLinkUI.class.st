Class {
	#name : 'DartDynamicLinkUI',
	#superclass : 'SpPresenter',
	#instVars : [
		'dynamicLinkList',
		'dynamicLinkObjectInspector',
		'linkRepository',
		'selectionHandled'
	],
	#category : 'DartSpec',
	#package : 'DartSpec'
}

{ #category : 'layout' }
DartDynamicLinkUI >> defaultLayout [

	^ SpPanedLayout newVertical
		  add: dynamicLinkList;
		  add: dynamicLinkObjectInspector;
		  yourself
]

{ #category : 'layout' }
DartDynamicLinkUI >> initializePresenters [

	selectionHandled := false.

	dynamicLinkList := self newTable.
	dynamicLinkObjectInspector := StInspectorPresenter new.

	dynamicLinkList whenSelectedItemChangedDo: [ :selection |
		self selectedItemChanged: selection ]
]

{ #category : 'accessing' }
DartDynamicLinkUI >> linkRepository [

	^ linkRepository
]

{ #category : 'accessing' }
DartDynamicLinkUI >> linkRepository: anObject [

	linkRepository := anObject.
	self updatePresenter
]

{ #category : 'layout' }
DartDynamicLinkUI >> selectedItemChanged: aDartLinkResult [

	self selectionHandled ifTrue: [ ^ self ].
	self selectionHandled: true.
	self unselectAll.
	aDartLinkResult ifNil: [
			self selectionHandled: false.
			^ self ].
	dynamicLinkObjectInspector model: (StInspectorModel on: aDartLinkResult object).
	self selectionHandled: false
]

{ #category : 'accessing' }
DartDynamicLinkUI >> selectionHandled [

	^ selectionHandled
]

{ #category : 'accessing' }
DartDynamicLinkUI >> selectionHandled: anObject [

	selectionHandled := anObject
]

{ #category : 'layout' }
DartDynamicLinkUI >> unselectAll [

	dynamicLinkObjectInspector model: (StInspectorModel on: nil)
]

{ #category : 'accessing' }
DartDynamicLinkUI >> updatePresenter [

	super updatePresenter.
	self linkRepository ifNil: [ ^ self ].
	dynamicLinkList items: self linkRepository dynamicLinkExecutionResults
]
