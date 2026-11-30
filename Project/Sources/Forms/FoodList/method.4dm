//%attributes = {"invisible":true}
// FoodList -- form method.
Case of
	: (FORM Event.code=On Load)
		LoadFoods("")
End case
