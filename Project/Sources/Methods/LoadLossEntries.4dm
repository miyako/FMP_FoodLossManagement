//%attributes = {"invisible":true}
// LoadLossEntries -- fills the ロス登録 list (Form.entries) with one display
// object per day entry, optionally filtered by a date.
#DECLARE($d : Variant)  // Date to filter on, or !00-00-00! for every entry

var $selection : cs.LossEntriesSelection
var $e : cs.LossEntriesEntity

If (Value type($d)=Is date) && ($d#!00-00-00!)
	$selection:=ds.LossEntries.query("entryDate = :1"; $d)
Else
	$selection:=ds.LossEntries.all()
End if

Form.entries:=New collection()
For each ($e; $selection.orderBy("entryDate desc"))
	Form.entries.push(New object("entity"; $e; "entryDateText"; Replace string(Substring(String($e.entryDate; ISO date); 1; 10); "-"; "/"); "weekday"; $e.weekday; "itemCountText"; String($e.itemCount); "totalAmountText"; String($e.totalAmount)+"円"; "registrant"; $e.registrant))
End for each
Form.currentEntry:=Null
Form.statusText:=String(Form.entries.length)+"件"
OBJECT SET ENABLED(*; "btnPdf"; False)  // reloaded list has no selection
OBJECT SET ENABLED(*; "btnDelete"; False)
