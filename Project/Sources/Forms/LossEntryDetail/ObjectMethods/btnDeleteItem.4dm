//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentItem=Null)
		ALERT("削除する行を選択してください。")
	Else
		CONFIRM("この行を削除しますか？")
		If (OK=1)
			$status:=Form.currentItem.drop()
			If ($status.success)
				LoadLossItems(Form.entity)
			Else
				ALERT("削除できませんでした: "+$status.errors[0].message)
			End if
		End if
	End if
End if
