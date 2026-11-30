//%attributes = {"invisible":true}
// SelfTest -- headless verification of the ported data model (run with
// tool4d --startup-method SelfTest). Prints SELFTEST PASS/FAIL markers; the
// process exit code is not meaningful under tool4d, gate on the markers.
//
// Note: a project method file holds a single method -- helper assertions
// live in the SelfTestHelpers class.
#DECLARE

ON ERR CALL("SelfTestErrHandler")

var $helpers : cs.SelfTestHelpers
var $intChecks; $textChecks : Collection
var $entry : cs.LossEntriesEntity
var $item : cs.LossItemsEntity
var $ok : Boolean

$helpers:=cs.SelfTestHelpers.new()
$intChecks:=New collection()
$textChecks:=New collection()

SeedIfNeeded()

$intChecks.push(New object("label"; "food count"; "actual"; ds.Foods.all().length; "expected"; 15))
$intChecks.push(New object("label"; "entry count"; "actual"; ds.LossEntries.all().length; "expected"; 3))
$intChecks.push(New object("label"; "item count"; "actual"; ds.LossItems.all().length; "expected"; 34))

// 2023/08/16: weekday WED, day total 498円 (verified against the original)
$entry:=ds.LossEntries.query("entryDate = :1"; !2023-08-16!).first()
If ($entry=Null)
	$intChecks.push(New object("label"; "2023/08/16 entry present"; "actual"; 0; "expected"; 1))
Else
	$textChecks.push(New object("label"; "weekday"; "actual"; $entry.weekday; "expected"; "WED"))
	$intChecks.push(New object("label"; "day total"; "actual"; $entry.totalAmount; "expected"; 498))
	$intChecks.push(New object("label"; "item count of day"; "actual"; $entry.itemCount; "expected"; 12))
End if

// 2023/08/17 and 2023/08/18 exist
$entry:=ds.LossEntries.query("entryDate = :1"; !2023-08-17!).first()
If ($entry=Null)
	$intChecks.push(New object("label"; "2023/08/17 entry present"; "actual"; 0; "expected"; 1))
Else
	$textChecks.push(New object("label"; "2023/08/17 weekday"; "actual"; $entry.weekday; "expected"; "THU"))
End if
$entry:=ds.LossEntries.query("entryDate = :1"; !2023-08-18!).first()
If ($entry=Null)
	$intChecks.push(New object("label"; "2023/08/18 entry present"; "actual"; 0; "expected"; 1))
Else
	$textChecks.push(New object("label"; "2023/08/18 weekday"; "actual"; $entry.weekday; "expected"; "FRI"))
End if

// per-item calculation 金額 x ロス重量 / 重量
$entry:=ds.LossEntries.query("entryDate = :1"; !2023-08-16!).first()
$item:=ds.LossItems.query("food.foodName = :1 && lossEntryID = :2"; "ベーコン"; $entry.ID).first()
If ($item=Null)
	$intChecks.push(New object("label"; "ベーコン item present"; "actual"; 0; "expected"; 1))
Else
	$intChecks.push(New object("label"; "ベーコン 90g"; "actual"; $item.lossAmount; "expected"; 135))
End if
$item:=ds.LossItems.query("food.foodName = :1 && lossEntryID = :2"; "レタス"; $entry.ID).first()
If ($item=Null)
	$intChecks.push(New object("label"; "レタス item present"; "actual"; 0; "expected"; 1))
Else
	$intChecks.push(New object("label"; "レタス 50g"; "actual"; $item.lossAmount; "expected"; 33))
End if

// relation traversal
$item:=ds.LossItems.query("food.foodName = :1"; "卵").first()
If ($item=Null)
	$intChecks.push(New object("label"; "卵 item present"; "actual"; 0; "expected"; 1))
Else
	$textChecks.push(New object("label"; "卵 unit"; "actual"; $item.unit; "expected"; "個"))
End if

// orphaned rows survived the port (5 pointing at parent days that no
// longer exist, 1 with no parent at all). Note: query("attr = :1"; Null)
// does not match nulls -- write query("attr = null").
$intChecks.push(New object("label"; "orphan items"; "actual"; ds.LossItems.query("lossEntryID = null").length; "expected"; 6))

$ok:=$helpers.runIntChecks($intChecks)
$ok:=$helpers.runTextChecks($textChecks) && $ok

If ($ok)
	LOG EVENT(Into system standard outputs; "SELFTEST PASS"; Information message)
Else
	LOG EVENT(Into system standard outputs; "SELFTEST FAIL"; Information message)
End if
QUIT 4D
