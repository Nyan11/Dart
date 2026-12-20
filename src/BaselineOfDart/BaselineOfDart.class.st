Class {
	#name : 'BaselineOfDart',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfDart',
	#package : 'BaselineOfDart'
}

{ #category : 'baselines' }
BaselineOfDart >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec
				baseline: 'StashSerialization'
				with: [ spec repository: 'github://ThalesGroup/Stash:main' ].
			spec
				baseline: 'MethodProxies'
				with: [
				spec repository: 'github://pharo-contributions/MethodProxies/src' ].

			"Federation of Requirement"
			spec
				package: 'Dart';
				package: 'Dart-Tests' with: [
						spec requires:
								#( 'Dart' ) ].
			spec
				group: 'Core' with: #( 'Dart' 'Dart-Tests'
					   'DynamicLinks' );
				group: 'DynamicLinks'
				with: #( 'DartDynamicLinks' 'DartDynamicLinks-MethodProxies'
					   'DartDynamicLinks-Tests' );
				group: 'RequirementFederation'
				with:
					#( 'DartRequirementFederation' 'DartRequirementFederation-Serialization'
					   'DartRequirementFederation-Tests' ) ]
]
