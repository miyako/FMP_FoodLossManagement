//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	var $newEntry : cs.LossEntriesEntity

	$newEntry:=ds.LossEntries.new()
	OpenLossEntryDetail($newEntry; True)
	LoadLossEntries(Form.searchDate)
End if
