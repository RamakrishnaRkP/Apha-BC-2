pageextension 50166 "Purch Quote Sub Ext" extends "Purchase Quote Subform"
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