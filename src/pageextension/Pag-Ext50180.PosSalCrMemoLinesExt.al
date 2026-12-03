pageextension 50180 "Pos Sal CrMemo Lines Ext" extends "Posted Sales Credit Memo Lines"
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