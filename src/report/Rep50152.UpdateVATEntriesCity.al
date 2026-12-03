report 50152 "Update VATEntries City"
{
    ProcessingOnly = true;
    Permissions = TableData "VAT Entry" = RIMD;
    dataset
    {
        dataitem("VAT Entry"; "VAT Entry")
        {
            trigger OnPreDataItem()
            begin
                SetFilter(City, '=%1', '');
            end;

            trigger OnAfterGetRecord()
            begin
                if "VAT Entry".Type = "VAT Entry".Type::Sale then begin
                    SalInv.Reset();
                    SalInv.SetRange("No.", "VAT Entry"."Document No.");
                    if SalInv.FindFirst() then begin
                        "VAT Entry".City := SalInv."Bill-to City";
                        "VAT Entry".Modify();
                    end else begin
                        "VAT Entry".City := 'Abu Dhabi';
                        "VAT Entry".Modify();
                    end;
                end else begin
                    if "VAT Entry".Type = "VAT Entry".Type::Purchase then begin
                        PurInv.Reset();
                        PurInv.SetRange("No.", "VAT Entry"."Document No.");
                        if PurInv.FindFirst() then begin
                            "VAT Entry".City := PurInv."Pay-to City";
                            "VAT Entry".Modify();
                        end else begin
                            "VAT Entry".City := 'Abu Dhabi';
                            "VAT Entry".Modify();
                        end;
                    end
                end;
            end;
        }
    }

    var
        SalInv: Record "Sales Invoice Header";
        PurInv: Record "Purch. Inv. Header";
}