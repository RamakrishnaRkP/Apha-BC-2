pageextension 50173 "Purch Cr Memo Sub Ext" extends "Purch. Cr. Memo Subform"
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