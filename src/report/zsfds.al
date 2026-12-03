report 50154 "Export Statement Entries2"
{
    Caption = 'VAT Entries Report';
    UsageCategory = Administration;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(GLEntry; "G/L Entry")
        {
            DataItemTableView = sorting("Posting Date") where("Posting Date" = filter(<> 0D));
            trigger OnPreDataItem()
            begin
                GLEntry.SetRange("Posting Date", FromDate, ToDate);
                GLEntry.SetFilter("VAT Amount", '<>%1', 0);
                CreateExcelHeader();
            end;

            trigger OnAfterGetRecord()
            begin
                Clear(RegisterNo);
                Clear(SourceAddress);
                Clear(SourceCity);
                Clear(SourceName);
                Clear(SourceTRN);

                GLEntryRec.Reset();
                GLEntryRec.SetCurrentKey("Entry No.");
                GLEntryRec.SetRange("Document No.", GLEntry."Document No.");
                GLEntryRec.SetAscending("Entry No.", true);
                if GLEntryRec.FindFirst() then begin
                    GLRegRec.SetRange("From Entry No.", GLEntryRec."Entry No.");
                    if GLRegRec.FindFirst() then
                        RegisterNo := GLRegRec."No.";
                end;
                case
                    GLEntry."Bal. Account Type" of

                    GLEntry."Bal. Account Type"::Customer:
                        begin
                            CustRec.Get(GLEntry."Bal. Account No.");
                            CountryRegCode := CustRec."Country/Region Code";
                            SourceAddress := CustRec.Address + '' + CustRec."Address 2";
                            SourceTRN := CustRec."VAT Registration No.";
                            SourceName := CustRec.Name;
                        end;
                    GLEntry."Bal. Account Type"::Vendor:
                        begin
                            VendRec.Get(GLEntry."Bal. Account No.");
                            CountryRegCode := VendRec."Country/Region Code";
                            SourceAddress := VendRec.Address + '' + VendRec."Address 2";
                            SourceTRN := VendRec."VAT Registration No.";
                            SourceName := VendRec.Name;
                        end;
                    GLEntry."Bal. Account Type"::"G/L Account":
                        begin

                        end;
                    GLEntry."Bal. Account Type"::"Bank Account":
                        begin

                        end
                end;

                CountryRegRec.Reset();
                if CountryRegRec.Get(CountryRegCode) then;

                Clear(GLAccName);
                GLAcctRec.Reset();
                if GLAcctRec.Get(GLEntry."G/L Account No.") then
                    GLAccName := GLAcctRec.Name;

                VATBusGroup.Reset();
                if VATBusGroup.Get(GLEntry."VAT Bus. Posting Group") then;
                CreateExcelBody();
            end;
        }


    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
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
    trigger OnInitReport()
    begin
        ExcelBuffer.DeleteAll();
    end;

    trigger OnPostReport()
    begin
        CreatExcelBook();
    end;

    local procedure CreateExcelHeader()
    var
    begin
        ExcelBuffer.AddColumn('Source Document', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry.FieldCaption("Posting Date"), false, '', true, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn('VAT Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(GLEntry.FieldCaption("Document No."), false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('GL Register No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Entry No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('External Document Remarks', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Document Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Vendor Name / Customer Name', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Vendor/Customer ID', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry.FieldCaption(Description), false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry.FieldCaption("G/L Account No."), false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('GL Account Name', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('DocCur', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('DocAmt', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn('AED Net', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn('AED Input VAT', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn('AED Total Amount', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn('VAT Code', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('VAT Description', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('RemarksOnVATCodeUsed', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('TRN', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Country', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Emirates/City', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Business Address', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
    end;



    local procedure CreateExcelBody()
    begin
        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn(GLEntry."Document Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(GLEntry."VAT Reporting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(GLEntry."Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(RegisterNo, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry."Entry No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry."External Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry."Document Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(SourceName, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry."Source No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry."G/L Account No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLAccName, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry.GetCurrencyCode(), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntry.Amount + GLEntry."VAT Amount", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn((GLEntry.Amount), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(GLEntry."VAT Amount", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn((GLEntry.Amount + GLEntry."VAT Amount"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(GLEntry."VAT Bus. Posting Group", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(VATBusGroup.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SourceTRN, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CountryRegRec.Name, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SourceCity, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SourceAddress, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
    end;

    local procedure CreatExcelBook();
    begin
        ExcelBuffer.CreateNewBook('Statement');
        ExcelBuffer.WriteSheet('VAT Statement', CompanyName, UserId);
        ExcelBuffer.CloseBook();
        ExcelBuffer.SetFriendlyFilename(StrSubstNo(FileName, FORMAT(StartDate, 10, '<Year4><Month,2><Day,2>'), FORMAT(EndDate, 10, '<Year4><Month,2><Day,2>')));
        ExcelBuffer.OpenExcel();
    end;

    procedure SetDates(StartD: Date; EndD: Date)
    begin
        StartDate := StartD;
        EndDate := EndD;
    end;

    var
        ExcelBuffer: Record "Excel Buffer" temporary;
        FileName: Label 'VAT Entries %1 -%2';
        StartDate: Date;
        EndDate: Date;
        RegisterNo: Integer;
        GLRegRec: Record "G/L Register";
        SourceName: Text[100];
        SourceTRN: Text[100];
        SourceCity: Text[100];
        SourceAddress: Text[250];
        VendorID: Code[20];
        VATReportingDate: Date;
        GLEntryRec: Record "G/L Entry";
        GLAcctRec: Record "G/L Account";
        VATBusGroup: Record "VAT Business Posting Group";
        CountryRegRec: Record "Country/Region";
        CustRec: Record Customer;
        VendRec: Record Vendor;
        CurrFactor: Decimal;
        FromDate: Date;
        ToDate: Date;
        RevVATAmt: Decimal;
        GLAccName: Text[100];
        CountryRegCode: Code[20];
}