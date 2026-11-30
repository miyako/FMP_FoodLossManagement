//%attributes = {"invisible":true}
// PrintDailyReport -- prints one day's loss record to a PDF file using the
// DailyReport print form.
#DECLARE($entity : cs.LossEntriesEntity; $pdfPath : Text)

var $form : Object
var $width; $height; $pages; $printed : Integer
var $item : cs.LossItemsEntity

If ($entity=Null)
	return
End if

LOG EVENT(Into system standard outputs; "PR A"; Information message)
$form:=New object()
$form.dateLine:="登録日: "+Replace string(Substring(String($entity.entryDate; ISO date); 1; 10); "-"; "/")+" ("+$entity.weekday+")"
$form.registrantLine:="登録者: "+$entity.registrant

$form.itemsText:=""
var $weightText; $memoText : Text
For each ($item; $entity.lossItems.orderBy("ID"))
	$weightText:=""
	If (Not($item.lossWeight=Null))
		$weightText:=String($item.lossWeight)+$item.unit
	End if
	$memoText:=""
	If (Not($item.memo=Null))
		$memoText:="　（"+$item.memo+"）"
	End if
	$form.itemsText:=$form.itemsText+$item.foodName+"　"+$weightText+"　"+String($item.lossAmount)+"円"+$memoText
	$form.itemsText:=$form.itemsText+Char(Carriage return)
End for each
$form.totalLine:="本日のロス合計金額: "+String($entity.totalAmount)+"円"

LOG EVENT(Into system standard outputs; "PR B"; Information message)
FORM GET PROPERTIES("DailyReport"; $width; $height; $pages)
LOG EVENT(Into system standard outputs; "PR C"; Information message)
SET PRINT OPTION(Destination option; 3; $pdfPath)
LOG EVENT(Into system standard outputs; "PR D"; Information message)
OPEN PRINTING JOB
LOG EVENT(Into system standard outputs; "PR E"; Information message)
$printed:=Print form("DailyReport"; $form; 0; $height)
LOG EVENT(Into system standard outputs; "PR F"; Information message)
CLOSE PRINTING JOB
