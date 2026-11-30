// OpenLossEntryDetail -- shows one day entry (existing or new) in the
// ロス登録 detail dialog and saves it on confirmation. Shared by 新規登録 and
// the list box double click; the 新規登録 button passes isNew=True.
// A new entry is saved immediately (with today's date and the registrant
// stamp, like FileMaker commits the record on creation) so that loss items
// added in the dialog can reference it.
#DECLARE($entity : cs.LossEntriesEntity; $isNew : Boolean)

var $form : Object
var $window : Integer
var $status : Object

If ($isNew)
	$entity.entryDate:=Current date
	$entity.registrant:="Admin "+Replace string(Substring(String(Current date; ISO date); 1; 10); "-"; "/")+" "+String(Current time)
	$status:=$entity.save()
	If (Not($status.success))
		ALERT("保存できませんでした: "+$status.errors[0].message)
		return
	End if
End if

$form:=New object("entity"; $entity; "isNew"; $isNew)

$window:=Open form window("LossEntryDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
DIALOG("LossEntryDetail"; $form)
CLOSE WINDOW($window)

If (OK=1)
	$status:=$form.entity.save()
	If (Not($status.success))
		ALERT("保存できませんでした: "+$status.errors[0].message)
	End if
End if
