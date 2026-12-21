Class {
	#name : 'DartBrowserPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'linkRepository',
		'currentClass',
		'requirementsTable',
		'notebook',
		'linksTable',
		'requirementCode',
		'resultsTable'
	],
	#category : 'DartUI',
	#package : 'DartUI'
}

{ #category : 'accessing' }
DartBrowserPresenter >> currentClass [

	^ currentClass
]

{ #category : 'accessing' }
DartBrowserPresenter >> currentClass: anObject [

	currentClass := anObject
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
									                     req storeMethod.
							                     requirementCode text:
									                     req storeMethod sourceCode ].
				                     links := self linkRepository links select: [
						                              :link |
						                              link linkedRequirementReference
						                              = req ].
				                     linksTable items: links.
				                     resultsTable items:
						                     (self linkRepository results select: [ :result | links includes: result link ]) ];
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
		    evaluated: [ :link | link linkedMethod printString ])
		   displayColor: [ :link |
				   link linkedClass = self currentClass
					   ifTrue: [ self theme textColor ]
					   ifFalse: [ self theme lineNumberColor ] ]) }
]

{ #category : 'as yet unclassified' }
DartBrowserPresenter >> linkContextMenu [

	^ SpMenuPresenter new addGroup: [ :group |
			  group
				  addItem: [ :item |
						  item
							  name: 'Browse link definition';
							  icon: (self iconNamed: #nautilus);
							  action: [ self linkRepository storeMethod browse ] ];
				  addItem: [ :item |
						  item
							  name: 'Browse link method';
							  icon: (self iconNamed: #nautilus);
							  action: [ self linksTable selectedItem linkedMethod browse ] ];
				  addItem: [ :item |
						  item
							  name: 'Browse link requirement';
							  icon: (self iconNamed: #nautilus);
							  action: [
									  self linksTable selectedItem linkedRequirementReference
										  storeMethod browse ] ] ]
]

{ #category : 'accessing' }
DartBrowserPresenter >> linkRepository [

	^ linkRepository
]

{ #category : 'accessing' }
DartBrowserPresenter >> linkRepository: anObject [

	linkRepository := anObject.

	self requirementsTable items: linkRepository federation requirementReferences.
	self requirementsTable selectFirst
]

{ #category : 'accessing' }
DartBrowserPresenter >> linksTable [ 

	^ linksTable
]

{ #category : 'accessing' }
DartBrowserPresenter >> notebook [

	^ notebook
]

{ #category : 'initialization' }
DartBrowserPresenter >> requirementColumns [

	^ {
		  ((SpImageTableColumn title: 'link' evaluated: [ :req |
				    (self linkRepository isRequirementLinked: req)
					    ifTrue: [
							    (self linkRepository isRequirementVerified: req)
								    ifTrue: [ self iconNamed: #testGreen ]
								    ifFalse: [ self iconNamed: #testYellow ] ]
					    ifFalse: [ self iconNamed: #testNotRun ] ]) width: 25).
		  ((SpStringTableColumn
			    title: 'Requirement'
			    evaluated: [ :req | req storeMethod printString ])
			   displayColor: [ :req |
					   (self linkRepository links anySatisfy: [ :link |
								    link linkedRequirementReference = req and: [
										    link linkedClass = self currentClass ] ])
						   ifTrue: [ self theme textColor ]
						   ifFalse: [ self theme lineNumberColor ] ];
			   sortFunction:
				   [ :reqA :reqB |
				   self sortRequirementA: reqA andRequirementB: reqB ] ascending).
		  (SpCompositeTableColumn new
			   title: 'Verification';
			   addAllColumns: {
					   ((SpImageTableColumn new evaluated: [ :req |
								     (self linkRepository isRequirementVerified: req)
									     ifTrue: [ self iconNamed: #thumbsUp ]
									     ifFalse: [ self iconNamed: #thumbsDown ] ]) width: 30).
					   ((SpImageTableColumn new evaluated: [ :req |
								     (self linkRepository requirementVerification: req)
									     ifNotEmpty: [ :verif |
										     verif last dateAndTime printString ]
									     ifEmpty: [ '--' ] ])) }).
			(SpCompositeTableColumn new
			   title: 'Validation';
			   addAllColumns: {
					   ((SpImageTableColumn new evaluated: [ :req |
								     (req isRequirementValidated)
									     ifTrue: [ self iconNamed: #thumbsUp ]
									     ifFalse: [ self iconNamed: #thumbsDown ] ]) width: 30).
					   ((SpImageTableColumn new evaluated: [ :req |
								     (req isRequirementValidated)
									     ifTrue: [
										     req validation time printString ]
									     ifFalse: [ '--' ] ])) }) }
]

{ #category : 'as yet unclassified' }
DartBrowserPresenter >> requirementContextMenu [

	^ SpMenuPresenter new 
	addGroup: [ :group |
			  group
				  addItem: [ :item | item
							  name: 'Validate requirement';
							  icon: (self iconNamed: #smallQA);
							  action: [
								  self requirementsTable selectedItem validate.
								self requirementsTable refresh ] ]];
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
									  (self linkRepository links select: [ :l |
											   l linkedRequirementReference
											   = self requirementsTable selectedItem ]) inspect ] ] ]
]

{ #category : 'accessing' }
DartBrowserPresenter >> requirementsTable [

	^ requirementsTable
]

{ #category : 'as yet unclassified' }
DartBrowserPresenter >> resultColumns [

	^ { ((SpStringTableColumn
		    title: 'Behavior'
		    evaluated: [ :result | result object printString ])
		   displayColor: [ :result |
				   result link linkedClass = self currentClass
					   ifTrue: [ self theme textColor ]
					   ifFalse: [ self theme lineNumberColor ] ]) }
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
	linkAIsAnalyzedClass := self linkRepository links anySatisfy: [ :link |
			                        link linkedRequirementReference = reqA
				                        and: [
				                        link linkedClass = self currentClass ] ].
	linkBIsAnalyzedClass := self linkRepository links anySatisfy: [ :link |
			                        link linkedRequirementReference = reqB
				                        and: [
				                        link linkedClass = self currentClass ] ].
	(linkAIsAnalyzedClass xor: [ linkBIsAnalyzedClass not ])
		ifFalse: [
				linkAIsAnalyzedClass
					ifTrue: [ ^ -1 ]
					ifFalse: [ ^ 1 ] ]
		ifTrue: [
				^ reqA storeMethod printString threeWayCompareTo:
					  reqB storeMethod printString ]
]
