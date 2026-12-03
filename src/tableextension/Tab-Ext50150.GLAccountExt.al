tableextension 50150 "GL Account Ext" extends "G/L Account"
{
    fields
    {
        field(50100; "VAT Category_GSS"; Option)
        {
            Caption = 'VAT Category';
            optionMembers = " ",Input,Output;
            optioncaption = '  ,Input,Output';
        }
    }

}