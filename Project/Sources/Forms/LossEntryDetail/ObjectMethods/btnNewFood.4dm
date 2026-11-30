//%attributes = {"invisible":true}
// btnNewFood -- registers a new food in 食品マスタ, then refreshes the picker.
If (FORM Event.code=On Clicked)
	var $newFood : cs.FoodsEntity

	$newFood:=ds.Foods.new()
	OpenFoodDetail($newFood; True)
	LoadFoodDrop()
End if
