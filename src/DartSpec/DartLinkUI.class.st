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

{ #category : 'layout' }
DartLinkUI >> unselectAll [

	linkCodePresenter text: ''
]

{ #category : 'layout' }
DartLinkUI >> updateSelection: aDartLink [

	linkCodePresenter
		beForMethod: aDartLink linkedBehavior;
		text: aDartLink linkedBehavior sourceCode
]
