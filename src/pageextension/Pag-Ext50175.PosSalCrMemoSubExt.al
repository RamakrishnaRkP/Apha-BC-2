pageextension 50175 "Pos Sal CrMemo Sub Ext" extends "Posted Sales Cr. Memo Subform"
{
    layout
    {
        addafter(Quantity)
        {
            field(RemarksOnVATUsed; Rec.RemarksOnVATUsed)
            {
                ApplicationArea = All;
            }
        }
    }
}