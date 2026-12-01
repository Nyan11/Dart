Class {
	#name : 'DartStaticLinkUI',
	#superclass : 'SpPresenter',
	#instVars : [
		'staticLinkList',
		'staticLinkCode',
		'linkRepository',
		'selectionHandled'
	],
	#category : 'DartSpec',
	#package : 'DartSpec'
}

{ #category : 'layout' }
DartStaticLinkUI >> defaultLayout [

	^ SpPanedLayout newVertical
		  add: staticLinkList;
		  add: staticLinkCode;
		  yourself
]

{ #category : 'layout' }
DartStaticLinkUI >> initializePresenters [

	selectionHandled := false.

	staticLinkList := self newTable.
	staticLinkCode := self newCode.
	
	staticLinkList whenSelectedItemChangedDo: [ :selection | self selectedItemChanged: selection ]
]

{ #category : 'accessing' }
DartStaticLinkUI >> linkRepository [

	^ linkRepository
]

{ #category : 'accessing' }
DartStaticLinkUI >> linkRepository: anObject [

	linkRepository := anObject.
	self updatePresenter
]

{ #category : 'layout' }
DartStaticLinkUI >> selectedItemChanged: aDartLink [

	self selectionHandled ifTrue: [ ^ self ].
	self selectionHandled: true.
	self unselectAll.
	aDartLink ifNil: [
			self selectionHandled: false.
			^ self ].
	staticLinkCode beForMethod: aDartLink linkedBehavior; text: aDartLink linkedBehavior sourceCode.
	self selectionHandled: false
]

{ #category : 'accessing' }
DartStaticLinkUI >> selectionHandled [

	^ selectionHandled
]

{ #category : 'accessing' }
DartStaticLinkUI >> selectionHandled: anObject [

	selectionHandled := anObject
]

{ #category : 'layout' }
DartStaticLinkUI >> unselectAll [

	staticLinkCode text: ''
]

{ #category : 'accessing' }
DartStaticLinkUI >> updatePresenter [

	super updatePresenter.
	self linkRepository ifNil: [ ^ self ].
	staticLinkList items: self linkRepository links
]
