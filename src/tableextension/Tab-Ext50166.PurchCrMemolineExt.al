tableextension 50166 "Purch Cr Memo line Ext" extends "Purch. Cr. Memo Line"
{
    fields
    {
        field(50000; "RemarksOnVATUsed"; Text[250])
        {
            Caption = 'Remarks On VAT Code Used';
            DataClassification = CustomerContent;
        }
    }
}