Class {
	#name : 'DartBrowserToolMorph',
	#superclass : 'ClyBrowserToolMorph',
	#instVars : [
		'presenter',
		'analyzedClass',
		'linkRepositories',
		'browserPresenter'
	],
	#category : 'DartUI',
	#package : 'DartUI'
}

{ #category : 'as yet unclassified' }
DartBrowserToolMorph class >> federationTabActivation [

	<classAnnotation>
	^ ClyTabActivationStrategyAnnotation for: ClyClass asCalypsoItemContext
]

{ #category : 'accessing' }
DartBrowserToolMorph class >> tabOrder [

	^ -9
]

{ #category : 'initialization' }
DartBrowserToolMorph >> analyzedClass [

	^ analyzedClass
]

{ #category : 'building' }
DartBrowserToolMorph >> build [

	presenter := self makeRepositorySpecPresenter.
	self addMorph: presenter build fullFrame: LayoutFrame identity
]

{ #category : 'as yet unclassified' }
DartBrowserToolMorph >> defaultColumnsForLinkRepository: aRepository [

	^ { 
	(SpImageTableColumn title: 'link' evaluated: [ :req | (aRepository links anySatisfy: [ :link | link linkedRequirementReference = req ]) ifTrue: [ self iconNamed: #smallPushpin ] ifFalse: [ nil ] ]) width: 25.
	((SpStringTableColumn
		    title: 'Requirement'
		    evaluated: [ :req | req storeMethod printString ])
		   displayColor: [ :req |
				  ( aRepository links anySatisfy: [ :link |
							   (link linkedRequirementReference = req and: [
									    link linkedClass = self analyzedClass ]) ])
								   ifTrue: [ self theme textColor ]
								   ifFalse: [ self theme lineNumberColor ] ];
		   sortFunction: [ :reqA :reqB |
				   | linkAIsAnalyzedClass linkBIsAnalyzedClass |
				   linkAIsAnalyzedClass := aRepository links anySatisfy: [ :link | link linkedRequirementReference = reqA and: [link linkedClass = self analyzedClass] ].
				   linkBIsAnalyzedClass := aRepository links anySatisfy: [ :link | link linkedRequirementReference = reqB and: [link linkedClass = self analyzedClass] ].
				   (linkAIsAnalyzedClass xor: [ linkBIsAnalyzedClass not ])
					   ifFalse: [
							   linkAIsAnalyzedClass
								   ifTrue: [ -1 ]
								   ifFalse: [ 1 ] ]
					   ifTrue: [ reqA storeMethod printString threeWayCompareTo: reqB storeMethod printString ] ]
				   ascending)
				 }
]

{ #category : 'initialization' }
DartBrowserToolMorph >> defaultTitle [

	^ 'DART'
]

{ #category : 'initialization' }
DartBrowserToolMorph >> federationDictionary [

	^ linkRepositories
]

{ #category : 'initialization' }
DartBrowserToolMorph >> isSimilarTo: anotherBrowserTool [

	(super isSimilarTo: anotherBrowserTool) ifFalse: [ ^ false ].
	^ self analyzedClass = anotherBrowserTool analyzedClass
]

{ #category : 'testing' }
DartBrowserToolMorph >> isValidInContext: aClyFullBrowserContext [

	^ self analyzedClass = aClyFullBrowserContext lastSelectedClass
]

{ #category : 'accessing' }
DartBrowserToolMorph >> linkRepositories [

	^ linkRepositories
]

{ #category : 'as yet unclassified' }
DartBrowserToolMorph >> makeRepositorySpecPresenter [

	| notebook |
	browserPresenter ifNil: [
		browserPresenter := DartBrowserPresenter new ].
	notebook := SpNotebookPresenter new.
	self federationDictionary do: [ :repository |
			notebook addPage:
				(SpNotebookPage title: repository title provider: [
						 browserPresenter
							 linkRepository: repository;
							 currentClass: self analyzedClass ]) ].
	^ notebook
]

{ #category : 'as yet unclassified' }
DartBrowserToolMorph >> requirementColumns [

	^ {
		  (((SpStringTableColumn
			     title: 'Requirement'
			     evaluated: [ :req | req storeMethod printString ])
			    displayColor: [ :req |
					    self federationDictionary link linkedClass
					    = self analyzedClass
						    ifTrue: [ self theme textColor ]
						    ifFalse: [ self theme lineNumberColor ] ]) sortFunction:
			   [ :linkA :linkB |
				   | linkAIsAnalyzedClass linkBIsAnalyzedClass |
				   linkAIsAnalyzedClass := linkA linkedClass = self analyzedClass.
				   linkBIsAnalyzedClass := linkB linkedClass = self analyzedClass.
				   (linkAIsAnalyzedClass xor: [ linkBIsAnalyzedClass not ])
					   ifFalse: [
							   linkAIsAnalyzedClass
								   ifTrue: [ -1 ]
								   ifFalse: [ 1 ] ]
					   ifTrue: [
							   linkA linkedRequirementReference storeMethod printString
								   threeWayCompareTo:
								   linkB linkedRequirementReference storeMethod printString ] ]
				   ascending).
		  ((SpStringTableColumn
			    title: 'Method'
			    evaluated: [ :link | link linkedMethod printString ])
			   displayColor: [ :link |
					   link linkedClass = self analyzedClass
						   ifTrue: [ self theme textColor ]
						   ifFalse: [ self theme lineNumberColor ] ]) }
]

{ #category : 'initialization' }
DartBrowserToolMorph >> setUpDefaultIcon [

	self containerTab ifNil: [ ^ self ].
	(self linkRepositories anySatisfy: [ :repo |
		 repo includesClass: self analyzedClass ]) ifFalse: [
		^ self containerTab icon: (self iconNamed: #testNotRun) ].
	(self linkRepositories anySatisfy: [ :repo |
		 repo isClassValidated: self analyzedClass ]) ifFalse: [
		^ self containerTab icon: (self iconNamed: #testYellow) ].
	^ self containerTab icon: (self iconNamed: #testGreen)
]

{ #category : 'initialization' }
DartBrowserToolMorph >> setUpModelFromContext [

	analyzedClass := self context lastSelectedClass.
	linkRepositories := (Pragma allNamed: #DartLinkRepository) collect: [
		                    :p |
		                    p method methodClass instanceSide perform:
			                    p method selector ]
]
