Class {
	#name : 'DartCreateLinkPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'requirement',
		'repository',
		'classPresenter',
		'selectorPresenter',
		'currentClass'
	],
	#category : 'DartNeo',
	#package : 'DartNeo'
}

{ #category : 'initialization' }
DartCreateLinkPresenter >> currentClass [

	^ currentClass
]

{ #category : 'initialization' }
DartCreateLinkPresenter >> currentSelectors [

	self currentClass
		ifNil: [ ^ {  } ]
		ifNotNil: [ :class | ^ class allSelectors sorted ]
]

{ #category : 'initialization' }
DartCreateLinkPresenter >> initializePresenters [

	| allClasses |
	classPresenter := self newTextInput.
	selectorPresenter := self newTextInput.
	classPresenter whenTextChangedDo: [ :text |
		self updateClassText: text ].
	selectorPresenter whenTextChangedDo: [ :text |
		self updateMethodText: text ].

	allClasses := Smalltalk globals classNames sorted.
	classPresenter entryCompletion: (EntryCompletion new
			 dataSourceBlock: [ :currText | allClasses ];
			 filterBlock: [ :currApplicant :currText |
					 currText size > 3 and: [
								 currApplicant asUppercase includesSubstring:
										 currText asString asUppercase ] ])
]

{ #category : 'initialization' }
DartCreateLinkPresenter >> updateClassText: aText [

	Smalltalk globals
		at: aText asSymbol
		ifPresent: [ :class |
				currentClass := class.
				self updateMethodPresenter ]
		ifAbsent: [ ]
]

{ #category : 'initialization' }
DartCreateLinkPresenter >> updateMethodPresenter [

	self selectorPresenter entryCompletion: (EntryCompletion new
			 dataSourceBlock: [ :currText | self currentSelector ];
			 filterBlock: [ :currApplicant :currText |
					 currApplicant asUppercase includesSubstring:
							 currText asString asUppercase ])
]

{ #category : 'initialization' }
DartCreateLinkPresenter >> updateMethodText: aText [

	(self currentSelectors includes: aText) ifTrue: [  ] ifFalse: [  ]
]
