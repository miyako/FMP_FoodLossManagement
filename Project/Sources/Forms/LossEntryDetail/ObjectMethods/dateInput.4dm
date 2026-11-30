//%attributes = {"invisible":true}
// dateInput -- refreshes the weekday display when the entry date changes.
If (FORM Event.code=On Data Change)
	Form.weekdayText:=Form.entity.weekday
End if
