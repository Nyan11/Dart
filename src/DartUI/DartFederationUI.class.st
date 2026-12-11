Class {
	#name : 'DartFederationUI',
	#superclass : 'DartAbstractUI',
	#instVars : [
		'requirementReferenceCodePresenter'
	],
	#category : 'DartUI',
	#package : 'DartUI'
}

{ #category : 'layout' }
DartFederationUI >> defaultLayout [

	^ SpPanedLayout newVertical
		  add: self listPresenter;
		  add: self requirementReferenceCodePresenter;
		  yourself
]

{ #category : 'initialization' }
DartFederationUI >> initializePresenters [

	super initializePresenters.
	requirementReferenceCodePresenter := self newCode
]

{ #category : 'accessing' }
DartFederationUI >> itemsInRepository [

	^ self linkRepository federation requirementReferences
]

{ #category : 'initialization' }
DartFederationUI >> listPresenterColumns [

	self linkRepository ifNil: [ ^ { (SpStringTableColumn
			   title: 'ID'
			   evaluated: [ :item | item storeMethod selector ]) } ].
	^ {
		  (SpStringTableColumn
			   title: 'ID'
			   evaluated: [ :item | item storeMethod selector ]).
		  (SpStringTableColumn title: 'Links' evaluated: [ :item |
				   (self linkRepository links select: [ :each |
					    each linkedRequirementReference = item ]) size printString ]).
			(SpStringTableColumn title: 'Results' evaluated: [ :item |
				   (self linkRepository results select: [ :each |
					    each linkedRequirementReference = item ]) size printString ]) }
]

{ #category : 'api - selection' }
DartFederationUI >> requirementReferenceCodePresenter [

	^ requirementReferenceCodePresenter
]

{ #category : 'initialization' }
DartFederationUI >> updateSelection: aRequirementReference [

	| storeMethod |
	aRequirementReference ifEmpty: [ 
		requirementReferenceCodePresenter text: ''.
		^ self ].
	storeMethod := aRequirementReference first storeMethod.
	requirementReferenceCodePresenter beForMethod: storeMethod.
	requirementReferenceCodePresenter text: storeMethod sourceCode
]
