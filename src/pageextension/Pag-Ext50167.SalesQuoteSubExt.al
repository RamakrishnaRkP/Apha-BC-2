pageextension 50167 "Sales Quote Sub Ext" extends "Sales Quote Subform"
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