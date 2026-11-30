//%attributes = {"invisible":true}
// TestPdf -- headless test of the print pipeline; writes a controlled PDF.
#DECLARE
var $entry : cs.LossEntriesEntity
$entry:=ds.LossEntries.query("entryDate = :1"; !2023-08-16!).first()
PrintDailyReport($entry; "/tmp/flss/report.pdf")
LOG EVENT(Into system standard outputs; "PDFTEST done size="+String(File("/tmp/flss/report.pdf").size); Information message)
QUIT 4D
