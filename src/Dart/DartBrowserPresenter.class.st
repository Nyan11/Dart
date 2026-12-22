Class {
	#name : 'DartBrowserPresenter',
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
	#category : 'Dart-IDE',
	#package : 'Dart',
	#tag : 'IDE'
}

{ #category : 'as yet unclassified' }
DartBrowserPresenter >> createNewLinkWithRequirement: aRequirement [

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
DartBrowserPresenter >> currentClass [

	^ currentClass
]

{ #category : 'accessing' }
DartBrowserPresenter >> currentClass: anObject [

	currentClass := anObject.
	self updatePresenter
]

{ #category : 'initialization' }
DartBrowserPresenter >> defaultLayout [

	^ SpPanedLayout newHorizontal
		  add: self requirementsTable;
		  add: self notebook;
		  yourself
]

{ #category : 'initialization' }
DartBrowserPresenter >> initializePresenters [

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
DartBrowserPresenter >> linkColumns [

	^ { ((SpStringTableColumn
		    title: 'Method'
		    evaluated: [ :link | link method printString ])
		   displayColor: [ :link |
				   link methodClass = self currentClass
					   ifTrue: [ self theme textColor ]
					   ifFalse: [ self theme lineNumberColor ] ]) }
]

{ #category : 'as yet unclassified' }
DartBrowserPresenter >> linkContextMenu [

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
DartBrowserPresenter >> linksTable [

	self instVarsInclude: nil.
	^ linksTable
]

{ #category : 'accessing' }
DartBrowserPresenter >> notebook [

	^ notebook
]

{ #category : 'accessing' }
DartBrowserPresenter >> repository [

	^ repository
]

{ #category : 'accessing' }
DartBrowserPresenter >> repository: anObject [

	repository := anObject.
	self updatePresenter
]

{ #category : 'initialization' }
DartBrowserPresenter >> requirementColumns [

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
			    evaluated: [ :req | req uuid asString ])
			   displayColor: [ :req |
					   ((self repository linksForRequirement: req) anySatisfy: [
							    :link | link methodClass = self currentClass ])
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
									    ifNotEmpty: [ :verif | (DateAndTime fromUnixTime: verif last timeAfterExecution) printString ]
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
DartBrowserPresenter >> requirementContextMenu [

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
									  self requirementsTable selectedItem saveMethod browse ] ];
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
DartBrowserPresenter >> requirementsTable [

	^ requirementsTable
]

{ #category : 'as yet unclassified' }
DartBrowserPresenter >> resultColumns [

	^ { (SpStringTableColumn
		    title: 'Receiver'
		    evaluated: [ :result | result receiver printString ]).
		(SpStringTableColumn
		    title: 'Arguments'
		    evaluated: [ :result | result arguments printString ]).
		(SpStringTableColumn
		    title: 'Return'
		    evaluated: [ :result | result returnValue printString ])
		    }
]

{ #category : 'as yet unclassified' }
DartBrowserPresenter >> resultContextMenu [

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
DartBrowserPresenter >> resultsTable [

	^ resultsTable
]

{ #category : 'initialization' }
DartBrowserPresenter >> sortRequirementA: reqA andRequirementB: reqB [

	| linkAIsAnalyzedClass linkBIsAnalyzedClass |
	linkAIsAnalyzedClass := self repository links anySatisfy: [ :link |
		                        (link requirement isSimilarTo: reqA) and: [
			                        link methodClass = self currentClass ] ].
	linkBIsAnalyzedClass := self repository links anySatisfy: [ :link |
		                        (link requirement isSimilarTo: reqB) and: [
			                        link methodClass = self currentClass ] ].
	(linkAIsAnalyzedClass xor: [ linkBIsAnalyzedClass not ])
		ifFalse: [
				linkAIsAnalyzedClass
					ifTrue: [ ^ -1 ]
					ifFalse: [ ^ 1 ] ]
		ifTrue: [
				^ reqA saveMethod printString threeWayCompareTo:
					  reqB saveMethod printString ]
]

{ #category : 'accessing' }
DartBrowserPresenter >> updatePresenter [

	self repository ifNil: [ ^ self ].
	self requirementsTable items:
		(self repository requirements sorted: [ :a :b | a saveName < b saveName ]).
	self requirementsTable selectFirst.
	
]
