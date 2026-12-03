report 50150 "Export Statement Entries"
{
    //Caption = 'VAT Entries Report';
    // UsageCategory = Administration;
    // ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(SalesLine; "Sales Invoice Line")
        {
            DataItemTableView = sorting("Posting Date") where("Posting Date" = filter(<> 0D));
            trigger OnPreDataItem()
            begin
                SalesLine.SetRange("Posting Date", FromDate, ToDate);
                // GLE.SetAutoCalcFields("Original Amount", Amount, "Amount (LCY)", "Original Amount", "Remaining Amount", "Remaining Amt. (LCY)");
                CreateExcelHeader();
            end;

            trigger OnAfterGetRecord()
            begin
                Clear(RegisterNo);
                Clear(RevVATAmt);
                GLEntryRec.Reset();
                GLEntryRec.SetCurrentKey("Entry No.");
                GLEntryRec.SetRange("Document No.", SalesLine."Document No.");
                GLEntryRec.SetAscending("Entry No.", true);
                if GLEntryRec.FindFirst() then begin
                    GLRegRec.SetRange("From Entry No.", GLEntryRec."Entry No.");
                    if GLRegRec.FindFirst() then
                        RegisterNo := GLRegRec."No.";
                end;

                HdrRec.Reset();
                HdrRec.SetRange("No.", SalesLine."Document No.");
                if HdrRec.FindFirst() then begin
                    CountryRegRec.Reset();
                    if CountryRegRec.Get(HdrRec."Sell-to Country/Region Code") then;
                    if HdrRec."Currency Factor" <> 0 then
                        CurrFactor := HdrRec."Currency Factor"
                    else
                        CurrFactor := 1;
                end;
                Clear(GLAccName);
                GLAcctRec.Reset();
                if GLAcctRec.Get(SalesLine."No.") then
                    GLAccName := GLAcctRec.Name;

                VATBusGroup.Reset();
                if VATBusGroup.Get(SalesLine."VAT Bus. Posting Group") then;
                if SalesLine."VAT Calculation Type" = SalesLine."VAT Calculation Type"::"Reverse Charge VAT" then
                    RevVATAmt := (SalesLine.Amount * 5) / 100;
                CreateExcelBody();
            end;
        }

        dataitem(CrSalesLine; "Sales Cr.Memo Line")
        {
            DataItemTableView = sorting("Posting Date") where("Posting Date" = filter(<> 0D));
            trigger OnPreDataItem()
            begin
                CrSalesLine.SetRange("Posting Date", FromDate, ToDate);
                // GLE.SetAutoCalcFields("Original Amount", Amount, "Amount (LCY)", "Original Amount", "Remaining Amount", "Remaining Amt. (LCY)");
            end;

            trigger OnAfterGetRecord()
            begin
                Clear(RegisterNo);
                Clear(RevVATAmt);
                GLEntryRec.Reset();
                GLEntryRec.SetCurrentKey("Entry No.");
                GLEntryRec.SetRange("Document No.", CrSalesLine."Document No.");
                GLEntryRec.SetAscending("Entry No.", true);
                if GLEntryRec.FindFirst() then begin
                    GLRegRec.SetRange("From Entry No.", GLEntryRec."Entry No.");
                    if GLRegRec.FindFirst() then
                        RegisterNo := GLRegRec."No.";
                end;

                HdrRec3.Reset();
                HdrRec3.SetRange("No.", CrSalesLine."Document No.");
                if HdrRec3.FindFirst() then begin
                    CountryRegRec.Reset();
                    if CountryRegRec.Get(HdrRec3."Sell-to Country/Region Code") then;
                    if HdrRec3."Currency Factor" <> 0 then
                        CurrFactor := HdrRec3."Currency Factor"
                    else
                        CurrFactor := 1;
                end;
                Clear(GLAccName);
                GLAcctRec.Reset();
                if GLAcctRec.Get(CrSalesLine."No.") then
                    GLAccName := GLAcctRec.Name;

                VATBusGroup.Reset();
                if VATBusGroup.Get(CrSalesLine."VAT Bus. Posting Group") then;
                if CrSalesLine."VAT Calculation Type" = CrSalesLine."VAT Calculation Type"::"Reverse Charge VAT" then
                    RevVATAmt := (CrSalesLine.Amount * 5) / 100;
                CreateExcelBody3();
            end;
        }
        dataitem(PurchaseLine; "Purch. Inv. Line")
        {
            DataItemTableView = sorting("Posting Date") where("Posting Date" = filter(<> 0D));

            trigger OnPreDataItem()
            begin
                PurchaseLine.SetRange("Posting Date", FromDate, ToDate);
            end;

            trigger OnAfterGetRecord()
            begin
                Clear(RegisterNo);
                Clear(RevVATAmt);
                GLEntryRec.Reset();
                GLEntryRec.SetCurrentKey("Entry No.");
                GLEntryRec.SetRange("Document No.", PurchaseLine."Document No.");
                GLEntryRec.SetAscending("Entry No.", true);
                if GLEntryRec.FindFirst() then begin
                    GLRegRec.SetRange("From Entry No.", GLEntryRec."Entry No.");
                    if GLRegRec.FindFirst() then
                        RegisterNo := GLRegRec."No.";
                end;

                HdrRec2.Reset();
                HdrRec2.SetRange("No.", PurchaseLine."Document No.");
                if HdrRec2.FindFirst() then begin
                    CountryRegRec.Reset();
                    if CountryRegRec.Get(HdrRec2."Pay-to Country/Region Code") then;
                    if HdrRec2."Currency Factor" <> 0 then
                        CurrFactor := HdrRec2."Currency Factor"
                    else
                        CurrFactor := 1;
                end;
                Clear(GLAccName);
                GLAcctRec.Reset();
                if GLAcctRec.Get(PurchaseLine."No.") then
                    GLAccName := GLAcctRec.Name;

                VATBusGroup.Reset();
                if VATBusGroup.Get(PurchaseLine."VAT Bus. Posting Group") then;
                if PurchaseLine."VAT Calculation Type" = PurchaseLine."VAT Calculation Type"::"Reverse Charge VAT" then
                    RevVATAmt := (PurchaseLine.Amount * 5) / 100;
                CreateExcelBody2();
            end;
        }

        dataitem(CrPurchaseLine; "Purch. Cr. Memo Line")
        {
            DataItemTableView = sorting("Posting Date") where("Posting Date" = filter(<> 0D));

            trigger OnPreDataItem()
            begin
                CrPurchaseLine.SetRange("Posting Date", FromDate, ToDate);
            end;

            trigger OnAfterGetRecord()
            begin
                Clear(RegisterNo);
                Clear(RevVATAmt);
                GLEntryRec.Reset();
                GLEntryRec.SetCurrentKey("Entry No.");
                GLEntryRec.SetRange("Document No.", CrPurchaseLine."Document No.");
                GLEntryRec.SetAscending("Entry No.", true);
                if GLEntryRec.FindFirst() then begin
                    GLRegRec.SetRange("From Entry No.", GLEntryRec."Entry No.");
                    if GLRegRec.FindFirst() then
                        RegisterNo := GLRegRec."No.";
                end;

                HdrRec4.Reset();
                HdrRec4.SetRange("No.", CrPurchaseLine."Document No.");
                if HdrRec4.FindFirst() then begin
                    CountryRegRec.Reset();
                    if CountryRegRec.Get(HdrRec4."Pay-to Country/Region Code") then;
                    if HdrRec4."Currency Factor" <> 0 then
                        CurrFactor := HdrRec4."Currency Factor"
                    else
                        CurrFactor := 1;
                end;
                Clear(GLAccName);
                GLAcctRec.Reset();
                if GLAcctRec.Get(CrPurchaseLine."No.") then
                    GLAccName := GLAcctRec.Name;

                VATBusGroup.Reset();
                if VATBusGroup.Get(CrPurchaseLine."VAT Bus. Posting Group") then;
                if CrPurchaseLine."VAT Calculation Type" = CrPurchaseLine."VAT Calculation Type"::"Reverse Charge VAT" then
                    RevVATAmt := (CrPurchaseLine.Amount * 5) / 100;
                CreateExcelBody4();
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
        ExcelBuffer.AddColumn(SalesLine.FieldCaption("Posting Date"), false, '', true, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn('VAT Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(SalesLine.FieldCaption("Document No."), false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('GL Register No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Entry No', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('External Document Remarks', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Document Date', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Vendor Name / Customer Name', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Vendor/Customer ID', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SalesLine.FieldCaption(Description), false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SalesLine.FieldCaption("No."), false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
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
        ExcelBuffer.AddColumn('Sales Invoice', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SalesLine."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(HdrRec."VAT Reporting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(SalesLine."Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(RegisterNo, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntryRec."Entry No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec."External Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec."Document Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(HdrRec."Sell-to Customer Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec."Sell-to Customer No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SalesLine.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SalesLine."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLAccName, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec."Currency Code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SalesLine."Amount Including VAT", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn((SalesLine.Amount / CurrFactor), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(((SalesLine."Amount Including VAT" - SalesLine.Amount + RevVATAmt) / CurrFactor), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn((SalesLine."Amount Including VAT" / CurrFactor), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(SalesLine."VAT Bus. Posting Group", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(VATBusGroup.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SalesLine.RemarksOnVATUsed, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec."VAT Registration No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CountryRegRec.Name, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec."Sell-to City", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn((HdrRec."Sell-to Address" + HdrRec."Sell-to Address 2"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
    end;

    local procedure CreateExcelBody3()
    begin
        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn('Sales Credit Note', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CrSalesLine."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(HdrRec."VAT Reporting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(CrSalesLine."Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(RegisterNo, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntryRec."Entry No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec3."External Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec3."Document Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(HdrRec3."Sell-to Customer Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec3."Sell-to Customer No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CrSalesLine.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CrSalesLine."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLAccName, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec3."Currency Code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CrSalesLine."Amount Including VAT" * -1, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn((CrSalesLine.Amount / CurrFactor) * -1, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(((CrSalesLine."Amount Including VAT" - CrSalesLine.Amount + RevVATAmt) / CurrFactor) * -1, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn((CrSalesLine."Amount Including VAT" / CurrFactor) * -1, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(CrSalesLine."VAT Bus. Posting Group", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(VATBusGroup.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CrSalesLine.RemarksOnVATUsed, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec3."VAT Registration No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CountryRegRec.Name, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec3."Sell-to City", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn((HdrRec3."Sell-to Address" + HdrRec3."Sell-to Address 2"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
    end;

    local procedure CreateExcelBody2()
    begin
        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn('Purchase Invoice', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(PurchaseLine."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(HdrRec2."VAT Reporting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(PurchaseLine."Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(RegisterNo, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntryRec."Entry No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec2."Vendor Invoice No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec2."Document Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(HdrRec2."Buy-from Vendor Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec2."Buy-from Vendor No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(PurchaseLine.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(PurchaseLine."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLAccName, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec2."Currency Code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(PurchaseLine."Amount Including VAT", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn((PurchaseLine.Amount / CurrFactor), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(((PurchaseLine."Amount Including VAT" - PurchaseLine.Amount + RevVATAmt) / CurrFactor), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn((PurchaseLine."Amount Including VAT" / CurrFactor), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(PurchaseLine."VAT Bus. Posting Group", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(VATBusGroup.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(PurchaseLine.RemarksOnVATUsed, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec2."VAT Registration No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CountryRegRec.Name, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec2."Pay-to City", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn((HdrRec2."Pay-to Address" + HdrRec2."Pay-to Address 2"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
    end;

    local procedure CreateExcelBody4()
    begin
        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn('Purchase Credit Note', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CrPurchaseLine."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(HdrRec4."VAT Reporting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(CrPurchaseLine."Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(RegisterNo, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLEntryRec."Entry No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec4."Vendor Cr. Memo No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec4."Document Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(HdrRec4."Buy-from Vendor Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec4."Buy-from Vendor No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CrPurchaseLine.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CrPurchaseLine."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(GLAccName, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec4."Currency Code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CrPurchaseLine."Amount Including VAT" * -1, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn((CrPurchaseLine.Amount / CurrFactor) * -1, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(((CrPurchaseLine."Amount Including VAT" - CrPurchaseLine.Amount + RevVATAmt) / CurrFactor) * -1, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn((CrPurchaseLine."Amount Including VAT" / CurrFactor) * -1, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(CrPurchaseLine."VAT Bus. Posting Group", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(VATBusGroup.Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CrPurchaseLine.RemarksOnVATUsed, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec4."VAT Registration No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CountryRegRec.Name, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(HdrRec4."Pay-to City", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn((HdrRec4."Pay-to Address" + HdrRec4."Pay-to Address 2"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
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
        VendorID: Code[20];
        VATReportingDate: Date;
        HdrRec: Record "Sales Invoice Header";
        HdrRec2: Record "Purch. Inv. Header";
        HdrRec3: Record "Sales Cr.Memo Header";
        HdrRec4: Record "Purch. Cr. Memo Hdr.";
        GLEntryRec: Record "G/L Entry";
        GLAcctRec: Record "G/L Account";
        VATBusGroup: Record "VAT Business Posting Group";
        CountryRegRec: Record "Country/Region";
        CurrFactor: Decimal;
        FromDate: Date;
        ToDate: Date;
        RevVATAmt: Decimal;
        GLAccName: Text[100];
}