Extension { #name : 'Object' }

{ #category : '*Dart' }
Object >> inspectionDartRequirements: aBuilder [

	<inspectorPresentationOrder: 9999 title: 'DART'>
	| repositories notebook |
	repositories := DartRepository allRepositories.
	notebook := SpNotebookPresenter new.
	repositories do: [ :repository |
			notebook addPage:
				(SpNotebookPage title: repository class projectName provider: [
						 DartBrowserPresenter new
							 repository: repository;
							 currentClass: self class ]) ].
	^ notebook
]
