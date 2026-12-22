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
DartDpCodeInstrumentation >> makeNewDebugPointsOnBehavior: aMethod forLinks: aLink [

	| methodNode allReturnNodes dp dpReturns |
	methodNode := aMethod ast.
	allReturnNodes := methodNode allChildren select: #isReturn.
	allReturnNodes ifEmpty: [
		allReturnNodes := { methodNode allChildren last } ].
	dp := DartDebugPoint new
		      node: methodNode;
		      addBehavior: ScriptBehavior new;
		      script: 'Break signal';
		      yourself.
	dpReturns := allReturnNodes collect: [ :node |
			             DartDebugPoint new
				             node: node;
				             addBehavior: ScriptBehavior new;
				             script: 'Break signal';
				             yourself ].
	self debugPoints
		add: dp;
		addAll: dpReturns
]

{ #category : 'as yet unclassified' }
DartDpCodeInstrumentation >> privateStart [

	| dictionary |
	DartDebugPoint removeAll.
	dictionary := Dictionary new.
	self repository links do: [ :link |
			dictionary
				at: link method
				ifPresent: [ :col | col add: link ]
				ifAbsentPut: [ OrderedCollection with: link ] ].

	dictionary keysAndValuesDo: [ :key :value |
		self makeNewDebugPointsOnBehavior: key forLinks: value ].

	self debugPoints do: [ :each | each install ]
]

{ #category : 'as yet unclassified' }
DartDpCodeInstrumentation >> privateStop [

	DartDebugPoint removeAll
]
