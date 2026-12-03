pageextension 50183 "Pos Pur CrMemo Lines Ext" extends "Posted Purchase Cr. Memo Lines"
{
    layout
    {
        addafter(Amount)
        {
            field(RemarksOnVATUsed; Rec.RemarksOnVATUsed)
            {
                ApplicationArea = All;
            }
        }
    }
}