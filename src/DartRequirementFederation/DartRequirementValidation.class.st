Class {
	#name : 'DartRequirementValidation',
	#superclass : 'Object',
	#instVars : [
		'time'
	],
	#category : 'DartRequirementFederation',
	#package : 'DartRequirementFederation'
}

{ #category : 'initialization' }
DartRequirementValidation >> initialize [

	super initialize.
	time := DateAndTime now.
]

{ #category : 'as yet unclassified' }
DartRequirementValidation >> stashAccessors [

	<stashAccessors>
	^ { #timePrivate }
]

{ #category : 'accessing' }
DartRequirementValidation >> time [

	^ time
]

{ #category : 'as yet unclassified' }
DartRequirementValidation >> timePrivate [

	^ time asUnixTime
]

{ #category : 'as yet unclassified' }
DartRequirementValidation >> timePrivate: aTimestamp [

	time := DateAndTime fromUnixTime: aTimestamp 
]
