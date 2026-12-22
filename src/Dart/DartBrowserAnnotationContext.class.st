Class {
	#name : 'DartBrowserAnnotationContext',
	#superclass : 'AnnotationContext',
	#category : 'Dart-IDE',
	#package : 'Dart',
	#tag : 'IDE'
}

{ #category : 'testing' }
DartBrowserAnnotationContext >> describes: aBrowserContext [

	| allLinkRepositories currentPackage |
	(aBrowserContext isAboutBrowserItemType: ClyClass) ifFalse: [
		^ false ].
	allLinkRepositories := DartRepository allRepositories.
	currentPackage := aBrowserContext lastSelectedClass package.
	^ allLinkRepositories anySatisfy: [ :repo |
		  repo class includesPackages includes: currentPackage name ]
]
