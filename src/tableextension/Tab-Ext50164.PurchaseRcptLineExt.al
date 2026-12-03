tableextension 50164 "Purchase Rcpt Line Ext" extends "Purch. Rcpt. Line"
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