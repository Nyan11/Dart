Class {
	#name : 'DartResultUI',
	#superclass : 'DartAbstractUI',
	#instVars : [
		'resultInspectorPresenter'
	],
	#category : 'DartSpec',
	#package : 'DartSpec'
}

{ #category : 'layout' }
DartResultUI >> defaultLayout [

	^ SpPanedLayout newVertical
		  add: self listPresenter;
		  add: self resultInspectorPresenter;
		  yourself
]

{ #category : 'layout' }
DartResultUI >> initializePresenters [

	super initializePresenters.
	resultInspectorPresenter := StInspectorPresenter new.
]

{ #category : 'api - selection' }
DartResultUI >> itemsInRepository [

	^ self linkRepository results
]

{ #category : 'accessing' }
DartResultUI >> resultInspectorPresenter [

	^ resultInspectorPresenter
]

{ #category : 'layout' }
DartResultUI >> unselectAll [

	resultInspectorPresenter model: (StInspectorModel on: nil)
]

{ #category : 'layout' }
DartResultUI >> updateSelection: aDartLinkResult [

	self resultInspectorPresenter model: (StInspectorModel on: aDartLinkResult).

]
