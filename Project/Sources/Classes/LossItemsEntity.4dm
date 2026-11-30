// LossItemsEntity -- computed attributes for the ロス食品 record.
Class extends Entity

// foodName -- the related 食品マスタ name.
Function get foodName() : Text

If (This.food=Null)
	return ""
End if
return This.food.foodName

// unit -- the related 食品マスタ weight unit (ml / g / 枚 / 個).
Function get unit() : Text

If (This.food=Null)
	return ""
End if
return This.food.unit

// lossAmount -- the c_ロス金額 calculation of the original sample:
// 金額 x ロス重量 / 重量, rounded to whole yen. 0 when no weight is set yet.
Function get lossAmount() : Integer

var $food : cs.FoodsEntity

$food:=This.food
If ($food=Null)
	return 0
End if
If (This.lossWeight=Null)
	return 0
End if
If ($food.quantity=0)
	return 0
End if
return Round(($food.price*This.lossWeight)/$food.quantity; 0)

// lossAmountText -- the loss amount for display, e.g. "135円".
Function get lossAmountText() : Text

return String(This.lossAmount)+"円"
