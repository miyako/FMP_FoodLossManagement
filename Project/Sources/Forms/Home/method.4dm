//%attributes = {"invisible":true}
// Home -- form method. Shows the record counts on load.
Case of
	: (FORM Event.code=On Load)
		Form.statusText:="ロス登録 "+String(ds.LossEntries.all().length)+"件 / 食品マスタ "+String(ds.Foods.all().length)+"件"
End case
