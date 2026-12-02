//%attributes = {"invisible":true}
// ExportDailyPdf -- writes one day's loss record to a PDF file on the
// desktop and opens it (1日の記録情報をPDF出力). The report itself is
// printed by PrintDailyReport so tests can target a controlled path.
#DECLARE($entity : cs.LossEntriesEntity)

var $pdfPath : Text
var $f : 4D.File
var $sw : 4D.SystemWorker

If ($entity=Null)
	return
End if

$pdfPath:=Folder(fk desktop folder).path+"ロス登録_"+Replace string(Substring(String($entity.entryDate; ISO date); 1; 10); "-"; "")+".pdf"
PrintDailyReport($entity; $pdfPath)

$f:=File($pdfPath)
If ($f.exists)
	// OPEN URL is silent on a path containing non-ASCII characters (the file
	// is written but no viewer opens); hand the file to the OS opener.
	If (Is macOS())
		$sw:=4D.SystemWorker.new("/usr/bin/open \""+$pdfPath+"\"")
	Else
		$sw:=4D.SystemWorker.new("cmd /c start \"\" \""+$pdfPath+"\"")
	End if
Else
	ALERT("PDFの作成に失敗しました: "+$pdfPath)
End if
