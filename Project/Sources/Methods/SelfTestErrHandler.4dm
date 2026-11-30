//%attributes = {"invisible":true}
#DECLARE
var $errs : Collection
var $e : Object
var $text : Text
$errs:=Last errors
For each ($e; $errs)
	$text:="ERR "+String($e.err)
	If (Value type($e.message)=Is text)
		$text:=$text+" "+$e.message
	End if
	If (Value type($e.method)=Is text)
		$text:=$text+" src="+$e.method+" line="+String($e.line)
	End if
	LOG EVENT(Into system standard outputs; $text; Information message)
End for each
