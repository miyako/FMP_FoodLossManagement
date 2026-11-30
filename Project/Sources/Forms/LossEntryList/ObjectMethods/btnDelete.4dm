//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentEntry=Null)
		ALERT("ロス登録を選択してください。")
	Else
		CONFIRM("この日のロス登録と登録されたロス食品を削除しますか？")
		If (OK=1)
			$status:=Form.currentEntry.entity.drop()
			If ($status.success)
				LoadLossEntries(Form.searchDate)
			Else
				ALERT("削除できませんでした: "+$status.errors[0].message)
			End if
		End if
	End if
End if
