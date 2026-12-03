pageextension 50178 "Sales Lines Ext" extends "Sales Lines"
{
    layout
    {
        addafter("Line Amount")
        {
            field(RemarksOnVATUsed; Rec.RemarksOnVATUsed)
            {
                ApplicationArea = All;
            }
        }
    }
}