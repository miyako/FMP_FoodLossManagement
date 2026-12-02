# 食品ロス管理 (Food Loss Management) — 4D port

A 4D 21.2 port of the Claris FileMaker sample app
[食品ロス管理](https://content.claris.com/jpapps/0131) (content.claris.com/jpapps/0131).

The original FileMaker file is kept at `fm/食品ロス管理.fmp12`; its dump is in
`fmp.json` (produced with the `4dfmp12` skill's `fmp2json`, PUA characters
stripped). Everything under `Project/` is the 4D port.

## What the app does

- Record food wasted on a given day (廃棄となる食品名と重量の登録)
- Prevent duplicate registration of the same food on the same day
  (重複登録を防ぐチェック機能)
- Compute the day's total loss amount automatically
  (食品ロス合計金額の自動算出)
- Print one day's record to PDF (1日の記録情報をPDF出力)
- Register new foods into the food master (新規食品の食品マスタへの登録)
- Search loss records by date (ロス登録日による検索) and the food master by
  name (食品マスタでの検索)

## Structure

```
Project/Sources/
  catalog.4DCatalog        3 tables: LossEntries, Foods, LossItems
  DatabaseMethods/         onStartup (seeds sample data, opens Home)
  Methods/                 list loaders, detail openers, print, self test
  Classes/                 entity classes with computed attributes
  Forms/                   Home, LossEntryList, LossEntryDetail,
                           FoodList, FoodDetail, DailyReport (print)
Resources/                 (empty; labels are hardcoded Japanese)
fm/                        original FileMaker file
docs/ui/                   runtime screenshots (4D 21.2, macOS)
```

## Field mapping (FileMaker → 4D)

| FileMaker table | FileMaker field | 4D table.field | Notes |
|---|---|---|---|
| ロス登録 | ID (UUID) | LossEntries.ID | longint autosequence PK (see decisions) |
| ロス登録 | ロス登録日 (date) | LossEntries.entryDate | indexed; search field |
| ロス登録 | 登録者 | LossEntries.registrant | see decisions |
| ロス登録 | (calc) 曜日 | LossEntries.weekday | computed attribute, `Day number` |
| ロス登録 | (calc) 件数 | LossEntries.itemCount | computed, `lossItems.length` |
| ロス登録 | (calc) ロス合計金額 | LossEntries.totalAmount | computed, sum of rounded item amounts |
| 食品マスタ | ID (UUID) | Foods.ID | longint autosequence PK |
| 食品マスタ | 食品名 | Foods.foodName | indexed; search field |
| 食品マスタ | 金額 | Foods.price | longint |
| 食品マスタ | 重量 | Foods.quantity | Real |
| 食品マスタ | 重量単位 | Foods.unit | alpha 10 |
| 食品マスタ | 消費期限 | Foods.shelfLife | alpha 255 (free text in the original) |
| 食品マスタ | カテゴリ | Foods.category | alpha 10 (DRINK/FOOD) |
| 食品マスタ | (calc) カテゴリ表示 | Foods.categoryLabel | computed (飲料/食品) |
| 食品マスタ | (calc) 単価 | Foods.unitPriceText | computed |
| ロス食品 | ID (UUID) | LossItems.ID | longint autosequence PK |
| ロス食品 | ロス登録ID | LossItems.lossEntryID | FK, index, relation integrity delete |
| ロス食品 | 食品ID | LossItems.foodID | FK, index, relation integrity reject |
| ロス食品 | ロス重量 | LossItems.lossWeight | Real, nullable |
| ロス食品 | メモ | LossItems.memo | alpha 255 |
| ロス食品 | (calc) 食品名/単位/ロス金額 | computed attributes | lossAmount = Round(price × lossWeight ÷ quantity; 0) |

The original ロス金額 formula rounds per item and the day total sums the
rounded values; the port reproduces that exactly (2023/08/16 = 498円,
matching the original's screenshot).

## Port decisions

- **UUID primary keys dropped.** FileMaker's opaque UUID text PKs become
  longint autosequence PKs. FKs were resolved at seed time (the FM dump gives
  parent UUIDs; the seeder maps them to the new PKs).
- **Orphaned rows preserved as null FKs.** The original data contains 5 loss
  items whose ロス登録 parent no longer exists and 1 item with no parent at
  all. Dropping them would change record counts, so the seeder writes them
  with a null `lossEntryID` (the FK is nullable). The list/detail UIs only
  ever show items through the relation, so orphans are invisible there — same
  as FileMaker, which also hid them.
- **New ロス登録 is saved immediately.** In FileMaker a new record exists the
  moment you enter the layout; the port commits the new entry before showing
  the detail dialog so its items can reference it.
- **監査 (audit) simplified.** The original 登録者 is a "who/when" stamp
  ("Admin 2023/08/18 15:44:25"); the port keeps the same string format.
- **Labels are hardcoded Japanese.** The sample's XLIFF resources were not
  ported; hardcoded labels avoid the `:xliff:`-literal rendering trap.
- **Styling via classes.** `styleSheets.css` classes (appTitle, bigValue,
  …) with `@media (prefers-color-scheme: dark)` overrides; no background
  rectangles, so dark mode stays readable.
- **Selection-dependent buttons are disabled, not alerting.** PDF出力 and
  削除 in the ロス登録 list (編集 and 削除 in the 食品マスタ list) start
  disabled and are toggled by the listbox's On Selection Change **and**
  On Clicked handlers; every list reload disables them again. The Null
  guards in the object methods stay as a safety net.
- **Form margins are declared with `rightMargin`/`bottomMargin`.** With both
  at 0 the form canvas shrinks to the rightmost/bottommost object, so edge
  buttons touch the window frame (the user-visible "buttons touch the
  right/bottom" report). Every screen form now declares 20/24 (26 for
  FoodDetail); the same values as the intended `windowMinWidth/Height`,
  which 4D ignores for fixed-size forms — an explicit top-level
  `width`/`height` was ignored too (the window still opened at the object
  extent).

## Running

Open `Project/FMP_FoodLossManagement.4DProject` with 4D 21.2 (built and
tested with 21.2 LTS build 100695). Sample data (15 foods, 3 days, 34 loss
items, 6 orphans — verbatim from the original) is seeded on first start.

Headless self test (13 assertions on counts, weekday, totals, per-item
amounts, relation traversal):

```
tool4d --project Project/FMP_FoodLossManagement.4DProject \
       --data "$PWD/Project/Data/data.4DD" --create-data \
       --startup-method SelfTest
# gate on SELFTEST PASS markers; exit code is not meaningful
```

## Chokepoints, failures and findings

Things that cost time during this port, in the hope they save some next time:

1. **A project method file holds exactly one method.** Helper `Function`
   blocks appended to a `.4dm` pass `check-syntax` with zero diagnostics but
   fail at runtime with `[-10508] Project method not found`. Assertions now
   live in a class (`SelfTestHelpers`).
2. **No arithmetic precedence.** `$dayNames[$This.entryDate.dayOfWeek-1]`
   evaluates as `($dayNames[...]) - 1` → error 15. Parenthesize every index
   expression: `$dayNames[(Day number($d)-1)]`.
3. **4D Date objects have no `.dayOfWeek`.** Use the `Day number` command
   (1–7, Sunday=1; 2 for a null date).
4. **`ds.Table.first()` does not exist** — `first()` is an EntitySelection
   member; `ds.Table.all().first()` works. check-syntax reports it as a
   warning (550.2) only.
5. **Relation attributes take entities, not PKs.** `$item.food := 12` fails
   at runtime with `[1508] Wrong value type`; check-syntax is blind to it.
6. **`query("attr = :1"; Null)` does not match nulls.** Write
   `query("attr = null")`.
7. **`Length(Null)` raises error 59** ("expecting a text expression") — guard
   nullable text with `Not($x=Null)` before `Length`.
8. **`String(date; ISO date)` includes the time** (`2023-08-16T00:00:00Z`);
   take `Substring(...; 1; 10)` for a plain date.
9. **tool4d `--data` and the default data folder resolve against the working
   directory**, not the project folder — always pass an absolute
   `--data "$PWD/Project/Data/data.4DD"` or you silently test a different
   data file.
10. **`dialog_screenshot` chains three methods** (`dialog_screenshot`,
    `goto_page_then_screenshot`, `screenshot_and_accept`) — missing the last
    one leaves the form open forever.
11. **4D text objects ignore their dataSource.** Dynamic print-form values
    need non-enterable `input` objects (`enterable:false`,
    `borderStyle:"none"`), otherwise the PDF prints only static labels.
12. **`Print form(form; formData; 0; height)`** needs the form height from
    `FORM GET PROPERTIES`; `SET PRINT OPTION(Destination option; 3; path)`
    must run before `OPEN PRINTING JOB`; do not call `PAGE BREAK` after the
    last page inside `OPEN PRINTING JOB` (it prints a blank page).
13. **`Folder(fk desktop folder)`** — the constant is `fk desktop folder`,
    not `fk desktop` (error 59 otherwise).
14. **`OPEN URL` silently ignores paths containing non-ASCII characters.**
    `ロス登録_20230816.pdf` was written to the Desktop but no viewer opened —
    no error, nothing in any log; `lsof` showed no process holding the file.
    `SHOW ON DISK` with a POSIX path fails the same way (classic command:
    pass `File(...).platformPath`, and it only engages QuickLook). The fix
    hands the file to the OS opener: `4D.SystemWorker.new("/usr/bin/open \""+
    $path+"\"")` on macOS (`cmd /c start "" "<path>"` on Windows) — the PDF
    then opens in Preview. Diagnosing took a GUI run with file-based logging:
    `LOG EVENT` output is invisible from a full 4D launch, so test methods
    append step markers to a file instead.

## Screenshots

![Home](docs/ui/home.png)
![ロス登録 list](docs/ui/loss-entry-list.png)
![ロス登録 detail](docs/ui/loss-entry-detail.png)
![食品マスタ list](docs/ui/food-list.png)
![食品 detail](docs/ui/food-detail.png)
![日次ロス記録 PDF](docs/ui/daily-report-pdf.png)
