Class {
	#name : 'DartCodeInstrumentation',
	#superclass : 'Object',
	#instVars : [
		'isStarted',
		'isTesting',
		'proxies',
		'repository'
	],
	#category : 'Dart',
	#package : 'Dart'
}

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> addProxyOnBehavior: aMethod forLinks: aCollection [

	| handler proxy |
	handler := DartMpLinkHandler new
		           links: aCollection;
		           repository: self repository;
		           yourself.
	proxy := MpMethodProxy onMethod: aMethod handler: handler.
	self proxies add: proxy
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> initialize [

	super initialize.
	isStarted := false.
	isTesting := false.
	
	proxies := OrderedCollection new.
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> isStarted [

	^ isStarted
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> isTesting [

	^ isTesting
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> isTesting: aBoolean [

	isTesting := aBoolean
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> openAlertDialog [

	SpAlertDialog new
				title: 'Stop tracing';
				label:
					'You are not allowed to modify the Pharo environment while the code is instrumented. Disable the tracing first.';
				acceptLabel: 'Disable the tracing';
				onAccept: [ self stopCodeInstrumentation ];
				openModal
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> privateStart [

	| dictionary |
	self proxies removeAll.
	dictionary := Dictionary new.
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
DartCodeInstrumentation >> privateStop [

	self proxies do: [ :each | each disableInstrumentation ].
	self proxies do: [ :each | each uninstall ].
	self proxies do: [ :each | self repository addVerifications: each handler verifications ].
	Smalltalk garbageCollect
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> proxies [

	^ proxies
]

{ #category : 'accessing' }
DartCodeInstrumentation >> repository [

	^ repository
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> repository: anObject [

	repository := anObject
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> startCodeInstrumentation [

	self isTesting ifFalse: [ self openAlertDialog ].
	isStarted := true.
	self privateStart
]

{ #category : 'as yet unclassified' }
DartCodeInstrumentation >> stopCodeInstrumentation [

	self privateStop.
	isStarted := false
]
