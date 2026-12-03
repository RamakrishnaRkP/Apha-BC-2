tableextension 50165 "Sal Cr Memo line Ext" extends "Sales Cr.Memo Line"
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