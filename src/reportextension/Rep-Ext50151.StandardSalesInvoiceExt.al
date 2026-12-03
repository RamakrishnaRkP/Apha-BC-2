reportextension 50151 "Standard Sales - Invoice Ext" extends "Standard Sales - Invoice"
{
    WordLayout = 'TestAlpha.docx';
    dataset
    {
        add(Header)
        {
            column(Currency_Code; CurrencyCode)
            {

            }
        }
        modify(Header)
        {
            trigger OnAfterAfterGetRecord()
            begin
                if Header."Currency Code" = '' then
                    CurrencyCode := 'AED'
                else
                    CurrencyCode := Header."Currency Code";
            end;
        }
    }
    var
        CurrencyCode: Code[20];
}