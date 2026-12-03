pageextension 50159 "Sales Quote Ext" extends "Sales Quote"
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