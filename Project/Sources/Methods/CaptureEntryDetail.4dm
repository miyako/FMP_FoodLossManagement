//%attributes = {"invisible":true}
// CaptureEntryDetail -- form-data factory for dialog_screenshot_with_data:
// returns the form data for the first day entry (2023/08/16).
#DECLARE($formName : Text) : Object

var $entry : cs.LossEntriesEntity

$entry:=ds.LossEntries.query("entryDate = :1"; !2023-08-16!).first()
return New object("entity"; $entry; "isNew"; False)
