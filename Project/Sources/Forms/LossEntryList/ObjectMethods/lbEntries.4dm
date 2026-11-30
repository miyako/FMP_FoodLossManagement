//%attributes = {"invisible":true}
// lbEntries -- double click opens the day entry detail.
If (FORM Event.code=On Double Clicked)
	If (Form.currentEntry#Null)
		OpenLossEntryDetail(Form.currentEntry.entity; False)
		LoadLossEntries(Form.searchDate)
	End if
End if
