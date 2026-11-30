//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	If (Form.currentEntry=Null)
		ALERT("ロス登録を選択してください。")
	Else
		ExportDailyPdf(Form.currentEntry.entity)
	End if
End if
