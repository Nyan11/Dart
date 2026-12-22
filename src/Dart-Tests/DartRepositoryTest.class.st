Class {
	#name : 'DartRepositoryTest',
	#superclass : 'TestCase',
	#instVars : [
		'repository'
	],
	#category : 'Dart-Tests',
	#package : 'Dart-Tests'
}

{ #category : 'running' }
DartRepositoryTest >> repository [

	^ repository
]

{ #category : 'running' }
DartRepositoryTest >> setUp [

	super setUp.
	repository := DartRepositoryForTest reset repository.
	repository codeInstrumentation isTesting: true
]

{ #category : 'running' }
DartRepositoryTest >> tearDown [

	repository stopCodeInstrumentation.
	super tearDown
]

{ #category : 'tests' }
DartRepositoryTest >> testIsRequirementLinked [

	self assert: (self repository isRequirementLinked: DartRepositoryForTest req_source_test01).
	self assert: (self repository isRequirementLinked: DartRepositoryForTest req_source_test02).
	self deny: (self repository isRequirementLinked: DartRepositoryForTest req_source_test03).
	
]

{ #category : 'tests' }
DartRepositoryTest >> testIsRequirementVerified [

	| object |
	self deny: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test01).
	self deny: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test02).
	self deny: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test03).

	self repository startCodeInstrumentation.

	self deny: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test01).
	self deny: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test02).
	self deny: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test03).

	object := DartObjectForTest new.

	self deny: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test01).
	self assert: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test02).
	self deny: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test03).

	object methodThatReturn42.
	object methodThatReturnSelf.
	object methodWithAnArgument: 42.
	self assert: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test01).
	self assert: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test02).
	self deny: (self repository isRequirementVerified:
			 DartRepositoryForTest req_source_test03)
]

{ #category : 'tests' }
DartRepositoryTest >> testStartCodeInstrumentation [

	self deny: self repository isCodeInstrumented.
	self repository startCodeInstrumentation.
	self assert: self repository isCodeInstrumented.
	self repository stopCodeInstrumentation.
	self deny: self repository isCodeInstrumented.

	
]

{ #category : 'tests' }
DartRepositoryTest >> testStopCodeInstrumentation [

	| localRepository |
	self deny: self repository isCodeInstrumented.
	self repository startCodeInstrumentation.
	self assert: self repository isCodeInstrumented.
	localRepository := self repository.
	self assert: localRepository isCodeInstrumented.
	self assert: DartRepositoryForTest repository isCodeInstrumented.
	DartRepository reset.
	self deny: localRepository isCodeInstrumented.
	self deny: DartRepositoryForTest repository isCodeInstrumented.
]
