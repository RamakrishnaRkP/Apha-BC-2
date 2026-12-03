tableextension 50154 "Purch Inv Header Ext" extends "Purch. Inv. Header"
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