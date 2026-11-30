//%attributes = {"invisible":true}
// ExportDailyPdf -- writes one day's loss record to a PDF file on the
// desktop and opens it (1日の記録情報をPDF出力). The report itself is
// printed by PrintDailyReport so tests can target a controlled path.
#DECLARE($entity : cs.LossEntriesEntity)

var $pdfPath : Text

If ($entity=Null)
	return
End if

$pdfPath:=Folder(fk desktop folder).path+"ロス登録_"+Replace string(Substring(String($entity.entryDate; ISO date); 1; 10); "-"; "")+".pdf"
PrintDailyReport($entity; $pdfPath)
OPEN URL($pdfPath)
