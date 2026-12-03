report 50151 "VAT Summary"
{
    Caption = 'VAT Summary';
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportlayout/VATSummary.rdl';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem(VATBPG1; "VAT Business Posting Group")
        {
            column(VATBPGCode; Code)
            {

            }
            dataitem(SalesLine; "Sales Invoice Line")
            {
                column(VATCode_Sal; "VAT Bus. Posting Group")
                {

                }
                column(TotalDocAmount_Sal; "Amount Including VAT" * CurrFactor)
                {

                }
                column(NetAmount_Sal; Amount * CurrFactor)
                {

                }
                column(VATAmount_Sal; ("Amount Including VAT" - Amount + ReverseVATAmt) * CurrFactor)
                {

                }
                column(OutputVAT; VATBusPosGr.Description)
                {

                }
                trigger OnAfterGetRecord()
                var
                    HdrRec: Record "Sales Invoice Header";

                begin
                    Clear(ReverseVATAmt);
                    HdrRec.Reset();
                    HdrRec.SetRange("No.", SalesLine."Document No.");
                    if HdrRec.FindFirst() then begin
                        if HdrRec."Currency Factor" <> 0 then
                            CurrFactor := HdrRec."Currency Factor"
                        else
                            CurrFactor := 1;
                    end;
                    VATBusPosGr.Reset();
                    if VATBusPosGr.Get(SalesLine."VAT Bus. Posting Group") then;
                    if SalesLine."VAT Calculation Type" = SalesLine."VAT Calculation Type"::"Reverse Charge VAT" then
                        ReverseVATAmt := (SalesLine.Amount * 5) / 100;
                end;

                trigger OnPreDataItem()
                begin
                    SalesLine.SetRange("Posting Date", FromDate, ToDate);
                    SalesLine.SetRange("VAT Bus. Posting Group", VATBPG1.Code);
                end;
            }
            dataitem(SalCrMemoLine; "Sales Cr.Memo Line")
            {
                column(VATCode_Sal_Cr; "VAT Bus. Posting Group")
                {

                }
                column(TotalDocAmount_Sal_Cr; "Amount Including VAT" * CurrFactor * -1)
                {

                }
                column(NetAmount_Sal_Cr; Amount * CurrFactor * -1)
                {

                }
                column(VATAmount_Sal_Cr; ("Amount Including VAT" - Amount + ReverseVATAmt) * CurrFactor * -1)
                {

                }
                column(OutputVAT_Cr; VATBusPosGr.Description)
                {

                }
                trigger OnPreDataItem()
                begin
                    SalCrMemoLine.SetRange("Posting Date", FromDate, ToDate);
                    SalCrMemoLine.SetRange("VAT Bus. Posting Group", VATBPG1.Code);
                end;

                trigger OnAfterGetRecord()
                var
                    HdrRec: Record "Sales Cr.Memo Header";

                begin
                    Clear(ReverseVATAmt);
                    HdrRec.Reset();
                    HdrRec.SetRange("No.", SalCrMemoLine."Document No.");
                    if HdrRec.FindFirst() then begin
                        if HdrRec."Currency Factor" <> 0 then
                            CurrFactor := HdrRec."Currency Factor"
                        else
                            CurrFactor := 1;
                    end;
                    VATBusPosGr.Reset();
                    if VATBusPosGr.Get(SalCrMemoLine."VAT Bus. Posting Group") then;
                    if SalCrMemoLine."VAT Calculation Type" = SalCrMemoLine."VAT Calculation Type"::"Reverse Charge VAT" then
                        ReverseVATAmt := (SalCrMemoLine.Amount * 5) / 100;
                end;
            }
        }
        dataitem(VATBPG2; "VAT Business Posting Group")
        {
            column(VATBPGCode2; Code)
            {

            }
            column(InputVAT; Description)
            {

            }
            dataitem(PurchaseLine; "Purch. Inv. Line")
            {
                column(VATCode_Pur; "VAT Bus. Posting Group")
                {

                }
                column(TotalDocAmount_Pur; "Amount Including VAT" * CurrFactor)
                {

                }
                column(NetAmount_Pur; Amount * CurrFactor)
                {

                }
                column(VATAmount_Pur; ("Amount Including VAT" - Amount + ReverseVATAmt) * CurrFactor)
                {

                }
                column(InputVAT2; VATBusPosGr.Description)
                {

                }
                trigger OnAfterGetRecord()
                var
                    HdrRec: Record "Purch. Inv. Header";
                begin
                    Clear(ReverseVATAmt);
                    HdrRec.Reset();
                    HdrRec.SetRange("No.", PurchaseLine."Document No.");
                    if HdrRec.FindFirst() then begin
                        if HdrRec."Currency Factor" <> 0 then
                            CurrFactor := HdrRec."Currency Factor"
                        else
                            CurrFactor := 1;
                    end;
                    VATBusPosGr.Reset();
                    if VATBusPosGr.Get(PurchaseLine."VAT Bus. Posting Group") then;
                    if PurchaseLine."VAT Calculation Type" = PurchaseLine."VAT Calculation Type"::"Reverse Charge VAT" then
                        ReverseVATAmt := (PurchaseLine.Amount * 5) / 100;
                end;

                trigger OnPreDataItem()
                begin
                    PurchaseLine.SetRange("Posting Date", FromDate, ToDate);
                    PurchaseLine.SetRange("VAT Bus. Posting Group", VATBPG2.Code);
                end;
            }
            dataitem(PurCrMemoLine; "Purch. Cr. Memo Line")
            {
                column(VATCode_Pur_Cr; PurCrMemoLine."VAT Bus. Posting Group")
                {

                }
                column(TotalDocAmount_Pur_Cr; PurCrMemoLine."Amount Including VAT" * CurrFactor * -1)
                {

                }
                column(NetAmount_Pur_Cr; Amount * CurrFactor * -1)
                {

                }
                column(VATAmount_Pur_Cr; ("Amount Including VAT" - Amount + ReverseVATAmt) * CurrFactor * -1)
                {

                }
                column(InputVAT_Cr; VATBusPosGr.Description)
                {

                }
                trigger OnAfterGetRecord()
                var
                    HdrRec: Record "Purch. Cr. Memo Hdr.";
                begin
                    Clear(ReverseVATAmt);
                    HdrRec.Reset();
                    HdrRec.SetRange("No.", PurCrMemoLine."Document No.");
                    if HdrRec.FindFirst() then begin
                        if HdrRec."Currency Factor" <> 0 then
                            CurrFactor := HdrRec."Currency Factor"
                        else
                            CurrFactor := 1;
                    end;
                    VATBusPosGr.Reset();
                    if VATBusPosGr.Get(PurCrMemoLine."VAT Bus. Posting Group") then;
                    if PurCrMemoLine."VAT Calculation Type" = PurCrMemoLine."VAT Calculation Type"::"Reverse Charge VAT" then
                        ReverseVATAmt := (PurCrMemoLine.Amount * 5) / 100;
                end;

                trigger OnPreDataItem()
                begin
                    PurCrMemoLine.SetRange("Posting Date", FromDate, ToDate);
                    PurCrMemoLine.SetRange("VAT Bus. Posting Group", VATBPG2.Code);
                end;
            }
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
    procedure SetDates(StartDate: Date; EndDate: Date)
    begin
        FromDate := StartDate;
        ToDate := EndDate;
    end;

    var
        CurrFactor: Decimal;
        FromDate: Date;
        ToDate: Date;
        VATBusPosGr: Record "VAT Business Posting Group";
        ReverseVATAmt: Decimal;
}