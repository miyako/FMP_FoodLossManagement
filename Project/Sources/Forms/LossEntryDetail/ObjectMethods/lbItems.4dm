//%attributes = {"invisible":true}
// lbItems -- a weight or memo edit is committed immediately (like the
// FileMaker sample) and the day total is refreshed.
If (FORM Event.code=On Data Change)
	var $status : Object

	If (Form.currentItem#Null)
		$status:=Form.currentItem.save()
		If (Not($status.success))
			ALERT("保存できませんでした: "+$status.errors[0].message)
		End if
	End if
	Form.totalText:=String(Form.entity.totalAmount)+"円"
End if
