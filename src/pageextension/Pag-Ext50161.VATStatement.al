pageextension 50161 "VAT Statement" extends "VAT Statement"
{
    layout
    {
        addafter("VAT Prod. Posting Group")
        {
            field(City; Rec.City)
            {
                ApplicationArea = All;
            }
            field("Show VAT"; Rec."Show VAT")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {

        addafter(Print)
        {
            action(ExportVATReports)
            {
                ApplicationArea = All;
                Image = Export;
                trigger OnAction()
                var
                    VATStmt: Report "VAT Statement";
                    VATEnt: Report "Export Statement Entries";
                    VATSum: Report "VAT Summary";
                    VatStatmentName: Record "VAT Statement Name";
                begin
                    VatStatmentName.SetRange("Statement Template Name", Rec."Statement Template Name");
                    VatStatmentName.SetRange(Name, Rec."Statement Name");
                    if VatStatmentName.FindFirst() then begin
                        VATStmt.SetTableView(VatStatmentName);
                        VATStmt.Run();
                    end;

                    VATEnt.Run();
                    VATSum.Run();
                end;
            }
        }
        addfirst(Promoted)
        {
            actionref(Export_Prom; ExportVATReports)
            { }
        }
    }
}