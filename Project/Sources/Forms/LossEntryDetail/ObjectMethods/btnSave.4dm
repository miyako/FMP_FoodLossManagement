//%attributes = {"invisible":true}
// btnSave -- closes the dialog as accepted; the opener saves the entity.
If (FORM Event.code=On Clicked)
	Form.accepted:=True
	ACCEPT
End if
