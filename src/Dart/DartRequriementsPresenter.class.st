Class {
	#name : 'DartRequriementsPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'listPresenter',
		'codePresenter',
		'callbackBlock',
		'repository',
		'contextClass'
	],
	#category : 'Dart-UI',
	#package : 'Dart',
	#tag : 'UI'
}

{ #category : 'accessing' }
DartRequriementsPresenter >> callbackBlock [

	^ callbackBlock
]

{ #category : 'accessing' }
DartRequriementsPresenter >> callbackBlock: anObject [

	callbackBlock := anObject
]

{ #category : 'accessing' }
DartRequriementsPresenter >> codePresenter [

	^ codePresenter
]

{ #category : 'accessing' }
DartRequriementsPresenter >> contextClass [

	^ contextClass
]

{ #category : 'accessing' }
DartRequriementsPresenter >> contextClass: anObject [

	contextClass := anObject
]

{ #category : 'initialization' }
DartRequriementsPresenter >> defaultColumns [

	^ {
		  ((SpStringTableColumn title: 'Requirement' evaluated: [ :req |
				    '<1s> - <2s>'
					    expandMacrosWith: req uuid asString
					    with: (req contents lines first truncateTo: 200) ])
			   displayColor: [ :req |
					   | textColor |
					   textColor := self theme textColor.
					   self contextClass ifNotNil: [
								   ((self repository linksForRequirement: req) anySatisfy: [
										    :link | link methodClass = self contextClass ])
									   ifFalse: [ textColor := self theme lineNumberColor ] ].
					   textColor ];
			   sortFunction:
				   [ :reqA :reqB |
				   self sortRequirementA: reqA andRequirementB: reqB ] ascending).
		  (SpCompositeTableColumn new
			   title: 'Verification';
			   addAllColumns: {
					   ((SpImageTableColumn new evaluated: [ :req |
								     (self repository isRequirementLinked: req)
									     ifTrue: [
											     (self repository isRequirementVerified: req)
												     ifTrue: [ self iconNamed: #remotesManagerAddRemote ]
												     ifFalse: [
													     self iconNamed: #remotesManagerRemoveRemote ] ]
									     ifFalse: [ self iconNamed: #smallError ] ]) width: 30).
					   (SpImageTableColumn new evaluated: [ :req |
								    (self repository verificationsForRequirement: req)
									    ifNotEmpty: [ :verif |
										    (DateAndTime fromUnixTime: verif last timeAfterExecution)
											    printString ]
									    ifEmpty: [
											    (self repository isRequirementLinked: req)
												    ifTrue: [ 'no verification' ]
												    ifFalse: [ 'link missing' ] ] ]) }) }
]

{ #category : 'layout' }
DartRequriementsPresenter >> defaultLayout [

	^ SpPanedLayout newVertical
		  add: self listPresenter;
		  add: self codePresenter;
		  yourself
]

{ #category : 'initialization' }
DartRequriementsPresenter >> initializePresenters [

	callbackBlock := [ :_ | ].

	listPresenter := self newTable.
	listPresenter addColumns: self defaultColumns.
	listPresenter beMultipleSelection.
	listPresenter whenSelectionChangedDo: [ :selection |
		self selectedItemsChanged: selection selectedItems ].
	codePresenter := self newCode.
]

{ #category : 'accessing' }
DartRequriementsPresenter >> listPresenter [

	^ listPresenter
]

{ #category : 'accessing' }
DartRequriementsPresenter >> repository [

	^ repository
]

{ #category : 'accessing' }
DartRequriementsPresenter >> repository: anObject [

	repository := anObject.
	self updatePresenter
]

{ #category : 'initialization' }
DartRequriementsPresenter >> selectedItemsChanged: aCollection [

	self callbackBlock value: aCollection.
	aCollection ifEmpty: [
			self codePresenter text: '"Select at least one requirement."'.
			^ self ].
	aCollection size = 1 ifTrue: [
			self codePresenter beForMethod: aCollection first saveMethod.
			self codePresenter text: aCollection first saveMethod sourceCode.
			^ self ].
	self codePresenter beForScripting.
	self codePresenter text: ('{<r><t><1s><r>}' expandMacrosWith: ('.<r><t>' join:
				  (aCollection collect: [ :each | each saveMethod printString ]))) expandMacros
]

{ #category : 'sorting' }
DartRequriementsPresenter >> sortRequirementA: reqA andRequirementB: reqB [

	| linkAIsAnalyzedClass linkBIsAnalyzedClass |
	linkAIsAnalyzedClass := self repository links anySatisfy: [ :link |
			                        (link requirement isSimilarTo: reqA) and: [
				                        link methodClass = self contextClass ] ].
	linkBIsAnalyzedClass := self repository links anySatisfy: [ :link |
			                        (link requirement isSimilarTo: reqB) and: [
				                        link methodClass = self contextClass ] ].
	^ (linkAIsAnalyzedClass xor: [ linkBIsAnalyzedClass not ])
		  ifFalse: [
				  linkAIsAnalyzedClass
					  ifTrue: [ -1 ]
					  ifFalse: [ 1 ] ]
		  ifTrue: [
				  reqA saveMethod printString threeWayCompareTo:
					  reqB saveMethod printString ]
]

{ #category : 'accessing' }
DartRequriementsPresenter >> updatePresenter [

	self repository ifNil: [ ^ self ].
	self listPresenter items:
		(self repository requirements sorted: [ :a :b |
			 a saveName < b saveName ]).
	self listPresenter selectFirst
]
