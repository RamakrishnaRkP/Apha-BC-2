tableextension 50158 "Sal Cr Memo Hdr Ext" extends "Sales Cr.Memo Header"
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