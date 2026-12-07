Class {
	#name : 'DartLinkUI',
	#superclass : 'DartAbstractUI',
	#instVars : [
		'linkCodePresenter'
	],
	#category : 'DartSpec',
	#package : 'DartSpec'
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
			   evaluated: [ :item | item linkedBehavior classBinding key ]).
		  (SpStringTableColumn
			   title: 'Method'
			   evaluated: [ :item | item linkedBehavior selector ]) }
]

{ #category : 'layout' }
DartLinkUI >> updateSelection: aDartLink [

	| linkedBehavior |
	aDartLink ifEmpty: [ 	linkCodePresenter text: ''. ^ self ].
	linkedBehavior := aDartLink first linkedBehavior.
	linkCodePresenter
		beForMethod: linkedBehavior;
		text: linkedBehavior sourceCode
]
