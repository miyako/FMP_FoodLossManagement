//%attributes = {"invisible":true}
// lbFoods -- double click opens the food detail; a selection change or click
// enables/disables the selection-dependent buttons.
Case of
	: (FORM Event.code=On Selection Change) | (FORM Event.code=On Clicked)
		OBJECT SET ENABLED(*; "btnEdit"; Form.currentFood#Null)
		OBJECT SET ENABLED(*; "btnDelete"; Form.currentFood#Null)
	: (FORM Event.code=On Double Clicked)
		If (Form.currentFood#Null)
			OpenFoodDetail(Form.currentFood.entity; False)
			LoadFoods(Form.searchText)
		End if
End case
