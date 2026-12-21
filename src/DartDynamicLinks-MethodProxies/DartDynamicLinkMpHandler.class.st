Class {
	#name : 'DartDynamicLinkMpHandler',
	#superclass : 'MpHandler',
	#instVars : [
		'links',
		'pendingResults',
		'linkRepository'
	],
	#category : 'DartDynamicLinks-MethodProxies',
	#package : 'DartDynamicLinks-MethodProxies'
}

{ #category : 'evaluating' }
DartDynamicLinkMpHandler >> afterExecutionWithReceiver: receiver arguments: args returnValue: value [

	self links do: [ :each |
			self
				afterExecutionWithReceiver: receiver
				arguments: args
				returnValue: value
				link: each ].
	^ value
]

{ #category : 'evaluating' }
DartDynamicLinkMpHandler >> afterExecutionWithReceiver: receiver arguments: args returnValue: value link: aLink [

	| result |
	(aLink configuration traceCondition value: aLink value: receiver)
		ifFalse: [ ^ value ].
	result := self pendingResults at: aLink.
	result metadata at: #afterExecutionTime put: DateAndTime now.
	result metadata
		at: #afterExecutionAssertion
		put:
			(aLink configuration afterAssertion valueWithEnoughArguments: {
					 result metadata.
					 receiver.
					 args.
					 value }).
	aLink configuration afterCodeExecution valueWithEnoughArguments: {
			result metadata.
			receiver.
			args.
			value }.
	aLink configuration isTracingReceiver
		ifTrue: [ result object: receiver ]
		ifFalse: [ result object: value ].
	result
		receiver: receiver;
		arguments: args;
		returnValue: value.
	self linkRepository addResult: result.
	self pendingResults removeKey: aLink.
	^ value
]

{ #category : 'evaluating' }
DartDynamicLinkMpHandler >> beforeExecutionWithReceiver: receiver arguments: args [

	self links do: [ :each |
		self
			beforeExecutionWithReceiver: receiver
			arguments: args
			link: each ].
	
]

{ #category : 'evaluating' }
DartDynamicLinkMpHandler >> beforeExecutionWithReceiver: receiver arguments: args link: aLink [

	| result |
	(aLink configuration traceCondition value: aLink value: receiver)
		ifFalse: [ ^ self ].
	result := DartLinkResult new
		          link: aLink;
		          yourself.
	self pendingResults at: aLink put: result.
	result metadata
		at: #beforeExecutionTime put: DateAndTime now;
		at: #beforeExecutionAssertion
		put:
			(aLink configuration beforeAssertion valueWithEnoughArguments: {
						 result metadata.
						 receiver.
						 args }).
	aLink configuration beforeCodeExecution valueWithEnoughArguments: {
			result metadata.
			receiver.
			args }
]

{ #category : 'initialization' }
DartDynamicLinkMpHandler >> initialize [

	super initialize.
	pendingResults := IdentityDictionary new
]

{ #category : 'accessing' }
DartDynamicLinkMpHandler >> linkRepository [

	^ linkRepository
]

{ #category : 'accessing' }
DartDynamicLinkMpHandler >> linkRepository: anObject [

	linkRepository := anObject
]

{ #category : 'accessing' }
DartDynamicLinkMpHandler >> links [

	^ links
]

{ #category : 'accessing' }
DartDynamicLinkMpHandler >> links: anObject [

	links := anObject
]

{ #category : 'accessing' }
DartDynamicLinkMpHandler >> pendingResults [

	^ pendingResults
]
