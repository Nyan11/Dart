Class {
	#name : 'DartBrowserToolMorph',
	#superclass : 'ClyBrowserToolMorph',
	#instVars : [
		'currentClass',
		'repositories',
		'browserPresenter'
	],
	#category : 'Dart',
	#package : 'Dart'
}

{ #category : 'as yet unclassified' }
DartBrowserToolMorph class >> federationTabActivation [

	<classAnnotation>
	^ ClyTabActivationStrategyAnnotation for:
		  DartBrowserAnnotationContext new
]

{ #category : 'accessing' }
DartBrowserToolMorph class >> tabOrder [

	^ -9
]

{ #category : 'building' }
DartBrowserToolMorph >> build [

	| presenter |
	presenter := self makeRepositorySpecPresenter.
	self addMorph: presenter build fullFrame: LayoutFrame identity
]

{ #category : 'as yet unclassified' }
DartBrowserToolMorph >> currentClass [

	^ currentClass
]

{ #category : 'initialization' }
DartBrowserToolMorph >> defaultTitle [

	^ 'DART neo'
]

{ #category : 'initialization' }
DartBrowserToolMorph >> isSimilarTo: anotherBrowserTool [

	(super isSimilarTo: anotherBrowserTool) ifFalse: [ ^ false ].
	^ self currentClass = anotherBrowserTool currentClass
]

{ #category : 'testing' }
DartBrowserToolMorph >> isValidInContext: aClyFullBrowserContext [

	^ self currentClass = aClyFullBrowserContext lastSelectedClass
]

{ #category : 'as yet unclassified' }
DartBrowserToolMorph >> makeRepositorySpecPresenter [

	| notebook |
	browserPresenter ifNil: [
		browserPresenter := DartBrowserPresenter new ].
	notebook := SpNotebookPresenter new.
	self repositories do: [ :repository |
			notebook addPage:
				(SpNotebookPage title: repository class projectName provider: [
						 browserPresenter
							 repository: repository;
							 currentClass: self currentClass ]) ].
	^ notebook
]

{ #category : 'as yet unclassified' }
DartBrowserToolMorph >> repositories [

	^ repositories
]

{ #category : 'initialization' }
DartBrowserToolMorph >> setUpDefaultIcon [

	^ nil
	"self containerTab ifNil: [ ^ self ].
	(self linkRepositories anySatisfy: [ :repo |
		 repo includesClass: self analyzedClass ]) ifFalse: [
		^ self containerTab icon: (self iconNamed: #testNotRun) ].
	(self linkRepositories anySatisfy: [ :repo |
		 repo isClassValidated: self analyzedClass ]) ifFalse: [
		^ self containerTab icon: (self iconNamed: #testYellow) ].
	^ self containerTab icon: (self iconNamed: #testGreen)"
]

{ #category : 'initialization' }
DartBrowserToolMorph >> setUpModelFromContext [

	currentClass := self context lastSelectedClass.
	repositories := DartRepository allRepositories
]
