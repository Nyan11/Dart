Class {
	#name : 'DartMpLinkHandler',
	#superclass : 'MpHandler',
	#instVars : [
		'pendingVerifications',
		'links',
		'repository',
		'verifications'
	],
	#category : 'Dart',
	#package : 'Dart'
}

{ #category : 'initialization' }
DartMpLinkHandler >> afterExecutionWithReceiver: receiver arguments: args returnValue: value [

	self links do: [ :each |
			self
				afterExecutionWithReceiver: receiver
				arguments: args
				returnValue: value
				link: each ].
	^ value
]

{ #category : 'initialization' }
DartMpLinkHandler >> afterExecutionWithReceiver: receiver arguments: args returnValue: value link: aLink [

	| verification |
	verification := self pendingVerifications
		                at: aLink
		                ifAbsent: [ ^ value ].
	verification returnValue: value.
	(aLink verificationConfiguration isContextValid: verification)
		ifFalse: [ ^ self ].
	aLink verificationConfiguration afterCodeExecution: verification.
	self repository verifications add: verification.
	self pendingVerifications removeKey: aLink.
	verification timeAfterExecution: DateAndTime current asUnixTime.
	^ value
]

{ #category : 'initialization' }
DartMpLinkHandler >> beforeExecutionWithReceiver: receiver arguments: args [

	self links do: [ :each |
		self
			beforeExecutionWithReceiver: receiver
			arguments: args
			link: each ]
]

{ #category : 'initialization' }
DartMpLinkHandler >> beforeExecutionWithReceiver: receiver arguments: args link: aLink [

	| verification |
	verification := DartVerification new
		                receiver: receiver;
		                arguments: args;
		                link: aLink;
		                yourself.
	(aLink verificationConfiguration isContextValid: verification)
		ifFalse: [ ^ self ].
	verification timeBeforeExecution: DateAndTime current asUnixTime.
	self pendingVerifications at: aLink put: verification.
	aLink verificationConfiguration beforeCodeExecution: verification
]

{ #category : 'initialization' }
DartMpLinkHandler >> initialize [

	super initialize.
	pendingVerifications := IdentityDictionary new.
	verifications := OrderedCollection new.
]

{ #category : 'accessing' }
DartMpLinkHandler >> links [

	^ links
]

{ #category : 'accessing' }
DartMpLinkHandler >> links: anObject [

	links := anObject
]

{ #category : 'initialization' }
DartMpLinkHandler >> pendingVerifications [

	^ pendingVerifications
]

{ #category : 'accessing' }
DartMpLinkHandler >> repository [

	^ repository
]

{ #category : 'accessing' }
DartMpLinkHandler >> repository: anObject [

	repository := anObject
]

{ #category : 'accessing' }
DartMpLinkHandler >> verifications [

	^ verifications
]
