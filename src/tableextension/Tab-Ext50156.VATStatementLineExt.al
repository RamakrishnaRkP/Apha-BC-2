tableextension 50156 "VAT Statement Line Ext" extends "VAT Statement Line"
{
    fields
    {
        field(50000; "City"; Text[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Post Code".City;
        }
        field(50001; "Show VAT"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

}