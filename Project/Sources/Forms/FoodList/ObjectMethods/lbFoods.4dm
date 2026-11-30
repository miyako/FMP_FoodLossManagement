//%attributes = {"invisible":true}
// lbFoods -- double click opens the food detail.
If (FORM Event.code=On Double Clicked)
	If (Form.currentFood#Null)
		OpenFoodDetail(Form.currentFood.entity; False)
		LoadFoods(Form.searchText)
	End if
End if
