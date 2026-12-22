Class {
	#name : 'DartDpCodeInstrumentation',
	#superclass : 'DartCodeInstrumentation',
	#instVars : [
		'debugPoints'
	],
	#category : 'Dart-Instrumentation - DebugPoint',
	#package : 'Dart',
	#tag : 'Instrumentation - DebugPoint'
}

{ #category : 'accessing' }
DartDpCodeInstrumentation >> debugPoints [

	^ debugPoints
]

{ #category : 'as yet unclassified' }
DartDpCodeInstrumentation >> initialize [

	super initialize.
	debugPoints := OrderedCollection new
]

{ #category : 'as yet unclassified' }
DartDpCodeInstrumentation >> makeNewDebugPointsOnBehavior: aMethod forLinks: aCollectionOfLinks [

	| methodNode allReturnNodes dp dpReturns pendingVerificationsDictionary |
	methodNode := aMethod ast.
	allReturnNodes := methodNode allChildren select: #isReturn.
	allReturnNodes ifEmpty: [
		allReturnNodes := { methodNode allChildren last } ].
	dp := DebugPointManager
		      installNew: DebugPoint
		      on: methodNode
		      withBehaviors: { DartDebugPointBehavior }.
	dpReturns := allReturnNodes collect: [ :node |
			             DebugPointManager
				             installNew: DebugPoint
				             on: node
				             withBehaviors: { DartDebugPointBehavior } ].
	pendingVerificationsDictionary :=	IdentityDictionary new.
	{ dp } , dpReturns do: [ :each |
			each
				links: aCollectionOfLinks;
				pendingVerifications: pendingVerificationsDictionary;
				repository: self repository ].
	dp isBeforeExecution: true.
	self debugPoints
		add: dp;
		addAll: { dp } , dpReturns
]

{ #category : 'as yet unclassified' }
DartDpCodeInstrumentation >> makeNewMethodFor: aLink [

	aLink methodClass compile:
		('<1s><r><t>%<DartInstrumentation><r><r><t>"To remove. I was created by DartDpCodeInstrumentation >> #makeNewMethodFor:"<r><r><t>^ super <1s><r>'
			 expandMacrosWith: aLink methodSelector)
]

{ #category : 'as yet unclassified' }
DartDpCodeInstrumentation >> privateStart [

	| dictionary |
	dictionary := Dictionary new.
	self repository links do: [ :link |
			(link methodClass includesSelector: link methodSelector) ifFalse: [
				self makeNewMethodFor: link ] ].
	self repository links do: [ :link |
			dictionary
				at: link method
				ifPresent: [ :col | col add: link ]
				ifAbsentPut: [ OrderedCollection with: link ] ].

	self debugPoints removeAll.
	dictionary keysAndValuesDo: [ :key :value |
		self makeNewDebugPointsOnBehavior: key forLinks: value ]
]

{ #category : 'as yet unclassified' }
DartDpCodeInstrumentation >> privateStop [

	self debugPoints do: [ :each | each remove ].
	(Pragma allNamed: #DartInstrumentation) do: [ :p |
		p method methodClass removeSelector: p method selector ].
	(DebugPoint all includesAny: self debugPoints) ifTrue: [
		Error new signal: 'Not removed' ]
]
