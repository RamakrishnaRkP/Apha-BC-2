pageextension 50158 "Purch Quote Ext" extends "Purchase Quote"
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