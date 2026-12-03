pageextension 50169 "Purchase Order Sub Ext" extends "Purchase Order Subform"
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