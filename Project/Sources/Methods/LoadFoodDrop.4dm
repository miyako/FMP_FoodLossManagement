//%attributes = {"invisible":true}
// LoadFoodDrop -- fills the food picker dropdown of the day detail form.
// The dropdown is object-based: Form.foodDrop = {values; index; currentValue}
// with the matching food IDs kept in Form.foodKeys.
var $selection : cs.FoodsSelection
var $values : Collection
var $keys : Collection
var $f : cs.FoodsEntity

$values:=New collection()
$keys:=New collection()
$selection:=ds.Foods.all().orderBy("foodName")
For each ($f; $selection)
	$values.push($f.foodName)
	$keys.push($f.ID)
End for each
Form.foodDrop:=New object("values"; $values; "index"; -1; "currentValue"; "")
Form.foodKeys:=$keys
