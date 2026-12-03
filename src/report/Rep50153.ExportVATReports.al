report 50153 "Export VAT Reports"
{
    Caption = 'VAT Reports';
    ProcessingOnly = true;
    dataset
    {

    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group("Date Filters")
                {
                    field("From Date"; FromDate)
                    {
                        ApplicationArea = All;

                    }
                    field("To Date"; ToDate)
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }
    }
    trigger OnPostReport()
    var
    begin
        VATSum.UseRequestPage(false);
        VATSum.SetDates(FromDate, ToDate);
        VATSum.SaveAs('', ReportFormat::Pdf, OS);

    end;

    var
        FromDate: Date;
        ToDate: Date;
        VATSum: Report "VAT Summary";
        VatStat: Report "VAT Statement";
        VATEntries: Report "Export Statement Entries";
        OS: OutStream;
        RR: RecordRef;

}