Class {
	#name : 'DartLinkUI',
	#superclass : 'DartAbstractUI',
	#instVars : [
		'linkCodePresenter'
	],
	#category : 'DartUI',
	#package : 'DartUI'
}

{ #category : 'layout' }
DartLinkUI >> defaultLayout [

	^ SpPanedLayout newVertical
		  add: self listPresenter;
		  add: self linkCodePresenter;
		  yourself
]

{ #category : 'layout' }
DartLinkUI >> initializePresenters [

	super initializePresenters.
	linkCodePresenter := self newCode
]

{ #category : 'api - selection' }
DartLinkUI >> itemsInRepository [

	^ self linkRepository links
]

{ #category : 'layout' }
DartLinkUI >> linkCodePresenter [

	^ linkCodePresenter
]

{ #category : 'initialization' }
DartLinkUI >> listPresenterColumns [

	^ {
		  (SpStringTableColumn
			   title: 'Class'
			   evaluated: [ :item | item linkedMethod classBinding key ]).
		  (SpStringTableColumn
			   title: 'Method'
			   evaluated: [ :item | item linkedMethod selector ]) }
]

{ #category : 'layout' }
DartLinkUI >> updateSelection: aDartLink [

	| linkedMethod |
	aDartLink ifEmpty: [
			linkCodePresenter text: ''.
			^ self ].
	linkedMethod := aDartLink first linkedMethod.
	linkCodePresenter
		beForMethod: linkedMethod;
		text: linkedMethod sourceCode
]
