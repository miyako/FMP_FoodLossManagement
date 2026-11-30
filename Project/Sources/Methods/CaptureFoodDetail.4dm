//%attributes = {"invisible":true}
// CaptureFoodDetail -- form-data factory for dialog_screenshot_with_data:
// returns the form data for the first food (アイスコーヒー).
#DECLARE($formName : Text) : Object

var $food : cs.FoodsEntity

$food:=ds.Foods.query("foodName = :1"; "アイスコーヒー").first()
return New object("entity"; $food; "isNew"; False)
