pageextension 50160 "VAT Entries Ext" extends "VAT Entries"
{
    layout
    {
        addafter("Country/Region Code")
        {
            field(City; Rec.City)
            {
                ApplicationArea = All;
            }
        }
    }
}