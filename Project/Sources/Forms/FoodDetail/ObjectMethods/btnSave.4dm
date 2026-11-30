//%attributes = {"invisible":true}
// btnSave -- closes the dialog as accepted; the opener saves the entity.
If (FORM Event.code=On Clicked)
	If (Length(Form.entity.foodName)=0)
		ALERT("食品名を入力してください。")
	Else
		Form.accepted:=True
		ACCEPT
	End if
End if
