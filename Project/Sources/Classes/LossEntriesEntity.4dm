// LossEntriesEntity -- computed attributes for the ロス登録 day record.
Class extends Entity

// weekday -- the 登録日_曜日 calculation of the original sample (WED, THU, ...).
Function get weekday() : Text

var $dayNames : Collection

If (This.entryDate=Null)
	return ""
End if
$dayNames:=New collection("SUN"; "MON"; "TUE"; "WED"; "THU"; "FRI"; "SAT")
return $dayNames[(Day number(This.entryDate)-1)]

// itemCount -- number of loss items registered for this day (orphan items excluded).
Function get itemCount() : Integer

return This.lossItems.length

// totalAmount -- the c_ロス合計金額 calculation of the original sample: the sum
// of the per-item rounded loss amounts.
Function get totalAmount() : Integer

var $total : Integer
var $item : cs.LossItemsEntity

For each ($item; This.lossItems)
	$total:=$total+$item.lossAmount
End for each
return $total
