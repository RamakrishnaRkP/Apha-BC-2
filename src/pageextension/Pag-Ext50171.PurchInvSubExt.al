pageextension 50171 "Purch Inv Sub Ext" extends "Purch. Invoice Subform"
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