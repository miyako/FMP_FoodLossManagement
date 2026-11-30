//%attributes = {"invisible":true}
If (FORM Event.code=On Data Change)
	Form.entity.category:=Form.categoryKeys[Form.categoryDrop.index]
End if
