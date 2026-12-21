Class {
	#name : 'DartBrowserToolMorphNeo',
	#superclass : 'ClyBrowserToolMorph',
	#instVars : [
		'currentClass',
		'repositories',
		'browserPresenter'
	],
	#category : 'DartNeo',
	#package : 'DartNeo'
}

{ #category : 'as yet unclassified' }
DartBrowserToolMorphNeo class >> federationTabActivation [

	<classAnnotation>
	^ ClyTabActivationStrategyAnnotation for:
		  ClyClass asCalypsoItemContext
]

{ #category : 'accessing' }
DartBrowserToolMorphNeo class >> tabOrder [

	^ -9
]

{ #category : 'building' }
DartBrowserToolMorphNeo >> build [

	| presenter |
	presenter := self makeRepositorySpecPresenter.
	self addMorph: presenter build fullFrame: LayoutFrame identity
]

{ #category : 'as yet unclassified' }
DartBrowserToolMorphNeo >> currentClass [

	^ currentClass
]

{ #category : 'initialization' }
DartBrowserToolMorphNeo >> defaultTitle [

	^ 'DART neo'
]

{ #category : 'initialization' }
DartBrowserToolMorphNeo >> isSimilarTo: anotherBrowserTool [

	(super isSimilarTo: anotherBrowserTool) ifFalse: [ ^ false ].
	^ self currentClass = anotherBrowserTool currentClass
]

{ #category : 'testing' }
DartBrowserToolMorphNeo >> isValidInContext: aClyFullBrowserContext [

	^ self currentClass = aClyFullBrowserContext lastSelectedClass
]

{ #category : 'as yet unclassified' }
DartBrowserToolMorphNeo >> makeRepositorySpecPresenter [

	| notebook |
	browserPresenter ifNil: [
		browserPresenter := DartBrowserPresenterNeo new ].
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
DartBrowserToolMorphNeo >> repositories [

	^ repositories
]

{ #category : 'initialization' }
DartBrowserToolMorphNeo >> setUpDefaultIcon [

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
DartBrowserToolMorphNeo >> setUpModelFromContext [

	currentClass := self context lastSelectedClass.
	repositories := DartFederationKeeper subclasses collect: [ :class | class repository ].
]
