//%attributes = {"invisible":true}
// LoadLossItems -- fills the day detail's item list box (Form.items, an
// entity selection) and refreshes the day total.
#DECLARE($entity : cs.LossEntriesEntity)

Form.items:=$entity.lossItems.orderBy("ID")
Form.currentItem:=Null
Form.totalText:=String($entity.totalAmount)+"円"
