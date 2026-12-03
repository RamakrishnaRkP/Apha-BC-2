tableextension 50151 "Sales Header Ext" extends "Sales Header"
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