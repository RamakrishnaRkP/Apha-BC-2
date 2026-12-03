pageextension 50176 "Pos Purch Rcpt Sub Ext" extends "Posted Purchase Rcpt. Subform"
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