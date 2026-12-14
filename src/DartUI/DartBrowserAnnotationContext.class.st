Class {
	#name : 'DartBrowserAnnotationContext',
	#superclass : 'AnnotationContext',
	#category : 'DartUI',
	#package : 'DartUI'
}

{ #category : 'testing' }
DartBrowserAnnotationContext >> describes: aBrowserContext [

	| allLinkRepositories currentClass |
	(aBrowserContext isAboutBrowserItemType: ClyClass) ifFalse: [
		^ false ].
	allLinkRepositories := (Pragma allNamed: #DartLinkRepository)
		                       collect: [ :p |
		                       p method valueWithReceiver:
			                       p method methodClass ].
	currentClass := aBrowserContext lastSelectedClass.
	^ allLinkRepositories anySatisfy: [ :repo |
		  repo links anySatisfy: [ :link | link linkedClass = currentClass ] ]
]
