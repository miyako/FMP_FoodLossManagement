//%attributes = {"invisible":true}
// btnAdd -- adds the selected food to this day, with the duplicate check of
// the original sample (重複登録を防ぐチェック機能). A new item starts without
// a weight, exactly like the original sample's records.
If (FORM Event.code=On Clicked)
	var $foodId : Integer
	var $dup : cs.LossItemsSelection
	var $item : cs.LossItemsEntity
	var $status : Object

	If (Form.foodDrop.index<0)
		ALERT("食品を選択してください。")
	Else
		$foodId:=Form.foodKeys[Form.foodDrop.index]
		$dup:=Form.entity.lossItems.query("foodID = :1"; $foodId)
		If ($dup.length>0)
			CONFIRM("この食品は既に登録されています。重複して追加しますか？")
			If (OK#1)
				return
			End if
		End if
		$item:=ds.LossItems.new()
		$item.lossEntry:=Form.entity
		$item.food:=ds.Foods.get($foodId)
		$status:=$item.save()
		If ($status.success)
			LoadLossItems(Form.entity)
		Else
			ALERT("追加できませんでした: "+$status.errors[0].message)
		End if
	End if
End if
