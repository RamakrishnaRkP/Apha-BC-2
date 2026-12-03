tableextension 50157 "Purch Cr Memo Header Ext" extends "Purch. Cr. Memo Hdr."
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