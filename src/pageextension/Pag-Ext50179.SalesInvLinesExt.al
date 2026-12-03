pageextension 50179 "Sales Inv Lines Ext" extends "Posted Sales Invoice Lines"
{
    layout
    {
        addafter(Amount)
        {
            field(RemarksOnVATUsed; Rec.RemarksOnVATUsed)
            {
                ApplicationArea = All;
            }
        }
    }
}