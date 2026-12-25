Class {
	#name : 'DartRepository',
	#superclass : 'Object',
	#instVars : [
		'links',
		'requirements',
		'verifications',
		'codeInstrumentation'
	],
	#classInstVars : [
		'repository'
	],
	#category : 'Dart-Core',
	#package : 'Dart',
	#tag : 'Core'
}

{ #category : 'as yet unclassified' }
DartRepository class >> allRepositories [

	^ self subclasses collect: [ :class | class repository ]
]

{ #category : 'testing' }
DartRepository class >> includesBaselines [

	^ { }
]

{ #category : 'testing' }
DartRepository class >> includesPackages [

	^ { self } , (self includesBaselines flatCollect: [ :baseline |
		  baseline new project version packages collect: [ :each |
			  each name ] ])
]

{ #category : 'as yet unclassified' }
DartRepository class >> projectName [

	^ self subclassResponsibility
]

{ #category : 'as yet unclassified' }
DartRepository class >> repository [

	"<DartRepository>"
	repository ifNil: [ self updateRepository ].
	^ repository
]

{ #category : 'initialization' }
DartRepository class >> reset [

	<script: 'self reset'>
	repository ifNotNil: [ repository stopCodeInstrumentation ].
	repository := nil.
	self allSubclassesDo: [ :each | each reset ]
]

{ #category : 'as yet unclassified' }
DartRepository class >> updateRepository [

	| requirements links |
	repository ifNil: [ repository := self new ].
	requirements := (Pragma allNamed: #DartRequirement in: self class)
		                collect: [ :p | p method valueWithReceiver: self ].
	links := (Pragma allNamed: #DartLink in: self class) collect: [ :p |
		         p method valueWithReceiver: self ].
	repository addLinks: links.
	repository addRequirements: requirements
]

{ #category : 'adding' }
DartRepository >> addLink: aLink [

	(self findLink: aLink ifNotFound: [ self links add: aLink ])
]

{ #category : 'adding' }
DartRepository >> addLinks: aCollection [

	aCollection do: [ :link | self addLink: link ]
]

{ #category : 'adding' }
DartRepository >> addRequirement: aRequirement [

	self findRequirement: aRequirement ifNotFound: [ self requirements add: aRequirement ]

]

{ #category : 'adding' }
DartRepository >> addRequirements: aCollection [

	aCollection do: [ :req | self addRequirement: req ]
]

{ #category : 'adding' }
DartRepository >> addVerification: aVerification [

	self verifications add: aVerification
]

{ #category : 'adding' }
DartRepository >> addVerifications: aCollection [

	self verifications addAll: aCollection
]

{ #category : 'accessing' }
DartRepository >> codeInstrumentation [

	^ codeInstrumentation
]

{ #category : 'code generation' }
DartRepository >> createLinkWithRequirement: aDartRequirement withClass: aClass withSelector: aString [

	DartLink new
		requirement: aDartRequirement;
		methodClass: aClass;
		methodSelector: aString asSymbol;
		saveOn: self class
]

{ #category : 'code generation' }
DartRepository >> deleteLink: aLink [

	aLink saveMethod methodClass removeSelector: aLink saveName asSymbol
]

{ #category : 'as yet unclassified' }
DartRepository >> dictionaryObjectsVerification [

	| dictionary |
	dictionary := Dictionary new.
	self verifications do: [ :verif |
			dictionary
				at: verif receiver
				ifPresent: [ :col | col add: verif ]
				ifAbsentPut: [ OrderedCollection with: verif ].
			dictionary
				at: verif returnValue
				ifPresent: [ :col | col add: verif ]
				ifAbsentPut: [ OrderedCollection with: verif ].
			verif arguments do: [ :argument |
					dictionary
						at: argument
						ifPresent: [ :col | col add: verif ]
						ifAbsentPut: [ OrderedCollection with: verif ] ] ].
	^ dictionary
]

{ #category : 'finalization' }
DartRepository >> finalize [

	SystemAnnouncer uniqueInstance unsubscribe: self.
	self stopCodeInstrumentation
]

{ #category : 'finding/searching' }
DartRepository >> findLink: aDartLink [

	^ self findLink: aDartLink ifNotFound: [ Error new signal: 'Link not in repository.' ]
]

{ #category : 'finding/searching' }
DartRepository >> findLink: aDartLink ifNotFound: aBlock [

	(self links select: [ :link | link isSimilarTo: aDartLink ])
		ifEmpty: [ ^ aBlock value ]
		ifNotEmpty: [ :col | ^ col first ]
]

{ #category : 'finding/searching' }
DartRepository >> findRequirement: aDartRequirement [

	^ self
		  findRequirement: aDartRequirement
		  ifNotFound: [ Error new signal: 'Requqirement not in repository.' ]
]

{ #category : 'finding/searching' }
DartRepository >> findRequirement: aDartLink ifNotFound: aBlock [

	(self requirements select: [ :req | req isSimilarTo: aDartLink ])
		ifEmpty: [ ^ aBlock value ]
		ifNotEmpty: [ :col | ^ col first ]
]

{ #category : 'initialization' }
DartRepository >> initialize [

	super initialize.

	codeInstrumentation := DartDpCodeInstrumentation new
		                       repository: self;
		                       yourself.

	requirements := OrderedCollection new.
	links := OrderedCollection new.
	verifications := OrderedCollection new.

	SystemAnnouncer uniqueInstance unsubscribe: self.
	SystemAnnouncer uniqueInstance weak
		when: MethodAdded
		send: #methodAdded:
		to: self.
	SystemAnnouncer uniqueInstance weak
		when: MethodModified
		send: #methodModified:
		to: self.
	SystemAnnouncer uniqueInstance weak
		when: MethodRemoved
		send: #methodRemoved:
		to: self
]

{ #category : 'instrumentation' }
DartRepository >> isCodeInstrumented [

	^ self codeInstrumentation isStarted
]

{ #category : 'testing' }
DartRepository >> isLinkIsVerified: aLink [

	^ (self verificationsForLink: aLink) isNotEmpty
]

{ #category : 'testing' }
DartRepository >> isRequirementLinked: aDartRequirement [

	^ self links anySatisfy: [ :link |
		link requirement isSimilarTo: aDartRequirement ]
]

{ #category : 'testing' }
DartRepository >> isRequirementVerified: aRequirement [

	(self linksForRequirement: aRequirement) ifNotEmpty: [ :col |
		^ col allSatisfy: [ :link | self isLinkIsVerified: link ] ].
	^ false
]

{ #category : 'accessing' }
DartRepository >> links [

	^ links
]

{ #category : 'finding/searching' }
DartRepository >> linksForClass: aClass [ 

	^ self links select: [:link | link methodClass = aClass ].
]

{ #category : 'finding/searching' }
DartRepository >> linksForMethod: aMethod [

	^ self links select: [ :link | link methodClass = aMethod methodClass and: [ link methodSelector = aMethod selector ]]
]

{ #category : 'finding/searching' }
DartRepository >> linksForRequirement: aRequirement [

	^ self links select: [ :link | link requirement isSimilarTo: aRequirement ]
]

{ #category : 'system annoucements' }
DartRepository >> methodAdded: anEvent [

	(self class includesPackages includes: anEvent method methodClass package) ifFalse: [ ^ self ].
	(anEvent method hasPragmaNamed: #DartLink) ifTrue: [
		self addLink: (anEvent method valueWithReceiver: self class) ].
	(anEvent method hasPragmaNamed: #DartRequirement) ifTrue: [
		self addRequirement: (anEvent method valueWithReceiver: self class) ].
	(self linksForClass: anEvent method methodClass) do: [ :each |
		each updateLink ]
]

{ #category : 'system annoucements' }
DartRepository >> methodModified: anEvent [

	(self class includesPackages includes:
		 anEvent method methodClass package) ifFalse: [ ^ self ].
	(anEvent oldMethod hasPragmaNamed: #DartLink) ifTrue: [
			| old new |
			old := anEvent oldMethod valueWithReceiver: self class.
			new := anEvent method valueWithReceiver: self class.
			(old isSimilarTo: new)
				ifTrue: [ (self findLink: new) updateLinkWith: new ]
				ifFalse: [
						self removeLink: old.
						self addLink: new ] ].
	(anEvent oldMethod hasPragmaNamed: #DartRequirement) ifTrue: [
			| old new |
			old := anEvent oldMethod valueWithReceiver: self class.
			new := anEvent method valueWithReceiver: self class.
			(old isSimilarTo: new) ifFalse: [
					self removeRequirement: old.
					self addRequirement: new ] ].
	(self linksForClass: anEvent method methodClass) do: [ :each |
		each updateLink ]
]

{ #category : 'system annoucements' }
DartRepository >> methodRemoved: anEvent [

	(self class includesPackages includes:
		 anEvent method methodClass package) ifFalse: [ ^ self ].
	(anEvent method hasPragmaNamed: #DartLink) ifTrue: [
			self
				removeLink: (anEvent method valueWithReceiver: self class)
				ifNotFound: [ ] ].
	(anEvent method hasPragmaNamed: #DartRequirement) ifTrue: [
			self
				removeRequirement: (anEvent method valueWithReceiver: self class)
				ifNotFound: [ ] ].
	(self linksForClass: anEvent method methodClass) do: [ :each |
		each updateLink ]
]

{ #category : 'code generation' }
DartRepository >> removeLink: aDartLink [

	self
		removeLink: aDartLink
		ifNotFound: [ ^ Error new signal: 'Link not in repository.' ]
]

{ #category : 'removing' }
DartRepository >> removeLink: aDartLink ifNotFound: aBlock [

	| link |
	link := self findLink: aDartLink ifNotFound: [ ^ aBlock value ].
	self links remove: link.
	self verifications removeAll: (self verificationsForLink: link)
]

{ #category : 'removing' }
DartRepository >> removeRequirement: aDartRequirement [

	self
		removeRequirement: aDartRequirement
		ifNotFound: [ ^ Error new signal: 'Requirement not in repository.' ]
]

{ #category : 'removing' }
DartRepository >> removeRequirement: aDartRequirement ifNotFound: aBlock [

	| requirement |
	requirement := self findRequirement: aDartRequirement ifNotFound: [ ^ aBlock value ].
	self requirements remove: requirement.
	(self linksForRequirement: requirement) do: [ :each |
		each requirement: nil ]
]

{ #category : 'accessing' }
DartRepository >> requirements [

	^ requirements
]

{ #category : 'instrumentation' }
DartRepository >> startCodeInstrumentation [

	SystemAnnouncer uniqueInstance unsubscribe: self.
	self codeInstrumentation startCodeInstrumentation
]

{ #category : 'instrumentation' }
DartRepository >> stopCodeInstrumentation [

	self codeInstrumentation stopCodeInstrumentation.
	SystemAnnouncer uniqueInstance unsubscribe: self.
	SystemAnnouncer uniqueInstance weak
		when: MethodAdded
		send: #methodAdded:
		to: self.
	SystemAnnouncer uniqueInstance weak
		when: MethodModified
		send: #methodModified:
		to: self.
	SystemAnnouncer uniqueInstance weak
		when: MethodRemoved
		send: #methodRemoved:
		to: self
]

{ #category : 'accessing' }
DartRepository >> verifications [

	^ verifications
]

{ #category : 'finding/searching' }
DartRepository >> verificationsForLink: aDartLink [

	^ self verifications select: [ :each | each link isSimilarTo: aDartLink ].
]

{ #category : 'finding/searching' }
DartRepository >> verificationsForRequirement: aRequirement [

	^ self verifications select: [ :result |
		  result requirement isSimilarTo: aRequirement ]
]
