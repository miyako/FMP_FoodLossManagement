// FoodsEntity -- computed attributes for the 食品マスタ record.
Class extends Entity

// categoryLabel -- the category with a display label (DRINK -> 飲料).
Function get categoryLabel() : Text

Case of
	: (This.category="DRINK")
		return "飲料"
	: (This.category="FOOD")
		return "食品"
	Else
		return This.category
End case

// unitPriceText -- unit price per 重量単位, e.g. "1.5円/g".
Function get unitPriceText() : Text

var $unitPrice : Real

If (This.quantity=0)
	return ""
End if
$unitPrice:=This.price/This.quantity
If ($unitPrice=Int($unitPrice))
	return String($unitPrice)+"円/"+This.unit
End if
return String(Round($unitPrice; 1))+"円/"+This.unit
