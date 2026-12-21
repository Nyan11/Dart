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

			spec
				package: 'Dart';
				package: 'Dart-Tests' with: [ spec requires: #( 'Dart' ) ].
			spec group: 'Core' with: #( 'Dart' 'Dart-Tests' ) ]
]
