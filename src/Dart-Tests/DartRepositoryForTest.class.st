Class {
	#name : 'DartRepositoryForTest',
	#superclass : 'DartRepository',
	#category : 'Dart-Tests',
	#package : 'Dart-Tests'
}

{ #category : 'testing' }
DartRepositoryForTest class >> includesPackages [

	^ { #'Dart-Tests' }
]

{ #category : 'generated-dartlink' }
DartRepositoryForTest class >> link_req_source_test01_dartobjectfortest_initialize [

	<DartLink>
	^ DartLink new
		  methodClass: DartObjectForTest;
		  methodSelector: #initialize;
		  requirement: self req_source_test01;
		  yourself
]

{ #category : 'generated-dartlink' }
DartRepositoryForTest class >> link_req_source_test01_dartobjectfortest_methodThatReturn42 [

	<DartLink>
	^ DartLink new
   methodClass: DartObjectForTest;
   methodSelector: #methodThatReturn42;
   requirement: self req_source_test01;
   yourself
]

{ #category : 'generated-dartlink' }
DartRepositoryForTest class >> link_req_source_test01_dartobjectfortest_methodThatReturnSelf [

	<DartLink>
	^ DartLink new
   methodClass: DartObjectForTest;
   methodSelector: #methodThatReturnSelf;
   requirement: self req_source_test01;
   yourself
]

{ #category : 'generated-dartlink' }
DartRepositoryForTest class >> link_req_source_test01_dartobjectfortest_methodWithAnArgument [

	<DartLink>
	^ DartLink new
   methodClass: DartObjectForTest;
   methodSelector: #methodWithAnArgument:;
   requirement: self req_source_test01;
   yourself
]

{ #category : 'generated-dartlink' }
DartRepositoryForTest class >> link_req_source_test02_dartobjectfortest_initialize [

	<DartLink>
	^ DartLink new
   methodClass: DartObjectForTest;
   methodSelector: #initialize;
   requirement: self req_source_test02;
   yourself
]

{ #category : 'as yet unclassified' }
DartRepositoryForTest class >> projectName [

	^ 'Testing'
]

{ #category : 'as yet unclassified' }
DartRepositoryForTest class >> req_source_test01 [

	<DartRequirement>
	^ DartRequirement new
		  uuid: 'test01';
		  contents: 'abc';
		  source: self source;
		  yourself
]

{ #category : 'as yet unclassified' }
DartRepositoryForTest class >> req_source_test02 [

	<DartRequirement>
	^ DartRequirement new
		  uuid: 'test02';
		  contents: 'abc';
		  source: self source;
		  yourself
]

{ #category : 'as yet unclassified' }
DartRepositoryForTest class >> req_source_test03 [

	<DartRequirement>
	^ DartRequirement new
		  uuid: 'test03';
		  contents: 'abc';
		  source: self source;
		  yourself
]

{ #category : 'as yet unclassified' }
DartRepositoryForTest class >> source [

	<DartSource>
	^ DartSourceContents new
		  contents: 'abc';
		  yourself
]
