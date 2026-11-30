//%attributes = {"invisible":true}
If (FORM Event.code=On Clicked)
	var $newFood : cs.FoodsEntity

	$newFood:=ds.Foods.new()
	OpenFoodDetail($newFood; True)
	LoadFoods(Form.searchText)
End if
