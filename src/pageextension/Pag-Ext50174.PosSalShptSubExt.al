pageextension 50174 "Pos Sal Shpt Sub Ext" extends "Posted Sales Shpt. Subform"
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