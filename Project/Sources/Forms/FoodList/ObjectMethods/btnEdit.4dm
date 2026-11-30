//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	If (Form.currentFood=Null)
		ALERT("食品を選択してください。")
	Else
		OpenFoodDetail(Form.currentFood.entity; False)
		LoadFoods(Form.searchText)
	End if
End if
