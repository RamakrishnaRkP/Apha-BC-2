reportextension 50150 "VAT Statement Ext" extends "VAT Statement"
{
    RDLCLayout = './src/reportlayout/VATReturn.rdl';
    dataset
    {
        modify("VAT Statement Line")
        {
            trigger OnAfterAfterGetRecord()
            begin
                Clear(VATAmountforBase);
                // if "VAT Statement Line".Type = "VAT Statement Line".Type::"VAT Entry Totaling" then begin
                if "VAT Statement Line"."Show VAT" then
                    VATAmountforBase := (TotalAmount * 5) / 100;
                //end;
            end;
        }
        add("VAT Statement Line")
        {
            column(VATAmountforBase; VATAmountforBase)
            {
            }
        }
    }
    trigger OnPreReport()
    begin
        UpdateVATEntries.UseRequestPage(false);
        UpdateVATEntries.Run();
    end;

    var
        VATAmountforBase: Decimal;
        UpdateVATEntries: Report "Update VATEntries City";
}