Class {
	#name : 'DartAnalyzeUI',
	#superclass : 'SpPresenter',
	#instVars : [
		'linkRepository',
		'federationUI',
		'staticLinkUI',
		'dynamicLinkUI'
	],
	#category : 'DartSpec',
	#package : 'DartSpec'
}

{ #category : 'initialization' }
DartAnalyzeUI >> defaultLayout [

	^ SpPanedLayout newHorizontal
		  positionOfSlider: 1 / 3;
		  add: federationUI;
		  add: (SpPanedLayout newHorizontal
				   add: staticLinkUI;
				   add: dynamicLinkUI;
				   yourself);
		  yourself
]

{ #category : 'initialization' }
DartAnalyzeUI >> initializePresenters [

	super initializePresenters.
	federationUI := DartFederationUI new.
	staticLinkUI := DartStaticLinkUI new.
	dynamicLinkUI := DartDynamicLinkUI new
]

{ #category : 'accessing' }
DartAnalyzeUI >> linkRepository: anObject [

	federationUI linkRepository: anObject.
	staticLinkUI linkRepository: anObject.
	dynamicLinkUI linkRepository: anObject
]
