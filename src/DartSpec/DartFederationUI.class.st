Class {
	#name : 'DartFederationUI',
	#superclass : 'SpPresenter',
	#instVars : [
		'notebook',
		'requirementReferencesList',
		'documentReferencesTree',
		'requirementReferenceCode',
		'linkRepository',
		'selectionHandled'
	],
	#category : 'DartSpec',
	#package : 'DartSpec'
}

{ #category : 'layout' }
DartFederationUI >> defaultLayout [

	| tmp2 |
	tmp2 := SpPanedLayout newVertical.
	tmp2
		add: notebook;
		add: requirementReferenceCode.
	^ tmp2 yourself
]

{ #category : 'initialization' }
DartFederationUI >> initializePresenters [

	selectionHandled := false.
	notebook := self newNotebook.
	requirementReferencesList := self newTable.
	documentReferencesTree := self newTreeTable.
	requirementReferenceCode := self newCode.
	notebook
		addPageTitle: 'List' provider: [ requirementReferencesList ];
		addPageTitle: 'Tree' provider: [ documentReferencesTree ].
	documentReferencesTree children: [ :arg1 |
			self linkRepository federation requirementReferences select: [ :arg2 |
				arg1 isDocumentReference and: [ arg2 documentReference = arg1 ] ] ].
	requirementReferencesList whenSelectedItemChangedDo: [ :arg3 |
		self selectedItemChanged: arg3 ].
	documentReferencesTree whenSelectedItemChangedDo: [ :arg4 |
		self selectedItemChanged: arg4 ]
]

{ #category : 'accessing' }
DartFederationUI >> linkRepository [

	^ linkRepository
]

{ #category : 'accessing' }
DartFederationUI >> linkRepository: anObject [

	linkRepository := anObject.
	self updatePresenter
]

{ #category : 'initialization' }
DartFederationUI >> selectedItemChanged: arg1 [

	self selectionHandled ifTrue: [ ^ self ].
	nil.
	self
		selectionHandled: true;
		unselectAll.
	arg1
		ifNil: [
				self selectionHandled: false.
				^ self ]
		ifNotNil: [ arg1 ].
	arg1 isDocumentReference ifTrue: [
		documentReferencesTree selectItem: arg1 ].
	arg1 isRequirementReference ifTrue: [
			requirementReferencesList selectItem: arg1.
			documentReferencesTree selectPath:
				(documentReferencesTree pathIndexOf: {
						 arg1 documentReference.
						 arg1 }).
			requirementReferenceCode text: arg1 contents ].
	self selectionHandled: false
]

{ #category : 'accessing' }
DartFederationUI >> selectionHandled [

	^ selectionHandled
]

{ #category : 'accessing' }
DartFederationUI >> selectionHandled: arg1 [

	selectionHandled := arg1
]

{ #category : 'api - selection' }
DartFederationUI >> unselectAll [

	requirementReferencesList unselectAll.
	documentReferencesTree unselectAll.
	requirementReferenceCode text: ''
]

{ #category : 'accessing' }
DartFederationUI >> updatePresenter [

	super updatePresenter.
	self linkRepository ifNil: [ ^ self ].
	requirementReferencesList items:
		self linkRepository federation requirementReferences.
	documentReferencesTree items: self linkRepository federation documentReferences
]
