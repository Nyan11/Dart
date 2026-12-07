Class {
	#name : 'DartDynamicLinkMpBackend',
	#superclass : 'DartLinkRepositoryBackend',
	#instVars : [
		'proxies'
	],
	#category : 'DartDynamicLinks-MethodProxies',
	#package : 'DartDynamicLinks-MethodProxies'
}

{ #category : 'instrumentation' }
DartDynamicLinkMpBackend >> addProxyOnBehavior: aBehavior forLinks: aCollection [

	| handler proxy |
	handler := DartDynamicLinkMpHandler new
		           links: aCollection;
		           linkRepository: self linkRepository;
		           yourself.
	proxy := MpMethodProxy onMethod: aBehavior handler: handler.
	self proxies add: proxy
]

{ #category : 'accessing' }
DartDynamicLinkMpBackend >> initialize [

	super initialize.
	proxies := OrderedCollection new
]

{ #category : 'instrumentation' }
DartDynamicLinkMpBackend >> installInstrumentation [

	| behaviorDictionary |
	behaviorDictionary := self linkRepository behaviorDictionary.
	behaviorDictionary keysAndValuesDo: [ :key :value | self addProxyOnBehavior: key forLinks: value ].
	self proxies do: [ :each | each install ].
	self proxies do: [ :each | each enableInstrumentation ].

]

{ #category : 'instrumentation' }
DartDynamicLinkMpBackend >> proxies [

	^ proxies
]

{ #category : 'instrumentation' }
DartDynamicLinkMpBackend >> uninstallInstrumentation [

	self proxies do: [ :each | each disableInstrumentation ].
	self proxies do: [ :each | each uninstall ].

	Smalltalk garbageCollect.
]
