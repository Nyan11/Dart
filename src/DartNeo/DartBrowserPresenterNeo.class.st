Class {
	#name : 'DartBrowserPresenterNeo',
	#superclass : 'SpPresenter',
	#instVars : [
		'repository',
		'currentClass',
		'requirementsTable',
		'notebook',
		'linksTable',
		'requirementCode',
		'resultsTable'
	],
	#category : 'DartNeo',
	#package : 'DartNeo'
}

{ #category : 'as yet unclassified' }
DartBrowserPresenterNeo >> createNewLinkWithRequirement: aRequirement [

	| applicants entryCompletion textPresenter |
	applicants := self currentClass allSelectors sorted.
	entryCompletion := EntryCompletion new
		                   dataSourceBlock: [ :currText | applicants ];
		                   filterBlock: [ :currApplicant :currText |
				                   currText size > 2 and: [
							                   currApplicant asUppercase
								                   includesSubstring:
									                   currText asString asUppercase ] ].
	textPresenter := SpTextInputFieldPresenter new
		                 text: 'initialize';
		                 entryCompletion: entryCompletion yourself.
	textPresenter openDialog
		okAction: [
				self repository
					createLinkWithRequirement: aRequirement
					withClass: self currentClass
					withSelector: textPresenter text ];
		yourself
]

{ #category : 'accessing' }
DartBrowserPresenterNeo >> currentClass [

	^ currentClass
]

{ #category : 'accessing' }
DartBrowserPresenterNeo >> currentClass: anObject [

	currentClass := anObject
]

{ #category : 'initialization' }
DartBrowserPresenterNeo >> defaultLayout [

	^ SpPanedLayout newHorizontal
		  add: self requirementsTable;
		  add: self notebook;
		  yourself
]

{ #category : 'initialization' }
DartBrowserPresenterNeo >> initializePresenters [

	super initializePresenters.
	requirementsTable := self newTable
		                     columns: self requirementColumns;
		                     contextMenu: self requirementContextMenu;
		                     whenSelectedItemChangedDo: [ :req |
				                     | links |
				                     req ifNotNil: [
							                     requirementCode beForMethod:
									                     req saveMethod.
							                     requirementCode text:
									                     req saveMethod sourceCode ].
				                     links := self repository
					                              linksForRequirement: req.
				                     linksTable items: links.
				                     resultsTable items:
						                     (self repository verificationsForRequirement: req) ];
		                     yourself.
	requirementCode := self newCode.
	notebook := self newNotebook.
	linksTable := self newTable
		              columns: self linkColumns;
		              contextMenu: self linkContextMenu;
		              yourself.

	resultsTable := self newTable
		                columns: self resultColumns;
		                contextMenu: self resultContextMenu;
		                yourself.

	notebook addPage:
		(SpNotebookPage title: 'Contents' provider: [ requirementCode ]).
	notebook addPage:
		(SpNotebookPage title: 'Links' provider: [ linksTable ]).
	notebook addPage:
		(SpNotebookPage title: 'Results' provider: [ resultsTable ])
]

{ #category : 'accessing' }
DartBrowserPresenterNeo >> linkColumns [

	^ { ((SpStringTableColumn
		    title: 'Method'
		    evaluated: [ :link | link method printString ])
		   displayColor: [ :link |
				   link methodClass = self currentClass
					   ifTrue: [ self theme textColor ]
					   ifFalse: [ self theme lineNumberColor ] ]) }
]

{ #category : 'as yet unclassified' }
DartBrowserPresenterNeo >> linkContextMenu [

	^ SpMenuPresenter new addGroup: [ :group |
			  group
			addItem: [ :item |
						  item
							  name: 'Inspect';
							  icon: (self iconNamed: #inspect);
							  action: [ self linksTable selectedItem inspect ] ];
				  addItem: [ :item |
						  item
							  name: 'Browse link saving method';
							  icon: (self iconNamed: #nautilus);
							  action: [ self linksTable selectedItem saveMethod browse ] ];
				  addItem: [ :item |
						  item
							  name: 'Browse link method';
							  icon: (self iconNamed: #nautilus);
							  action: [ self linksTable selectedItem method browse ] ];
				  addItem: [ :item |
						  item
							  name: 'Browse link requirement';
							  icon: (self iconNamed: #nautilus);
							  action: [
									  self linksTable selectedItem linkedRequirementReference
										  saveMethod browse ] ] ]
]

{ #category : 'accessing' }
DartBrowserPresenterNeo >> linksTable [ 

	^ linksTable
]

{ #category : 'accessing' }
DartBrowserPresenterNeo >> notebook [

	^ notebook
]

{ #category : 'accessing' }
DartBrowserPresenterNeo >> repository [

	^ repository
]

{ #category : 'accessing' }
DartBrowserPresenterNeo >> repository: anObject [

	repository := anObject.

	self requirementsTable items: repository requirements.
	self requirementsTable selectFirst
]

{ #category : 'initialization' }
DartBrowserPresenterNeo >> requirementColumns [

	^ {
		  ((SpImageTableColumn title: 'link' evaluated: [ :req |
				    (self repository isRequirementLinked: req)
					    ifTrue: [
							    (self repository isRequirementVerified: req)
								    ifTrue: [ self iconNamed: #testGreen ]
								    ifFalse: [ self iconNamed: #testNotRun ] ]
					    ifFalse: [ self iconNamed: #blank ] ]) width: 25).
		  ((SpStringTableColumn
			    title: 'Requirement'
			    evaluated: [ :req | req saveMethod printString ])
			   displayColor: [ :req |
					   (self repository links anySatisfy: [ :link |
							    (link requirement isSimilarTo: req) and: [
									    link methodClass = self currentClass ] ])
						   ifTrue: [ self theme textColor ]
						   ifFalse: [ self theme lineNumberColor ] ];
			   sortFunction:
				   [ :reqA :reqB |
				   self sortRequirementA: reqA andRequirementB: reqB ] ascending).
		  (SpCompositeTableColumn new
			   title: 'Verification';
			   addAllColumns: {
					   ((SpImageTableColumn new evaluated: [ :req |
								     (self repository isRequirementVerified: req)
									     ifTrue: [ self iconNamed: #thumbsUp ]
									     ifFalse: [ self iconNamed: #thumbsDown ] ]) width: 30).
					   (SpImageTableColumn new evaluated: [ :req |
								    (self repository verificationsForRequirement: req)
									    ifNotEmpty: [ :verif |
										    verif last dateAndTime printString ]
									    ifEmpty: [ '--' ] ]) }).
		  (SpCompositeTableColumn new
			   title: 'Validation';
			   addAllColumns: {
					   ((SpImageTableColumn new evaluated: [ :req |
								     req isRequirementValidated
									     ifTrue: [ self iconNamed: #thumbsUp ]
									     ifFalse: [ self iconNamed: #thumbsDown ] ]) width: 30).
					   (SpImageTableColumn new evaluated: [ :req |
								    req isRequirementValidated
									    ifTrue: [ req validation time printString ]
									    ifFalse: [ '--' ] ]) }) }
]

{ #category : 'as yet unclassified' }
DartBrowserPresenterNeo >> requirementContextMenu [

	^ SpMenuPresenter new
		  addGroup: [ :group |
				  group addItem: [ :item |
							  item
								  name: 'Create a new link to current Class';
								  icon: (self iconNamed: #add);
								  action: [
										  self createNewLinkWithRequirement:
												  self requirementsTable selectedItem.
										  self linksTable refresh ] ] ];
		  addGroup: [ :group |
				  group addItem: [ :item |
						  item
							  name: 'Validate requirement';
							  icon: (self iconNamed: #smallQA);
							  action: [
									  self requirementsTable selectedItem validate.
									  self requirementsTable refresh ] ] ];
		  addGroup: [ :group |
				  group
					  addItem: [ :item |
							  item
								  name: 'Browse requirement';
								  icon: (self iconNamed: #nautilus);
								  action: [
									  self requirementsTable selectedItem storeMethod browse ] ];
					  addItem: [ :item |
							  item
								  name: 'Inspect all links';
								  icon: (self iconNamed: #inspect);
								  action: [
										  (self repository links select: [ :l |
												   l requirement = self requirementsTable selectedItem ])
											  inspect ] ] ]
]

{ #category : 'accessing' }
DartBrowserPresenterNeo >> requirementsTable [

	^ requirementsTable
]

{ #category : 'as yet unclassified' }
DartBrowserPresenterNeo >> resultColumns [

	^ { ((SpStringTableColumn
		    title: 'Behavior'
		    evaluated: [ :result | result object printString ])
		   displayColor: [ :result |
				   result link linkedClass = self currentClass
					   ifTrue: [ self theme textColor ]
					   ifFalse: [ self theme lineNumberColor ] ]) }
]

{ #category : 'as yet unclassified' }
DartBrowserPresenterNeo >> resultContextMenu [

	^ SpMenuPresenter new addGroup: [ :group |
			  group
			addItem: [ :item |
						  item
							  name: 'Inspect result';
							  icon: (self iconNamed: #inspect);
							  action: [self resultsTable selectedItem inspect ] ];
				  addItem: [ :item |
						  item
							  name: 'Inspect object';
							  icon: (self iconNamed: #inspect);
							  action: [self resultsTable selectedItem object inspect ] ];
				  addItem: [ :item |
						  item
							  name: 'Browse object';
							  icon: (self iconNamed: #nautilus);
							  action: [ self resultsTable selectedItem object browse ] ]
				   ]
]

{ #category : 'as yet unclassified' }
DartBrowserPresenterNeo >> resultsTable [

	^ resultsTable
]

{ #category : 'initialization' }
DartBrowserPresenterNeo >> sortRequirementA: reqA andRequirementB: reqB [

	| linkAIsAnalyzedClass linkBIsAnalyzedClass |
	linkAIsAnalyzedClass := self repository links anySatisfy: [ :link |
			                        link requirement = reqA
				                        and: [
				                        link linkedClass = self currentClass ] ].
	linkBIsAnalyzedClass := self repository links anySatisfy: [ :link |
			                        link requirement = reqB
				                        and: [
				                        link linkedClass = self currentClass ] ].
	(linkAIsAnalyzedClass xor: [ linkBIsAnalyzedClass not ])
		ifFalse: [
				linkAIsAnalyzedClass
					ifTrue: [ ^ -1 ]
					ifFalse: [ ^ 1 ] ]
		ifTrue: [
				^ reqA saveMethod printString threeWayCompareTo:
					  reqB saveMethod printString ]
]
