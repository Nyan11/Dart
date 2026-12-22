Class {
	#name : 'DartDebugPoint',
	#superclass : 'DebugPoint',
	#category : 'Dart-Instrumentation - DebugPoint',
	#package : 'Dart',
	#tag : 'Instrumentation - DebugPoint'
}

{ #category : 'removing' }
DartDebugPoint >> install [

	| announcement |
	super install.
	self class add: self.
	announcement := DebugPointAdded
		                on: self 
		                nodes: self link nodes.
	self class codeSupportAnnouncer announce: announcement
]

{ #category : 'removing' }
DartDebugPoint >> removeWithoutUninstall [

	| nodes |
	nodes := self link nodes copy.
	self behaviors do: [ :bh | bh remove ].
	self class remove: self.
]
