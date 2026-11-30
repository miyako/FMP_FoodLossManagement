// GenerateSampleData -- seeds the demo data set.
//
// Called by SeedIfNeeded (On Startup) when the database is empty. Also
// runnable by hand (tool4d --startup-method) to rebuild the data after
// deleting it.
//
// The data is the original FileMaker sample (食品ロス管理, Claris jpapps
// 0131), extracted from the .fmp12 file with fmptools (fmp2json): 3 day
// entries, 15 foods and 34 loss items. Text keeps the original wording
// verbatim. The original stores FileMaker UUID primary keys; the port uses
// longint auto-sequence keys and resolves the foreign keys while seeding.
//
// The original data contains rows that FileMaker kept without referential
// integrity: 5 loss items point at ロス登録 parents that no longer exist and
// 1 loss item has no parent at all. They are seeded with an unset
// lossEntryID (they belong to no day) -- dropping them would misreport the
// record counts against the fmp2json dump.
#DECLARE

var $foods : Collection
var $f : Object
var $food : cs.FoodsEntity
var $foodIds : Object
var $entries : Collection
var $e : Object
var $entry : cs.LossEntriesEntity
var $entryIds : Object
var $items : Collection
var $it : Object
var $item : cs.LossItemsEntity
var $status : Object

If (ds.Foods.all().length>0)
	return
End if

$foodIds:=New object()
$entryIds:=New object()

// --- foods (食品マスタ) -----------------------------------------------------
$foods:=New collection()
$foods.push(New object("id"; "D011C9E0-BEF3-440C-A1BC-524AA8B3CF6D"; "name"; "アイスコーヒー"; "price"; 300; "qty"; 2000; "life"; "抽出後3日"; "cat"; "DRINK"; "unit"; "ml"))
$foods.push(New object("id"; "7E814AF0-2AC1-4D86-89FC-F84E47AEF136"; "name"; "アイスティー"; "price"; 200; "qty"; 2000; "life"; "開封後10日"; "cat"; "DRINK"; "unit"; "ml"))
$foods.push(New object("id"; "326A3E6E-C625-4BD6-B945-B7C00019C9D3"; "name"; "牛乳"; "price"; 100; "qty"; 1000; "life"; "開封後3日"; "cat"; "DRINK"; "unit"; "ml"))
$foods.push(New object("id"; "A45ED4D9-37D1-4A96-A14D-DD81DE2A9B51"; "name"; "オレンジジュース"; "price"; 200; "qty"; 1000; "life"; "開封後10日"; "cat"; "DRINK"; "unit"; "ml"))
$foods.push(New object("id"; "33C46945-02F6-4D98-A966-3919BD3288C7"; "name"; "アップルジュース"; "price"; 200; "qty"; 1000; "life"; "開封後10日"; "cat"; "DRINK"; "unit"; "ml"))
$foods.push(New object("id"; "9A076761-71CF-4A5F-BD7D-CA094CB90BF9"; "name"; "ブレンド"; "price"; 300; "qty"; 2000; "life"; "抽出後60分"; "cat"; "DRINK"; "unit"; "ml"))
$foods.push(New object("id"; "C1AD9715-09CC-407D-A2A5-6E5334EF5127"; "name"; "食パン8枚切"; "price"; 200; "qty"; 8; "life"; "袋に記載"; "cat"; "FOOD"; "unit"; "枚"))
$foods.push(New object("id"; "B30B45E3-F922-43D6-8EDA-FD1C15B807E5"; "name"; "ロースハム"; "price"; 200; "qty"; 150; "life"; "袋に記載"; "cat"; "FOOD"; "unit"; "g"))
$foods.push(New object("id"; "2BD9F96A-2987-4757-A7D3-DFD08524FF4A"; "name"; "レタス"; "price"; 200; "qty"; 300; "life"; "カット後24時間"; "cat"; "FOOD"; "unit"; "g"))
$foods.push(New object("id"; "47548640-C344-4F66-8ADE-CFA751AC6590"; "name"; "トマト"; "price"; 100; "qty"; 200; "life"; "カット後24時間"; "cat"; "FOOD"; "unit"; "g"))
$foods.push(New object("id"; "168CB1C2-8AA0-41E6-9C3B-BFF7756DAD25"; "name"; "ベーコン"; "price"; 300; "qty"; 200; "life"; "袋に記載"; "cat"; "FOOD"; "unit"; "g"))
$foods.push(New object("id"; "9FF2D821-43C5-4811-92C7-9406AE1F2404"; "name"; "食パン6枚切"; "price"; 200; "qty"; 6; "life"; "袋に記載"; "cat"; "FOOD"; "unit"; "枚"))
$foods.push(New object("id"; "AF788AC5-4B99-4ACA-AB96-000A979BE6CD"; "name"; "卵"; "price"; 150; "qty"; 10; "life"; "袋に記載"; "cat"; "FOOD"; "unit"; "個"))
$foods.push(New object("id"; "BDD02D98-91D6-4443-BB37-B6F58E3D442D"; "name"; "レモン"; "price"; 100; "qty"; 200; "life"; "カット後24時間"; "cat"; "FOOD"; "unit"; "g"))
$foods.push(New object("id"; "6D21366F-8FE7-41D2-962E-24A754074975"; "name"; "バナナ"; "price"; 200; "qty"; 500; "life"; "納品後4日"; "cat"; "FOOD"; "unit"; "g"))

For each ($f; $foods)
	$food:=ds.Foods.new()
	$food.foodName:=$f.name
	$food.price:=$f.price
	$food.quantity:=$f.qty
	$food.shelfLife:=$f.life
	$food.category:=$f.cat
	$food.unit:=$f.unit
	$status:=$food.save()
	If (Not($status.success))
		ALERT("サンプルデータの登録に失敗しました: "+$status.errors[0].message)
		return
	End if
	$foodIds[$f.id]:=$food
End for each

// --- loss entries (ロス登録) -------------------------------------------------
$entries:=New collection()
$entries.push(New object("id"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "date"; !2023-08-16!; "by"; "Admin 2023/08/18 15:44:25"))
$entries.push(New object("id"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "date"; !2023-08-17!; "by"; "Admin 2023/08/18 16:08:56"))
$entries.push(New object("id"; "B18E961E-C453-4019-91FF-6CBFA542A672"; "date"; !2023-08-18!; "by"; "Admin 2023/09/04 15:00:27"))

For each ($e; $entries)
	$entry:=ds.LossEntries.new()
	$entry.entryDate:=$e.date
	$entry.registrant:=$e.by
	$status:=$entry.save()
	If (Not($status.success))
		ALERT("サンプルデータの登録に失敗しました: "+$status.errors[0].message)
		return
	End if
	$entryIds[$e.id]:=$entry
End for each

// --- loss items (ロス食品) ---------------------------------------------------
// weight Null = the original record never got a weight; entryId "" = the
// original parent day no longer exists (or was never set).
$items:=New collection()
$items.push(New object("entry"; ""; "food"; "168CB1C2-8AA0-41E6-9C3B-BFF7756DAD25"; "w"; Null; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "168CB1C2-8AA0-41E6-9C3B-BFF7756DAD25"; "w"; 90; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "C1AD9715-09CC-407D-A2A5-6E5334EF5127"; "w"; 2; "memo"; "調理ミス"))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "2BD9F96A-2987-4757-A7D3-DFD08524FF4A"; "w"; 50; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "D011C9E0-BEF3-440C-A1BC-524AA8B3CF6D"; "w"; 300; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "7E814AF0-2AC1-4D86-89FC-F84E47AEF136"; "w"; 400; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "326A3E6E-C625-4BD6-B945-B7C00019C9D3"; "w"; 100; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "BDD02D98-91D6-4443-BB37-B6F58E3D442D"; "w"; 30; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "47548640-C344-4F66-8ADE-CFA751AC6590"; "w"; 30; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "AF788AC5-4B99-4ACA-AB96-000A979BE6CD"; "w"; 4; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "33C46945-02F6-4D98-A966-3919BD3288C7"; "w"; 100; "memo"; Null))
$items.push(New object("entry"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "food"; "C1AD9715-09CC-407D-A2A5-6E5334EF5127"; "w"; 3; "memo"; Null))
$items.push(New object("entry"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "food"; "2BD9F96A-2987-4757-A7D3-DFD08524FF4A"; "w"; 150; "memo"; Null))
$items.push(New object("entry"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "food"; "D011C9E0-BEF3-440C-A1BC-524AA8B3CF6D"; "w"; 300; "memo"; Null))
$items.push(New object("entry"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "food"; "33C46945-02F6-4D98-A966-3919BD3288C7"; "w"; 100; "memo"; Null))
$items.push(New object("entry"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "food"; "9A076761-71CF-4A5F-BD7D-CA094CB90BF9"; "w"; 600; "memo"; Null))
$items.push(New object("entry"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "food"; "AF788AC5-4B99-4ACA-AB96-000A979BE6CD"; "w"; 1; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "A45ED4D9-37D1-4A96-A14D-DD81DE2A9B51"; "w"; 150; "memo"; Null))
$items.push(New object("entry"; "36ECFA51-78A7-4536-9C92-70F444788D39"; "food"; "9A076761-71CF-4A5F-BD7D-CA094CB90BF9"; "w"; 300; "memo"; Null))
$items.push(New object("entry"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "food"; "47548640-C344-4F66-8ADE-CFA751AC6590"; "w"; Null; "memo"; Null))
$items.push(New object("entry"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "food"; "168CB1C2-8AA0-41E6-9C3B-BFF7756DAD25"; "w"; Null; "memo"; Null))
$items.push(New object("entry"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "food"; "9FF2D821-43C5-4811-92C7-9406AE1F2404"; "w"; Null; "memo"; Null))
$items.push(New object("entry"; "79BFA1CD-0CCD-4E2D-9C73-332F2462B16A"; "food"; "A45ED4D9-37D1-4A96-A14D-DD81DE2A9B51"; "w"; Null; "memo"; Null))
$items.push(New object("entry"; "397E9E86-EBA1-4A7B-9610-86AF89A2A7C5"; "food"; "BDD02D98-91D6-4443-BB37-B6F58E3D442D"; "w"; 300; "memo"; Null))
$items.push(New object("entry"; "397E9E86-EBA1-4A7B-9610-86AF89A2A7C5"; "food"; "9FF2D821-43C5-4811-92C7-9406AE1F2404"; "w"; 2; "memo"; Null))
$items.push(New object("entry"; "397E9E86-EBA1-4A7B-9610-86AF89A2A7C5"; "food"; "AF788AC5-4B99-4ACA-AB96-000A979BE6CD"; "w"; 3; "memo"; Null))
$items.push(New object("entry"; "B66D0C43-983F-4703-AE02-F43A154B5864"; "food"; "9FF2D821-43C5-4811-92C7-9406AE1F2404"; "w"; 3; "memo"; Null))
$items.push(New object("entry"; "B66D0C43-983F-4703-AE02-F43A154B5864"; "food"; "AF788AC5-4B99-4ACA-AB96-000A979BE6CD"; "w"; 2; "memo"; Null))
$items.push(New object("entry"; "B18E961E-C453-4019-91FF-6CBFA542A672"; "food"; "B30B45E3-F922-43D6-8EDA-FD1C15B807E5"; "w"; 150; "memo"; Null))
$items.push(New object("entry"; "B18E961E-C453-4019-91FF-6CBFA542A672"; "food"; "47548640-C344-4F66-8ADE-CFA751AC6590"; "w"; 80; "memo"; Null))
$items.push(New object("entry"; "B18E961E-C453-4019-91FF-6CBFA542A672"; "food"; "AF788AC5-4B99-4ACA-AB96-000A979BE6CD"; "w"; 2; "memo"; Null))
$items.push(New object("entry"; "B18E961E-C453-4019-91FF-6CBFA542A672"; "food"; "D011C9E0-BEF3-440C-A1BC-524AA8B3CF6D"; "w"; 300; "memo"; Null))
$items.push(New object("entry"; "B18E961E-C453-4019-91FF-6CBFA542A672"; "food"; "A45ED4D9-37D1-4A96-A14D-DD81DE2A9B51"; "w"; 150; "memo"; Null))
$items.push(New object("entry"; "B18E961E-C453-4019-91FF-6CBFA542A672"; "food"; "326A3E6E-C625-4BD6-B945-B7C00019C9D3"; "w"; 300; "memo"; Null))

For each ($it; $items)
	$item:=ds.LossItems.new()
	If ($it.entry="")
		$item.lossEntryID:=Null
		$item.lossEntry:=Null
	Else
		$item.lossEntry:=$entryIds[$it.entry]
	End if
	$item.food:=$foodIds[$it.food]
	$item.lossWeight:=$it.w
	$item.memo:=$it.memo
	$status:=$item.save()
	If (Not($status.success))
		ALERT("サンプルデータの登録に失敗しました: "+$status.errors[0].message)
		return
	End if
End for each
