pageextension 50163 "Sal Cr Memo Ext" extends "Sales Credit Memo"
{
    layout
    {
        addlast(General)
        {
            field(RemarksOnVATUsed; Rec.RemarksOnVATUsed)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}