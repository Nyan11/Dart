Class {
	#name : 'DartBrowserToolMorph',
	#superclass : 'ClyBrowserToolMorph',
	#instVars : [
		'presenter',
		'analyzedClass',
		'federationDictionary'
	],
	#category : 'DartUI',
	#package : 'DartUI'
}

{ #category : 'as yet unclassified' }
DartBrowserToolMorph class >> federationTabActivation [

	<classAnnotation>
	^ ClyTabActivationStrategyAnnotation for:
		  DartBrowserAnnotationContext new
]

{ #category : 'accessing' }
DartBrowserToolMorph class >> tabOrder [

	^ -10
]

{ #category : 'initialization' }
DartBrowserToolMorph >> analyzedClass [

	^ analyzedClass
]

{ #category : 'building' }
DartBrowserToolMorph >> build [

	presenter := self makeFederationSpecPresenter.
	self addMorph: presenter build fullFrame: LayoutFrame identity
]

{ #category : 'initialization' }
DartBrowserToolMorph >> defaultIconName [

	^ #smallPushpin
]

{ #category : 'initialization' }
DartBrowserToolMorph >> defaultTitle [

	^ 'DART'
]

{ #category : 'initialization' }
DartBrowserToolMorph >> federationDictionary [

	^ federationDictionary
]

{ #category : 'initialization' }
DartBrowserToolMorph >> isSimilarTo: anotherBrowserTool [

	(super isSimilarTo: anotherBrowserTool) ifFalse: [ ^ false ].
	^ self analyzedClass = anotherBrowserTool analyzedClass
]

{ #category : 'testing' }
DartBrowserToolMorph >> isValidInContext: aClyFullBrowserContext [

	| allLinkRepositories |
	self context class = aClyFullBrowserContext class ifFalse: [ ^ false ].
	allLinkRepositories := (Pragma allNamed: #DartLinkRepository)
		                       collect: [ :p |
		                       p method valueWithReceiver:
			                       p method methodClass ].

	^ self analyzedClass = aClyFullBrowserContext lastSelectedClass and: [
		  self federationDictionary isNotEmpty ]
]

{ #category : 'building' }
DartBrowserToolMorph >> makeFederationSpecPresenter [

	| notebook |
	notebook := SpNotebookPresenter new.
	self federationDictionary keysAndValuesDo: [ :repository :links | notebook addPage: (SpNotebookPage title: repository title provider: [ DartAnalyzeUI new linkRepository: repository; forLinks: links; yourself ] )].
	^ notebook
]

{ #category : 'initialization' }
DartBrowserToolMorph >> setUpModelFromContext [

	| allLinkRepositories associations |
	analyzedClass := self context lastSelectedClass.
	allLinkRepositories := (Pragma allNamed: #DartLinkRepository)
		                       collect: [ :p |
		                       p method valueWithReceiver:
			                       p method methodClass ].
	associations := allLinkRepositories collect: [ :repository |
			                repository
			                ->
			                (repository links select: [ :link |
				                 link linkedClass = analyzedClass ]) ].
	associations := associations select: [ :asso | asso value isNotEmpty ].
	federationDictionary := Dictionary newFrom: associations
]
