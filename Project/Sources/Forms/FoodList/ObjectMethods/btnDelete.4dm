//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentFood=Null)
		ALERT("食品を選択してください。")
	Else
		CONFIRM("この食品を削除しますか？")
		If (OK=1)
			$status:=Form.currentFood.entity.drop()
			If ($status.success)
				LoadFoods(Form.searchText)
			Else
				ALERT("削除できませんでした（ロス登録で使用されています）: "+$status.errors[0].message)
			End if
		End if
	End if
End if
