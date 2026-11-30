//%attributes = {"invisible":true}
If (FORM Event.code=On Data Change)
	Form.entity.unit:=Form.unitKeys[Form.unitDrop.index]
End if
