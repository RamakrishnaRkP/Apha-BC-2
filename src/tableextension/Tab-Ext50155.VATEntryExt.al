tableextension 50155 "VAT Entry Ext" extends "VAT Entry"
{
    fields
    {
        field(50000; "City"; Text[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Post Code".City;
        }

    }

}