//%attributes = {"invisible":true}
// lbEntries -- double click opens the day entry detail; a selection change
// or click enables/disables the selection-dependent buttons. On Clicked is
// handled as well because the current-item binding is guaranteed to be
// updated by the time On Clicked runs.
Case of
	: (FORM Event.code=On Selection Change) | (FORM Event.code=On Clicked)
		OBJECT SET ENABLED(*; "btnPdf"; Form.currentEntry#Null)
		OBJECT SET ENABLED(*; "btnDelete"; Form.currentEntry#Null)
	: (FORM Event.code=On Double Clicked)
		If (Form.currentEntry#Null)
			OpenLossEntryDetail(Form.currentEntry.entity; False)
			LoadLossEntries(Form.searchDate)
		End if
End case
