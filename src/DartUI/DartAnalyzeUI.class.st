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
	#category : 'DartUI',
	#package : 'DartUI'
}

{ #category : 'initialization' }
DartAnalyzeUI >> connectPresenters [

	self pointOfView: #link.

	federationUI whenSelectedItemChangedDo: [ :obj |
			self pointOfView = #federation ifTrue: [
				self updateSelectionWithFederationPoV ] ].
		
	linkUI whenSelectedItemChangedDo: [ :obj |
		self pointOfView = #link ifTrue: [ self updateSelectionWithLinkPoV ] ].
	
	resultUI whenSelectedItemChangedDo: [ :obj |
			self pointOfView = #result ifTrue: [
				self updateSelectionWithResultPoV ] ]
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

{ #category : 'accessing' }
DartAnalyzeUI >> federationUI [

	^ federationUI
]

{ #category : 'accessing' }
DartAnalyzeUI >> federationUI: anObject [

	federationUI := anObject
]

{ #category : 'initialization' }
DartAnalyzeUI >> forLinks: aCollectionOfLinks [

	| allResults |
	linkUI items: aCollectionOfLinks.
	federationUI items:
		(aCollectionOfLinks collect: #linkedRequirementReference).
	federationUI selectFirst.

	allResults := (self linkRepository results select: [ :each |
		               aCollectionOfLinks includes: each link ])
		              removeDuplicates.
	resultUI items: allResults.
	allResults ifNotEmpty: [ resultUI selectFirst ]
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

{ #category : 'accessing' }
DartAnalyzeUI >> linkUI [

	^ linkUI
]

{ #category : 'initialization' }
DartAnalyzeUI >> pointOfView [

	^ pointOfView
]

{ #category : 'initialization' }
DartAnalyzeUI >> pointOfView: aSymbol [

	pointOfView := aSymbol.
	self updateButtons.
]

{ #category : 'initialization' }
DartAnalyzeUI >> updateButtons [

	{
		federationButton.
		linkButton.
		resultButton } do: [ :each | each icon: (self iconNamed: #blank) ].
	{ federationUI . linkUI . resultUI } do: [ :each | each restoreItems ].
	
	self pointOfView = #federation ifTrue: [ federationButton icon: (self iconNamed: #accept) ].
	self pointOfView = #link ifTrue: [ linkButton icon: (self iconNamed: #accept) ].
	self pointOfView = #result ifTrue: [ resultButton icon: (self iconNamed: #accept) ].
]

{ #category : 'initialization' }
DartAnalyzeUI >> updateSelectionWithFederationPoV [

	| currentRequirements allLinks allResults |
	currentRequirements := federationUI selectedItems.
	currentRequirements ifEmpty: [ ^ self ].

	allLinks := (self linkRepository links select: [ :each |
		             currentRequirements includes:
			             each linkedRequirementReference ]) removeDuplicates.
	allResults := self linkRepository results select: [ :each |
		              allLinks includes: each link ].

	linkUI items: allLinks removeDuplicates.
	resultUI items: allResults removeDuplicates.

	allLinks ifNotEmpty: [ linkUI selectFirst ].
	allResults ifNotEmpty: [ resultUI selectFirst ]
]

{ #category : 'initialization' }
DartAnalyzeUI >> updateSelectionWithLinkPoV [

	| currentLinks allResults |
	currentLinks := linkUI selectedItems.
	currentLinks ifEmpty: [ ^ self ].

	federationUI items:
		(currentLinks collect: #linkedRequirementReference).
	federationUI selectFirst.

	allResults := (self linkRepository results select: [ :each |
		               currentLinks includes: each link ]) removeDuplicates.
	resultUI items: allResults.
	allResults ifNotEmpty: [ resultUI selectFirst ]
]

{ #category : 'initialization' }
DartAnalyzeUI >> updateSelectionWithResultPoV [

	| currentResults |
	currentResults := resultUI selectedItems.
	currentResults ifEmpty: [ ^ self ].

	linkUI items: (currentResults collect: #link) removeDuplicates.
	federationUI items: (currentResults collect: #linkedRequirementReference) removeDuplicates.
	
	linkUI selectFirst.
	federationUI selectFirst
]
