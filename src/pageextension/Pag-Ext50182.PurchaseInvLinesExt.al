pageextension 50182 "Purchase Inv Lines Ext" extends "Posted Purchase Invoice Lines"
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