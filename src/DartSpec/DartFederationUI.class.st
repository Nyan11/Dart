Class {
	#name : 'DartFederationUI',
	#superclass : 'DartAbstractUI',
	#instVars : [
		'requirementReferenceCodePresenter'
	],
	#category : 'DartSpec',
	#package : 'DartSpec'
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
	requirementReferenceCodePresenter := self newCode.
	
]

{ #category : 'accessing' }
DartFederationUI >> itemsInRepository [

	^ self linkRepository federation requirementReferences
]

{ #category : 'api - selection' }
DartFederationUI >> requirementReferenceCodePresenter [

	^ requirementReferenceCodePresenter
]

{ #category : 'api - selection' }
DartFederationUI >> unselectAll [

	requirementReferenceCodePresenter text: ''
]

{ #category : 'initialization' }
DartFederationUI >> updateSelection: aRequirementReference [

	requirementReferenceCodePresenter beForMethod:
		aRequirementReference storeMethod.
	requirementReferenceCodePresenter text:
		aRequirementReference storeMethod sourceCode
]
