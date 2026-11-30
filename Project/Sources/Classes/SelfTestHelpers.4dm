// SelfTestHelpers -- assertion helpers for the headless SelfTest method.
Class constructor

// runIntChecks -- logs and evaluates integer assertions; returns True when
// every check passed.
Function runIntChecks($checks : Collection) : Boolean

var $c : Object
var $ok : Boolean

$ok:=True
For each ($c; $checks)
	If ($c.actual=$c.expected)
		LOG EVENT(Into system standard outputs; "SELFTEST PASS "+$c.label+" = "+String($c.actual); Information message)
	Else
		$ok:=False
		LOG EVENT(Into system standard outputs; "SELFTEST FAIL "+$c.label+" = "+String($c.actual)+" (expected "+String($c.expected)+")"; Information message)
	End if
End for each
return $ok

// runTextChecks -- logs and evaluates text assertions; returns True when
// every check passed.
Function runTextChecks($checks : Collection) : Boolean

var $c : Object
var $ok : Boolean

$ok:=True
For each ($c; $checks)
	If ($c.actual=$c.expected)
		LOG EVENT(Into system standard outputs; "SELFTEST PASS "+$c.label+" = "+$c.actual; Information message)
	Else
		$ok:=False
		LOG EVENT(Into system standard outputs; "SELFTEST FAIL "+$c.label+" = "+$c.actual+" (expected "+$c.expected+")"; Information message)
	End if
End for each
return $ok
