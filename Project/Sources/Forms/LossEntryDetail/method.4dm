//%attributes = {"invisible":true}
// LossEntryDetail -- form method.
Case of
	: (FORM Event.code=On Load)
		Form.weekdayText:=Form.entity.weekday
		LoadFoodDrop()
		LoadLossItems(Form.entity)
End case
