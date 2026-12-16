Class {
	#name : 'DartFederationKeeper',
	#superclass : 'Object',
	#instVars : [
		'links',
		'requirements',
		'verifications'
	],
	#classInstVars : [
		'repository'
	],
	#category : '_UnpackagedPackage',
	#package : '_UnpackagedPackage'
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
DartFederationKeeper >> addResult: aResult [

	self results add: aResult
]

{ #category : 'adding' }
DartFederationKeeper >> addResults: aCollection [

	aCollection do: [ :res | self addResult: res ]
]

{ #category : 'adding' }
DartFederationKeeper >> createLinkWithRequirement: aDartRequirement withClass: aClass withSelector: aString [

	DartLinkNeo new
		requirement: aDartRequirement;
		methodClass: aClass;
		methodSelector: aString asSymbol;
		saveOn: self class
]

{ #category : 'adding' }
DartFederationKeeper >> finalize [

	SystemAnnouncer uniqueInstance unsubscribe: self.

]

{ #category : 'as yet unclassified' }
DartFederationKeeper >> findLink: aDartLink [

	^ self findLink: aDartLink ifNotFound: [ Error new signal: 'Link not in repository.' ]
]

{ #category : 'as yet unclassified' }
DartFederationKeeper >> findLink: aDartLink ifNotFound: aBlock [

	(self links select: [ :link | link isSimilarTo: aDartLink ])
		ifEmpty: [ ^ aBlock value ]
		ifNotEmpty: [ :col | ^ col first ]
]

{ #category : 'as yet unclassified' }
DartFederationKeeper >> findRequirement: aDartRequirement [

	^ self
		  findRequirement: aDartRequirement
		  ifNotFound: [ Error new signal: 'Requqirement not in repository.' ]
]

{ #category : 'as yet unclassified' }
DartFederationKeeper >> findRequirement: aDartLink ifNotFound: aBlock [

	(self requirements select: [ :req | req isSimilarTo: aDartLink ])
		ifEmpty: [ ^ aBlock value ]
		ifNotEmpty: [ :col | ^ col first ]
]

{ #category : 'initialization' }
DartFederationKeeper >> initialize [

	super initialize.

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

{ #category : 'testing' }
DartFederationKeeper >> isRequirementLinked: aDartRequirement [

	^ self links anySatisfy: [ :link |
		link requirement isSimilarTo: aDartRequirement ]
]

{ #category : 'testing' }
DartFederationKeeper >> isRequirementVerified: aRequirement [

	^ self results anySatisfy: [ :result |
		  result requirement isSimilarTo: aRequirement ]
]

{ #category : 'accessing' }
DartFederationKeeper >> links [

	^ links
]

{ #category : 'as yet unclassified' }
DartFederationKeeper >> linksForClass: aClass [ 

	^ self links select: [:link | link methodClass = aClass ].
]

{ #category : 'as yet unclassified' }
DartFederationKeeper >> linksForRequirement: aRequirement [

	^ self links select: [ :link | link requirement isSimilarTo: aRequirement ]
]

{ #category : 'testing' }
DartFederationKeeper >> methodAdded: anEvent [

	(anEvent method hasPragmaNamed: #DartLink) ifTrue: [ self addLink: (anEvent method valueWithReceiver: self class) ].
	(anEvent method hasPragmaNamed: #DartRequirement) ifTrue: [ self addRequirement: (anEvent method valueWithReceiver: self class) ].
	(self linksForClass: anEvent method methodClass) do: [ :each | each updateMethod ].
	
]

{ #category : 'testing' }
DartFederationKeeper >> methodModified: anEvent [

	(anEvent oldMethod hasPragmaNamed: #DartLink) ifTrue: [
		| old new |
		old := (anEvent oldMethod valueWithReceiver: self class).
		new := (anEvent method valueWithReceiver: self class).
		(old isSimilarTo: new) ifTrue: [ (self findLink: new) updateMethod ] ifFalse: [  self removeLink: old. self addLink: new ].
		 ].
	(anEvent oldMethod hasPragmaNamed: #DartRequirement) ifTrue: [
		| old new |
		old := (anEvent oldMethod valueWithReceiver: self class).
		new := (anEvent method valueWithReceiver: self class).
		(old isSimilarTo: new) ifFalse: [  self removeRequirement: old. self addRequirement: new ]. ].
	(self linksForClass: anEvent method methodClass) do: [ :each |
		each updateMethod ]
]

{ #category : 'testing' }
DartFederationKeeper >> methodRemoved: anEvent [

	(anEvent method hasPragmaNamed: #DartLink) ifTrue: [
		self removeLink: (anEvent method valueWithReceiver: self class) ifNotFound: [  ] ].
	(anEvent method hasPragmaNamed: #DartRequirement) ifTrue: [
		self removeRequirement:
			(anEvent method valueWithReceiver: self class) ifNotFound: [  ] ].
	(self linksForClass: anEvent method methodClass) do: [ :each |
		each updateMethod ]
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
	self results removeAll: (self resultsForLink: link)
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

{ #category : 'accessing' }
DartFederationKeeper >> results [

	^ results
]

{ #category : 'as yet unclassified' }
DartFederationKeeper >> resultsForLink: aDartLink [

	^ self results select: [ :each | each link isSimilarTo: aDartLink ].
]

{ #category : 'as yet unclassified' }
DartFederationKeeper >> resultsForRequirement: aRequirement [

	^ self results select: [ :result |
		  result requirement isSimilarTo: aRequirement ]
]
