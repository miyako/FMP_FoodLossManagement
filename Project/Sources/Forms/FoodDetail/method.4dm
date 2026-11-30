//%attributes = {"invisible":true}
// FoodDetail -- form method. Fills the category and unit pickers.
Case of
	: (FORM Event.code=On Load)
		Form.categoryDrop:=New object("values"; New collection("飲料"; "食品"); "index"; -1; "currentValue"; "")
		Form.categoryKeys:=New collection("DRINK"; "FOOD")
		If (Form.entity.category#Null)
			Form.categoryDrop.index:=Form.categoryKeys.indexOf(Form.entity.category)
		End if
		Form.unitDrop:=New object("values"; New collection("ml"; "g"; "枚"; "個"); "index"; -1; "currentValue"; "")
		Form.unitKeys:=New collection("ml"; "g"; "枚"; "個")
		If (Form.entity.unit#Null)
			Form.unitDrop.index:=Form.unitKeys.indexOf(Form.entity.unit)
		End if
End case
