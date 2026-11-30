//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	Form.searchDate:=Null
	LoadLossEntries(!00-00-00!)
End if
