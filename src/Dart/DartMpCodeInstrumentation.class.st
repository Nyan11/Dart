Class {
	#name : 'DartMpCodeInstrumentation',
	#superclass : 'DartCodeInstrumentation',
	#instVars : [
		'proxies'
	],
	#category : 'Dart-Instrumentation - MethodProxy',
	#package : 'Dart',
	#tag : 'Instrumentation - MethodProxy'
}

{ #category : 'as yet unclassified' }
DartMpCodeInstrumentation >> addProxyOnBehavior: aMethod forLinks: aCollection [

	| handler proxy |
	handler := DartMpLinkHandler new
		           links: aCollection;
		           repository: self repository;
		           yourself.
	proxy := MpMethodProxy onMethod: aMethod handler: handler.
	self proxies add: proxy
]

{ #category : 'as yet unclassified' }
DartMpCodeInstrumentation >> initialize [

	super initialize.
	proxies := OrderedCollection new
]

{ #category : 'as yet unclassified' }
DartMpCodeInstrumentation >> makeNewMethodFor: aLink [

	aLink methodClass compile:
		('<1s><r><t>%<DartInstrumentation><r><r><t>"To remove. I was created by DartDpCodeInstrumentation >> #makeNewMethodFor:"<r><r><t>^ super <1s><r>'
			 expandMacrosWith: aLink methodSelector)
]

{ #category : 'as yet unclassified' }
DartMpCodeInstrumentation >> privateStart [

	| dictionary |
	self proxies removeAll.
	dictionary := Dictionary new.
	self repository links do: [ :link |
			(link methodClass includesSelector: link methodSelector) ifFalse: [
				self makeNewMethodFor: link ] ].
	self repository links do: [ :link |
			dictionary
				at: link method
				ifPresent: [ :col | col add: link ]
				ifAbsentPut: [ OrderedCollection with: link ] ].

	dictionary keysAndValuesDo: [ :key :value |
		self addProxyOnBehavior: key forLinks: value ].

	self proxies do: [ :each | each install ].
	self proxies do: [ :each | each enableInstrumentation ]
]

{ #category : 'as yet unclassified' }
DartMpCodeInstrumentation >> privateStop [

	self proxies do: [ :each |
		each isInstalled ifFalse: [ each uninstall ] ].
	Smalltalk garbageCollect.
	(Pragma allNamed: #DartInstrumentation) do: [ :p |
		p method methodClass removeSelector: p method selector ].
]

{ #category : 'as yet unclassified' }
DartMpCodeInstrumentation >> proxies [

	^ proxies
]
