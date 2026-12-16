Class {
	#name : 'DartFederationKeeper',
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
	#category : 'DartNeo',
	#package : 'DartNeo'
}

{ #category : 'as yet unclassified' }
DartFederationKeeper class >> federation [

	<DartFederation>
	| requirements |
	requirements := (Pragma allNamed: #DartRequirement in: self)
		                collect: [ :p | p method valueWithReceiver: self ].
	^ self new addAllRequirementReferences:
		  requirements
]

{ #category : 'as yet unclassified' }
DartFederationKeeper class >> projectName [

	^ self subclassResponsibility
]

{ #category : 'as yet unclassified' }
DartFederationKeeper class >> repository [

	"<DartRepository>"
	repository ifNil: [ self updateRepository ].
	^ repository
]

{ #category : 'initialization' }
DartFederationKeeper class >> reset [

	<script: 'self reset'>
	repository := nil
]

{ #category : 'as yet unclassified' }
DartFederationKeeper class >> updateRepository [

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
DartFederationKeeper >> addLink: aLink [

	self findLink: aLink ifNotFound: [ self links add: aLink ]
	
]

{ #category : 'adding' }
DartFederationKeeper >> addLinks: aCollection [

	aCollection do: [ :link | self addLink: link ]
]

{ #category : 'adding' }
DartFederationKeeper >> addRequirement: aRequirement [

	self findRequirement: aRequirement ifNotFound: [ self requirements add: aRequirement ]

]

{ #category : 'adding' }
DartFederationKeeper >> addRequirements: aCollection [

	aCollection do: [ :req | self addRequirement: req ]
]

{ #category : 'adding' }
DartFederationKeeper >> addVerification: aVerification [

	self verifications add: aVerification
]

{ #category : 'accessing' }
DartFederationKeeper >> codeInstrumentation [

	^ codeInstrumentation
]

{ #category : 'code generation' }
DartFederationKeeper >> createLinkWithRequirement: aDartRequirement withClass: aClass withSelector: aString [

	DartLinkNeo new
		requirement: aDartRequirement;
		methodClass: aClass;
		methodSelector: aString asSymbol;
		saveOn: self class
]

{ #category : 'finalization' }
DartFederationKeeper >> finalize [

	SystemAnnouncer uniqueInstance unsubscribe: self.
	self stopCodeInstrumentation
]

{ #category : 'finding/searching' }
DartFederationKeeper >> findLink: aDartLink [

	^ self findLink: aDartLink ifNotFound: [ Error new signal: 'Link not in repository.' ]
]

{ #category : 'finding/searching' }
DartFederationKeeper >> findLink: aDartLink ifNotFound: aBlock [

	(self links select: [ :link | link isSimilarTo: aDartLink ])
		ifEmpty: [ ^ aBlock value ]
		ifNotEmpty: [ :col | ^ col first ]
]

{ #category : 'finding/searching' }
DartFederationKeeper >> findRequirement: aDartRequirement [

	^ self
		  findRequirement: aDartRequirement
		  ifNotFound: [ Error new signal: 'Requqirement not in repository.' ]
]

{ #category : 'finding/searching' }
DartFederationKeeper >> findRequirement: aDartLink ifNotFound: aBlock [

	(self requirements select: [ :req | req isSimilarTo: aDartLink ])
		ifEmpty: [ ^ aBlock value ]
		ifNotEmpty: [ :col | ^ col first ]
]

{ #category : 'initialization' }
DartFederationKeeper >> initialize [

	super initialize.

	codeInstrumentation := DartCodeInstrumentation new repository: self; yourself.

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
DartFederationKeeper >> isCodeInstrumented [

	^ self codeInstrumentation isStarted
]

{ #category : 'testing' }
DartFederationKeeper >> isRequirementLinked: aDartRequirement [

	^ self links anySatisfy: [ :link |
		link requirement isSimilarTo: aDartRequirement ]
]

{ #category : 'testing' }
DartFederationKeeper >> isRequirementVerified: aRequirement [

	^ self verifications anySatisfy: [ :result |
		  result requirement isSimilarTo: aRequirement ]
]

{ #category : 'accessing' }
DartFederationKeeper >> links [

	^ links
]

{ #category : 'finding/searching' }
DartFederationKeeper >> linksForClass: aClass [ 

	^ self links select: [:link | link methodClass = aClass ].
]

{ #category : 'finding/searching' }
DartFederationKeeper >> linksForRequirement: aRequirement [

	^ self links select: [ :link | link requirement isSimilarTo: aRequirement ]
]

{ #category : 'system annoucements' }
DartFederationKeeper >> methodAdded: anEvent [

	(anEvent method hasPragmaNamed: #DartLink) ifTrue: [
		self addLink: (anEvent method valueWithReceiver: self class) ].
	(anEvent method hasPragmaNamed: #DartRequirement) ifTrue: [
		self addRequirement: (anEvent method valueWithReceiver: self class) ].
	(self linksForClass: anEvent method methodClass) do: [ :each |
		each updateLink ]
]

{ #category : 'system annoucements' }
DartFederationKeeper >> methodModified: anEvent [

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
DartFederationKeeper >> methodRemoved: anEvent [

	(anEvent method hasPragmaNamed: #DartLink) ifTrue: [
		self removeLink: (anEvent method valueWithReceiver: self class) ifNotFound: [  ] ].
	(anEvent method hasPragmaNamed: #DartRequirement) ifTrue: [
		self removeRequirement:
			(anEvent method valueWithReceiver: self class) ifNotFound: [  ] ].
	(self linksForClass: anEvent method methodClass) do: [ :each |
		each updateLink ]
]

{ #category : 'removing' }
DartFederationKeeper >> removeLink: aDartLink [

	self
		removeLink: aDartLink
		ifNotFound: [ ^ Error new signal: 'Link not in repository.' ]
]

{ #category : 'removing' }
DartFederationKeeper >> removeLink: aDartLink ifNotFound: aBlock [

	| link |
	link := self findLink: aDartLink ifNotFound: [ ^ aBlock value ].
	self links remove: link.
	self verifications removeAll: (self verificationsForLink: link)
]

{ #category : 'removing' }
DartFederationKeeper >> removeRequirement: aDartRequirement [

	self
		removeRequirement: aDartRequirement
		ifNotFound: [ ^ Error new signal: 'Requirement not in repository.' ]
]

{ #category : 'removing' }
DartFederationKeeper >> removeRequirement: aDartRequirement ifNotFound: aBlock [

	| requirement |
	requirement := self findRequirement: aDartRequirement ifNotFound: [ ^ aBlock value ].
	self requirements remove: requirement.
	(self linksForRequirement: requirement) do: [ :each |
		each requirement: nil ]
]

{ #category : 'accessing' }
DartFederationKeeper >> requirements [

	^ requirements
]

{ #category : 'instrumentation' }
DartFederationKeeper >> startCodeInstrumentation [

	self codeInstrumentation startCodeInstrumentation
]

{ #category : 'instrumentation' }
DartFederationKeeper >> stopCodeInstrumentation [

	self codeInstrumentation stopCodeInstrumentation
]

{ #category : 'accessing' }
DartFederationKeeper >> verifications [

	^ verifications
]

{ #category : 'finding/searching' }
DartFederationKeeper >> verificationsForLink: aDartLink [

	^ self verifications select: [ :each | each link isSimilarTo: aDartLink ].
]

{ #category : 'finding/searching' }
DartFederationKeeper >> verificationsForRequirement: aRequirement [

	^ self verifications select: [ :result |
		  result requirement isSimilarTo: aRequirement ]
]
