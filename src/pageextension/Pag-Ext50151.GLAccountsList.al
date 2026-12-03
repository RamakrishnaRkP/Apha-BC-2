pageextension 50151 "GL Accounts List" extends "Chart of Accounts"
{
    layout
    {
        addafter(Name)
        {
            field("VAT Category"; Rec."VAT Category_GSS")
            {
                Visible = false;
                ApplicationArea = All;
            }
        }
    }
}