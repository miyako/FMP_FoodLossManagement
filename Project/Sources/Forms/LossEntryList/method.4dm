//%attributes = {"invisible":true}
// LossEntryList -- form method.
Case of
	: (FORM Event.code=On Load)
		LoadLossEntries(!00-00-00!)
End case
