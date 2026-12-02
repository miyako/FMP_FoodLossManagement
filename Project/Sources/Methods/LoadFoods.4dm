//%attributes = {"invisible":true}
// LoadFoods -- fills the 食品マスタ list (Form.foods) with one display object
// per food, optionally filtered by a name fragment (contains, case ignored,
// like the original sample's search).
#DECLARE($searchText : Text)

var $selection : cs.FoodsSelection
var $f : cs.FoodsEntity

If (Length($searchText)>0)
	$selection:=ds.Foods.query("foodName = :1"; "@"+$searchText+"@")
Else
	$selection:=ds.Foods.all()
End if

Form.foods:=New collection()
For each ($f; $selection.orderBy("foodName"))
	Form.foods.push(New object("entity"; $f; "foodName"; $f.foodName; "categoryLabel"; $f.categoryLabel; "priceText"; String($f.price)+"円"; "quantityText"; String($f.quantity)+$f.unit; "unit"; $f.unit; "shelfLife"; $f.shelfLife; "unitPrice"; $f.unitPriceText))
End for each
Form.currentFood:=Null
Form.statusText:=String(Form.foods.length)+"件"
OBJECT SET ENABLED(*; "btnEdit"; False)  // reloaded list has no selection
OBJECT SET ENABLED(*; "btnDelete"; False)
