pageextension 50150 "GL Account Card" extends "G/L Account Card"
{
    layout
    {
        addlast(General)
        {
            field("VAT Category"; Rec."VAT Category_GSS")
            {
                ApplicationArea = All;
            }
        }
    }
}