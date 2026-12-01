Class {
	#name : 'DartAnalyzeUI',
	#superclass : 'SpPresenter',
	#instVars : [
		'linkRepository',
		'federationUI',
		'linkUI',
		'resultUI',
		'federationButton',
		'linkButton',
		'resultButton',
		'pointOfView'
	],
	#category : 'DartSpec',
	#package : 'DartSpec'
}

{ #category : 'initialization' }
DartAnalyzeUI >> connectPresenters [

	self pointOfView: #link.

	federationUI whenSelectedItemChangedDo: [ :obj | self updateSelection ].
	linkUI whenSelectedItemChangedDo: [ :obj | self updateSelection ].
	resultUI whenSelectedItemChangedDo: [ :obj | self updateSelection ].

]

{ #category : 'initialization' }
DartAnalyzeUI >> defaultLayout [

	| federationLayout linkLayout resultLayout |
	federationLayout := SpBoxLayout newVertical spacing: 4; add: federationButton expand: false; add: federationUI; yourself.
	linkLayout := SpBoxLayout newVertical spacing: 4; add: linkButton expand: false; add: linkUI; yourself.
	resultLayout := SpBoxLayout newVertical spacing: 4; add: resultButton expand: false; add: resultUI; yourself.

	^ SpPanedLayout newHorizontal
		  positionOfSlider: 1 / 3;
		  add: federationLayout;
		  add: (SpPanedLayout newHorizontal
				   add: linkLayout;
				   add: resultLayout;
				   yourself);
		  yourself
]

{ #category : 'initialization' }
DartAnalyzeUI >> initializePresenters [

	super initializePresenters.

	federationButton := self newButton
		                label: 'PoV Federation';
		                action: [ self pointOfView: #federation ];
		                yourself.
	linkButton := self newButton
		          label: 'PoV Link';
		          action: [ self pointOfView: #link ];
		          yourself.
	resultButton := self newButton
		            label: 'PoV Result';
		            action: [ self pointOfView: #result ];
		            yourself.

	federationUI := DartFederationUI new.
	linkUI := DartLinkUI new.
	resultUI := DartResultUI new
]

{ #category : 'accessing' }
DartAnalyzeUI >> linkRepository [

	^ linkRepository
]

{ #category : 'accessing' }
DartAnalyzeUI >> linkRepository: anObject [

	linkRepository := anObject.
	federationUI linkRepository: anObject.
	linkUI linkRepository: anObject.
	resultUI linkRepository: anObject
]

{ #category : 'initialization' }
DartAnalyzeUI >> pointOfView [

	^ pointOfView
]

{ #category : 'initialization' }
DartAnalyzeUI >> pointOfView: aSymbol [

	pointOfView := aSymbol.
	self updateButtons.
	self updateSelection.
]

{ #category : 'initialization' }
DartAnalyzeUI >> updateButtons [

	{
		federationButton.
		linkButton.
		resultButton } do: [ :each | each icon: (self iconNamed: #blank) ].
	self pointOfView = #federation ifTrue: [ federationButton icon: (self iconNamed: #accept) ].
	self pointOfView = #link ifTrue: [ linkButton icon: (self iconNamed: #accept) ].
	self pointOfView = #result ifTrue: [ resultButton icon: (self iconNamed: #accept) ].
]

{ #category : 'initialization' }
DartAnalyzeUI >> updateSelection [

	self pointOfView = #federation ifTrue: [ self updateSelectionWithFederationPoV ].
	self pointOfView = #link ifTrue: [ self updateSelectionWithLinkPoV ].
	self pointOfView = #result ifTrue: [ self updateSelectionWithResultPoV ]

]

{ #category : 'initialization' }
DartAnalyzeUI >> updateSelectionWithFederationPoV [

	| currentRequirement allLinks |
	currentRequirement := federationUI selectedItem.
	currentRequirement ifNil: [ ^ self ].

	allLinks := self linkRepository links select: [ :each |
		            each linkedRequirementReference = currentRequirement ].
	linkUI items: allLinks.
	resultUI items:
		(self linkRepository dynamicLinkExecutionResults select: [ :each |
			 allLinks includes: each dynamicLink ])
]

{ #category : 'initialization' }
DartAnalyzeUI >> updateSelectionWithLinkPoV [

	| currentLink |
	currentLink := linkUI selectedItem.
	currentLink ifNil: [ ^ self ].

	federationUI selectedItemChanged:
		currentLink linkedRequirementReference.
	resultUI items:
		(self linkRepository dynamicLinkExecutionResults select: [ :each |
			 each dynamicLink = currentLink ])
]

{ #category : 'initialization' }
DartAnalyzeUI >> updateSelectionWithResultPoV [

	| currentResult |
	currentResult := resultUI selectedItem.
	currentResult ifNil: [ ^ self ].

	linkUI items: { currentResult dynamicLink }.
	resultUI items: { currentResult linkedRequirementReference }
]
