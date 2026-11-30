// OpenFoodDetail -- shows one food (existing or new) in the 食品マスタ detail
// dialog and saves it on confirmation. Shared by 新規/編集 of the food list,
// by the list box double click and by 新規食品登録 of the day detail.
#DECLARE($entity : cs.FoodsEntity; $isNew : Boolean)

var $form : Object
var $window : Integer
var $status : Object

$form:=New object("entity"; $entity; "isNew"; $isNew)

$window:=Open form window("FoodDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
DIALOG("FoodDetail"; $form)
CLOSE WINDOW($window)

If (OK=1)
	$status:=$form.entity.save()
	If (Not($status.success))
		ALERT("保存できませんでした: "+$status.errors[0].message)
		$form.accepted:=False
	End if
End if
