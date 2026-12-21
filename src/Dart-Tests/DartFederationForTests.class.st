Class {
	#name : 'DartFederationForTests',
	#superclass : 'DartRepository',
	#category : 'Dart-Tests',
	#package : 'Dart-Tests'
}

{ #category : 'accessing' }
DartFederationForTests class >> dartSpecification [

	<DartSource>
	^ DartSourceContents new
		  contents:
			  'EX-01: The tool allows importing a source document (Markdown, plain text; C: PDF, external editor) from disk.
EX-02: Requirements are manually identified in the document by explicit import function.
EX-03: At import time, each requirement/element receives a unique and stable identifier, preserved across re-imports (unchanged elements keep their identifier).
EX-04: Re-importing a modified document detects: additions, modifications (changed content), deletions of requirements/elements, and reports the impact on existing traces.
EX-05: The tool maintains a trace repository: a directed link {source; target; type; timestamp; author; comment}. Link types at minimum: `satisfies`, `implements`, `verifies`, `dependsOn`, `refines`.
EX-06: A trace connects a source element (requirement, design element) to one or more target elements (class, method, test, instance).
EX-07: Traces are persisted in the Pharo image and can be exported/imported (format: source code).
EX-08: Each requirement and design element has a status: draft, validated, implemented, verified, obsolete.
EX-09: The tool supports requirement versioning (change history).
EX-10: The declaration is verifiable: the tool reports traces pointing to non-existent identifiers (broken references) and requirements with no trace to code.
EX-11: The tool provides a programmatic API exposing create/delete/search for traces, queryable from code or tests.
EX-12: Tests can be attached to requirements, and running an attached test may update the requirement''s `verified` status.
EX-13: A graphical interface allows editing traces without touching the code: create a link, navigate, filter.
EX-14: At runtime, every instance of a traced class or method is automatically linked to the requirement(s)/design element(s) traced for its class or method.
EX-15: The tool allows enabling/disabling runtime observation (instrumentation): tracking creation/lifetime of traced instances (hooks on `new`, lifecycle).
EX-16: The tool makes it possible to find, from a live instance, the associated requirements (e.g. a "view requirements" action on the object in the inspector).
EX-17: Conversely, from a requirement, the tool lists the live instances currently materializing it.
EX-18: The tool can record runtime events related to traced instances (creation, destruction, calls of key methods) in a viewable log.
EX-19: Traced instances are viewable (e.g. list of live instances per requirement, counter, exploration in the Pharo inspector).
EX-20: A traceability matrix view crosses requirements/design elements × classes/methods × tests × live instances.
EX-21: A coverage report indicates: requirements with no code trace, requirements without tests, code traced to non-existent requirements, requirements with no live instance (at a given moment).
EX-22: An inspection panel integrated into Pharo (inspector extension) displays, for a class, method or instance, all its traces.
EX-23: Generation of a traceability report (Markdown and HTML) including the matrix, coverage and anomalies.
EX-24: Export of the trace repository to JSON/STON, reusable by other tools.
EN-01: The library works without modifying the traced classes (no imposed inheritance, no added instance variable).
EN-02: The runtime cost is negligible when instrumentation is disabled (zero measurable impact on non-traced applications).
EN-03: Compatible with recent Pharo versions (to be specified, e.g. Pharo 12+).
EN-04: The trace registry is thread-safe if the traced application is multi-threaded.
EN-05: The library is documented (class comments, user guide, examples) and tested (test coverage of the library itself).
EN-06: Simple installation: load via a Metacello baseline/group.';
		  yourself
]

{ #category : 'testing' }
DartFederationForTests class >> includesBaselines [

	^ { BaselineOfDart }
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_en01_dartlink_initialize [

	<DartLink>
	^ DartLink new
   methodClass: DartLink;
   methodSelector: #initialize;
   requirement: self req_dartSpecification_en01;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_en06_baselineofdart_baseline [

	<DartLink>
	^ DartLink new
   methodClass: BaselineOfDart;
   methodSelector: #baseline:;
   requirement: self req_dartSpecification_en06;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex01_dartrequirement_saveOn [

	<DartLink>
	^ DartLink new
   methodClass: DartRequirement;
   methodSelector: #saveOn:;
   requirement: self req_dartSpecification_ex01;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex02_dartrequirement_uuid [

	<DartLink>
	^ DartLink new
   methodClass: DartRequirement;
   methodSelector: #uuid:;
   requirement: self req_dartSpecification_ex02;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex06_dartlink_methodClass [

	<DartLink>
	^ DartLink new
   methodClass: DartLink;
   methodSelector: #methodClass:;
   requirement: self req_dartSpecification_ex06;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex06_dartlink_methodSelector [

	<DartLink>
	^ DartLink new
   methodClass: DartLink;
   methodSelector: #methodSelector:;
   requirement: self req_dartSpecification_ex06;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex06_dartverification_arguments [

	<DartLink>
	^ DartLink new
   methodClass: DartVerification;
   methodSelector: #arguments:;
   requirement: self req_dartSpecification_ex06;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex06_dartverification_receiver [

	<DartLink>
	^ DartLink new
   methodClass: DartVerification;
   methodSelector: #receiver:;
   requirement: self req_dartSpecification_ex06;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex06_dartverification_returnValue [

	<DartLink>
	^ DartLink new
   methodClass: DartVerification;
   methodSelector: #returnValue:;
   requirement: self req_dartSpecification_ex06;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex07_dartlink_saveOn [

	<DartLink>
	^ DartLink new
   methodClass: DartLink;
   methodSelector: #saveOn:;
   requirement: self req_dartSpecification_ex07;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex10_dartrepository_isRequirementLinked [

	<DartLink>
	^ DartLink new
   methodClass: DartRepository;
   methodSelector: #isRequirementLinked:;
   requirement: self req_dartSpecification_ex10;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex11_dartrepository_createLinkWithRequirementwithClasswithSelector [

	<DartLink>
	^ DartLink new
   methodClass: DartRepository;
   methodSelector: #createLinkWithRequirement:withClass:withSelector:;
   requirement: self req_dartSpecification_ex11;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex11_dartrepository_deleteLink [

	<DartLink>
	^ DartLink new
   methodClass: DartRepository;
   methodSelector: #deleteLink:;
   requirement: self req_dartSpecification_ex11;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex11_dartrepository_links [

	<DartLink>
	^ DartLink new
   methodClass: DartRepository;
   methodSelector: #links;
   requirement: self req_dartSpecification_ex11;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex11_dartrepository_linksForClass [

	<DartLink>
	^ DartLink new
   methodClass: DartRepository;
   methodSelector: #linksForClass:;
   requirement: self req_dartSpecification_ex11;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex11_dartrepository_linksForRequirement [

	<DartLink>
	^ DartLink new
   methodClass: DartRepository;
   methodSelector: #linksForRequirement:;
   requirement: self req_dartSpecification_ex11;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex12_dartlink_verificationConfiguration [

	<DartLink>
	^ DartLink new
   methodClass: DartLink;
   methodSelector: #verificationConfiguration:;
   requirement: self req_dartSpecification_ex12;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex12_dartverificationconfiguration_initialize [

	<DartLink>
	^ DartLink new
   methodClass: DartVerificationConfiguration;
   methodSelector: #initialize;
   requirement: self req_dartSpecification_ex12;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex13_dartbrowserpresenterneo_initialize [

	<DartLink>
	^ DartLink new
   methodClass: DartBrowserPresenter;
   methodSelector: #initialize;
   requirement: self req_dartSpecification_ex13;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex13_dartbrowsertoolmorphneo_initialize [

	<DartLink>
	^ DartLink new
   methodClass: DartBrowserToolMorph;
   methodSelector: #initialize;
   requirement: self req_dartSpecification_ex13;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex14_dartrepository_addVerification [

	<DartLink>
	^ DartLink new
   methodClass: DartRepository;
   methodSelector: #addVerification:;
   requirement: self req_dartSpecification_ex14;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex15_dartrepository_startCodeInstrumentation [

	<DartLink>
	^ DartLink new
   methodClass: DartRepository;
   methodSelector: #startCodeInstrumentation;
   requirement: self req_dartSpecification_ex15;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex15_dartrepository_stopCodeInstrumentation [

	<DartLink>
	^ DartLink new
   methodClass: DartRepository;
   methodSelector: #stopCodeInstrumentation;
   requirement: self req_dartSpecification_ex15;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex17_dartrepository_verificationsForRequirement [

	<DartLink>
	^ DartLink new
   methodClass: DartRepository;
   methodSelector: #verificationsForRequirement:;
   requirement: self req_dartSpecification_ex17;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex20_dartbrowserpresenterneo_initialize [

	<DartLink>
	^ DartLink new
   methodClass: DartBrowserPresenter;
   methodSelector: #initialize;
   requirement: self req_dartSpecification_ex20;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex21_dartbrowserpresenterneo_initialize [

	<DartLink>
	^ DartLink new
   methodClass: DartBrowserPresenter;
   methodSelector: #initialize;
   requirement: self req_dartSpecification_ex21;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex22_dartbrowserpresenterneo_initialize [

	<DartLink>
	^ DartLink new
   methodClass: DartBrowserPresenter;
   methodSelector: #initialize;
   requirement: self req_dartSpecification_ex22;
   yourself
]

{ #category : 'generated-dartlink' }
DartFederationForTests class >> link_req_dartSpecification_ex22_dartbrowsertoolmorphneo_initialize [

	<DartLink>
	^ DartLink new
   methodClass: DartBrowserToolMorph;
   methodSelector: #initialize;
   requirement: self req_dartSpecification_ex22;
   yourself
]

{ #category : 'as yet unclassified' }
DartFederationForTests class >> projectName [

	^ 'Dart Requirements'
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_en01 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EN-01';
   contents: 'EN-01: The library works without modifying the traced classes (no imposed inheritance, no added instance variable).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_en02 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EN-02';
   contents: 'EN-02: The runtime cost is negligible when instrumentation is disabled (zero measurable impact on non-traced applications).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_en03 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EN-03';
   contents: 'EN-03: Compatible with recent Pharo versions (to be specified, e.g. Pharo 12+).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_en04 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EN-04';
   contents: 'EN-04: The trace registry is thread-safe if the traced application is multi-threaded.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_en05 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EN-05';
   contents: 'EN-05: The library is documented (class comments, user guide, examples) and tested (test coverage of the library itself).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_en06 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EN-06';
   contents: 'EN-06: Simple installation: load via a Metacello baseline/group.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex01 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-01';
   contents: 'EX-01: The tool allows importing a source document (Markdown, plain text; C: PDF, external editor) from disk.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex02 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-02';
   contents: 'EX-02: Requirements are manually identified in the document by explicit import function.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex03 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-03';
   contents: 'EX-03: At import time, each requirement/element receives a unique and stable identifier, preserved across re-imports (unchanged elements keep their identifier).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex04 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-04';
   contents: 'EX-04: Re-importing a modified document detects: additions, modifications (changed content), deletions of requirements/elements, and reports the impact on existing traces.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex05 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-05';
   contents: 'EX-05: The tool maintains a trace repository: a directed link {source; target; type; timestamp; author; comment}. Link types at minimum: `satisfies`, `implements`, `verifies`, `dependsOn`, `refines`.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex06 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-06';
   contents: 'EX-06: A trace connects a source element (requirement, design element) to one or more target elements (class, method, test, instance).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex07 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-07';
   contents: 'EX-07: Traces are persisted in the Pharo image and can be exported/imported (format: source code).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex08 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-08';
   contents: 'EX-08: Each requirement and design element has a status: draft, validated, implemented, verified, obsolete.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex09 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-09';
   contents: 'EX-09: The tool supports requirement versioning (change history).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex10 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-10';
   contents: 'EX-10: The declaration is verifiable: the tool reports traces pointing to non-existent identifiers (broken references) and requirements with no trace to code.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex11 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-11';
   contents: 'EX-11: The tool provides a programmatic API exposing create/delete/search for traces, queryable from code or tests.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex12 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-12';
   contents: 'EX-12: Tests can be attached to requirements, and running an attached test may update the requirement''s `verified` status.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex13 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-13';
   contents: 'EX-13: A graphical interface allows editing traces without touching the code: create a link, navigate, filter.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex14 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-14';
   contents: 'EX-14: At runtime, every instance of a traced class or method is automatically linked to the requirement(s)/design element(s) traced for its class or method.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex15 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-15';
   contents: 'EX-15: The tool allows enabling/disabling runtime observation (instrumentation): tracking creation/lifetime of traced instances (hooks on `new`, lifecycle).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex16 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-16';
   contents: 'EX-16: The tool makes it possible to find, from a live instance, the associated requirements (e.g. a "view requirements" action on the object in the inspector).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex17 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-17';
   contents: 'EX-17: Conversely, from a requirement, the tool lists the live instances currently materializing it.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex18 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-18';
   contents: 'EX-18: The tool can record runtime events related to traced instances (creation, destruction, calls of key methods) in a viewable log.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex19 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-19';
   contents: 'EX-19: Traced instances are viewable (e.g. list of live instances per requirement, counter, exploration in the Pharo inspector).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex20 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-20';
   contents: 'EX-20: A traceability matrix view crosses requirements/design elements × classes/methods × tests × live instances.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex21 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-21';
   contents: 'EX-21: A coverage report indicates: requirements with no code trace, requirements without tests, code traced to non-existent requirements, requirements with no live instance (at a given moment).';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex22 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-22';
   contents: 'EX-22: An inspection panel integrated into Pharo (inspector extension) displays, for a class, method or instance, all its traces.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex23 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-23';
   contents: 'EX-23: Generation of a traceability report (Markdown and HTML) including the matrix, coverage and anomalies.';
   source: self dartSpecification;
   yourself
]

{ #category : 'generated-dartrequirement' }
DartFederationForTests class >> req_dartSpecification_ex24 [

	<DartRequirement>
	^ DartRequirement new
   uuid: 'EX-24';
   contents: 'EX-24: Export of the trace repository to JSON/STON, reusable by other tools.';
   source: self dartSpecification;
   yourself
]

{ #category : 'accessing' }
DartFederationForTests class >> scriptImportRequirements [

	<script: 'self scriptImportRequirements'>
	self dartSpecification contents lines do: [ :each |
			DartRequirement new
				uuid: (each first: 5);
				contents: each;
				source: self dartSpecification;
				saveOn: self ]
]

{ #category : 'see class side' }
DartFederationForTests >> seeClassSide [
]
