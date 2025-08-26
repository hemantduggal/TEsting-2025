report 50054 "Approved Invoice Report"
{

    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\approvedinvoice.rdl';


    dataset
    {
        dataitem("Vendor Ledger Entry"; "Vendor Ledger Entry")
        {
            // RequestFilterFields = "Document No.";
            DataItemTableView = where("Document Type" = filter("Invoice"));
            column(OrderNo; OrderNo)
            {

            }
            column(b; b)
            { }

            column(FromDate; FromDate)
            {

            }
            column(prep; prepaymentdocno)
            {

            }
            column(preamount; preamount) { }
            column(preamount1; preamount1) { }
            column(comppic; CompanyInfo.Picture)
            {

            }
            column(ToDate; ToDate)
            {

            }
            column(preprem; preprem)
            {

            }
            column(typ; vend."Vendor Type")
            {

            }
            column(CompanyName; CompanyInfo.Name)
            {

            }

            column(vendname; vendname)
            {

            }
            column(Amount_Including_VAT; Amount_Including_VAT)
            {

            }

            column(currency; "currency code")
            {

            }

            column(Posting_Date; "Posting Date")
            {

            }
            column(Due_Date; "Due Date")
            {

            }
            column(Remaining_Amount; remamt)
            {

            }

            column(Document_Type; Document_Type)
            {

            }
            column(Document_No_; "Document No.")
            {

            }
            column(paid2; ABS(paid2))
            {

            }

            column(wht2; wht2)
            { }
            column(vat2; vat2)
            {

            }
            // dataitem("Purch. Inv. Line"; "Purch. Inv. Line")
            // {
            //     DataItemLink = "document no." = field("No.");

            // column(Amount_Including_VAT; "Amount Including VAT")
            // {

            // }
            column(PaidAmount; paidamt)
            {

            }
            column(dueamount; dueamount)
            { }
            column(WHT_Amount; wht)
            {
            }
            column(Total_WHT; wht + wht2)
            { }
            column(VAT_Base_Amount; VAT_Base_Amount)
            { }
            column(paidunpaid; paidunpaid)
            {

            }
            trigger OnAfterGetRecord()
            var
                wht1: Record "WHT Entry";
                PPI: Record "Purch. Inv. Header";
            // ppL: record
            begin
                // b := false;


                Clear(OrderNo);
                clear(preamount);
                Clear(prep);
                // clear(preamount);
                clear(preamount1);
                Clear(prepaymentdocno);
                preprem := 0;
                paid2 := 0;
                wht2 := 0;
                vat2 := 0;
                PPI.Reset();
                PPI.SetRange("No.", "Vendor Ledger Entry"."Document No.");
                if PPI.FindFirst() then begin
                    if ppi."No. Series" = PurchasesPayablesSetup1."Posted Prepmt. Inv. Nos." then
                        b := 1
                    else
                        b := 0;
                    if PPI."Prepayment Order No." <> '' then begin
                        OrderNo := PPI."Prepayment Order No.";
                        if OrderNo <> '' then begin
                            PurchasesPayablesSetup1.get();

                            // if PPI."No." = 'PPPI/23-24/000031' then
                            //     Message('b..%1', b);
                            PURCHINVH.Reset();
                            PURCHINVH.SetFilter("Order no.", OrderNo);
                            if PURCHINVH.FindFirst() then begin
                                prepaymentdocno := PURCHINVH."No.";
                                // Message(prepaymentdocno);
                                PURCHINVH.CalcFields("Amount Including VAT", "Remaining Amount");
                                preamount := PURCHINVH."Amount Including VAT";
                                vle.Reset();
                                vle.SetRange("Document No.", prepaymentdocno);
                                if vle.FindFirst() then begin
                                    vle.CalcFields("Remaining Amt. (LCY)", "Remaining Amount", "Original Amount", "Original Amt. (LCY)");

                                    if vle."Currency Code" = 'UGX' then begin
                                        preprem := vle."Remaining Amt. (LCY)";
                                        paid2 := vle."Original Amt. (LCY)" - vle."Remaining Amt. (LCY)";
                                    end

                                    else begin
                                        preprem := vle."Remaining Amount";
                                        paid2 := vle."Original Amount" - vle."Remaining Amount";
                                    end;
                                    wht1.Reset();
                                    wht1.SetRange("Document No.", vle."Document No.");
                                    wht1.SetRange("Posting Date", vle."Posting Date");
                                    if wht1.FindFirst() then
                                        repeat
                                            wht2 += wht1.Amount;
                                        until wht1.Next() = 0;

                                    // Message('wht2..%1', wht2);

                                    vat.Reset();
                                    vat.SetRange("Document No.", vle."Document No.");
                                    vat.SetRange("Posting Date", vle."Posting Date");
                                    if vat.FindFirst() then
                                        repeat
                                            // Message('VAT_Base_Amount.%1', vat.Amount);
                                            vat2 += vat.Amount;
                                        until vat.Next() = 0;

                                end;

                            end;
                        end;


                    end
                    else begin
                        OrderNo := ppi."Order No.";


                        Clear(wht2);

                    end;
                end;

                Clear(wht);
                wht1.Reset();
                wht1.SetRange("Document No.", "Vendor Ledger Entry"."Document No.");
                if wht1.FindFirst() then
                    repeat
                        // if "Vendor Ledger Entry"."Document No." = 'PPPI/23-24/000031' then
                        //     Message('wht...%1', wht1.Amount);
                        wht += wht1.Amount;
                    until wht1.Next() = 0;

                // if "Document No." = 'PPPI/23-24/000031' then
                // Message('wht..%1', wht);



                PURCHINVH.Reset();
                PURCHINVH.SetRange("No.", "Vendor Ledger Entry"."Document No.");
                if PURCHINVH.FindFirst() then begin
                    prep := PURCHINVH."Prepayment Order No.";
                    // if prep <> '' then begin
                    //     PURCHINVH.Reset();
                    //     PURCHINVH.SetFilter("Order no.", prep);
                    //     if PURCHINVH.FindFirst() then begin
                    //         prepaymentdocno := PURCHINVH."No.";
                    //         Message(prepaymentdocno);
                    //         PURCHINVH.CalcFields("Amount Including VAT", "Remaining Amount");
                    //         preamount := PURCHINVH."Amount Including VAT";
                    //         vle.Reset();
                    //         vle.SetRange("Document No.", prepaymentdocno);
                    //         if vle.FindFirst() then begin
                    //             vle.CalcFields("Remaining Amt. (LCY)", "Remaining Amount", "Original Amount", "Original Amt. (LCY)");

                    //             if vle."Currency Code" = 'UGX' then begin
                    //                 preprem := vle."Remaining Amt. (LCY)";
                    //                 paid2 := vle."Original Amt. (LCY)" - vle."Remaining Amt. (LCY)";
                    //             end

                    //             else begin
                    //                 preprem := vle."Remaining Amount";
                    //                 paid2 := vle."Original Amount" - vle."Remaining Amount";
                    //             end;
                    //             wht1.Reset();
                    //             wht1.SetRange("Document No.", vle."Document No.");
                    //             wht1.SetRange("Posting Date", vle."Posting Date");
                    //             if wht1.FindFirst() then
                    //                 repeat
                    //                     wht2 := wht1.Amount;
                    //                 until wht1.Next() = 0;

                    //             vat.Reset();
                    //             vat.SetRange("Document No.", vle."Document No.");
                    //             vat.SetRange("Posting Date", vle."Posting Date");
                    //             if vat.FindFirst() then
                    //                 repeat
                    //                     // Message('VAT_Base_Amount.%1', vat.Amount);
                    //                     vat2 += vat.Amount;
                    //                 until vat.Next() = 0;
                    //         end;

                    //     end;
                    // end;
                end;







                //////////////////////////






                "Vendor Ledger Entry".CalcFields("Remaining Amount", "Remaining Amt. (LCY)");
                Clear(remamt);
                if "Vendor Ledger Entry"."Currency Code" = 'UGX' then
                    remamt := "Vendor Ledger Entry"."Remaining Amt. (LCY)"
                else
                    remamt := "Vendor Ledger Entry"."Remaining Amount";


                Clear(dueamount);
                Clear(paidunpaid);
                Clear(paidamt);

                vle.Reset();
                vle.SetRange("Document No.", "Vendor Ledger Entry"."Document No.");
                if vle.FindFirst() then begin
                    vle.CalcFields("WHT Amount (LCY)");
                    if vle."Currency Code" = 'UGX' then begin
                        vle.CalcFields("Original Amt. (LCY)", "Remaining Amt. (LCY)");
                        paidamt := vle."Original Amt. (LCY)" - vle."Remaining Amt. (LCY)";
                    end
                    else begin
                        vle.CalcFields("Original Amount", "Remaining Amount");
                        paidamt := vle."Original Amount" - vle."Remaining Amount";

                    end;

                end;
                if ToDate > "Vendor Ledger Entry"."Due Date" then
                    if "Currency Code" = 'UGX' then begin
                        "Vendor Ledger Entry".CalcFields("Remaining Amt. (LCY)");
                        dueamount := "Vendor Ledger Entry"."Remaining Amt. (LCY)"
                    end
                    else begin
                        "Vendor Ledger Entry".CalcFields("Remaining Amount");
                        dueamount := "Vendor Ledger Entry"."Remaining Amount";
                    end;


                if "Vendor Ledger Entry"."Remaining Amt. (LCY)" = 0 then
                    paidunpaid := 'PAID'
                else
                    paidunpaid := 'UNPAID';
                Clear(VAT_Base_Amount);

                vat.Reset();
                vat.SetRange("Document No.", "Vendor Ledger Entry"."Document No.");
                vat.SetRange("Posting Date", "Vendor Ledger Entry"."Posting Date");
                if vat.FindFirst() then
                    repeat
                        // Message('VAT_Base_Amount.%1', vat.Amount);
                        VAT_Base_Amount += vat.Amount;

                    until vat.Next() = 0;
                Clear(Amount_Including_VAT);
                PURCHINV.Reset();
                PURCHINV.SetRange("Document No.", "Vendor Ledger Entry"."Document No.");
                // PURCHINV.SetRange("Prepayment Invoice", true);
                if PURCHINV.FindFirst() then begin
                    repeat
                        // Message('amount inc vat.%1', PURCHINV."Amount Including VAT");
                        Amount_Including_VAT += PURCHINV."Amount Including VAT";
                    until PURCHINV.Next() = 0;
                end;
                // PURCHINVh.Reset();
                Clear(Document_Type);
                Clear(vendname);
                vend.Reset();
                if vend.get("Vendor Ledger Entry"."Vendor No.") then begin
                    // Document_Type := vend."Vendor Type";
                    vendname := vend.Name;
                end;





            end;




            trigger OnPreDataItem()
            begin
                "Vendor Ledger Entry".SetRange("Posting Date", FromDate, ToDate);
            end;

        }



    }
    requestpage
    {
        SaveValues = true;

        layout
        {

            area(content)
            {

                field(startdate; FromDate)
                {
                    Caption = 'Start Date';
                    ApplicationArea = all;
                }
                field(Enddate; ToDate)
                {
                    Caption = 'End Date';
                    ApplicationArea = all;
                }
            }
        }
    }

    trigger OnPreReport()
    var

    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);



    end;

    var
        CompanyInfo: Record "Company Information";
        FromDate: Date;
        ToDate: Date;
        vend: record Vendor;
        vendname: text;
        currency: Code[20];
        dueamount: Decimal;
        vat: record "VAT Entry";
        paidunpaid: code[20];
        VAT_Base_Amount: Decimal;
        PURCHINV: RECORD "Purch. Inv. line";
        PURCHINVH: RECORD "Purch. Inv. header";
        prep: code[20];
        preamount: Decimal;
        preamount1: Decimal;
        Amount_Including_VAT: Decimal;
        Document_Type: code[20];
        paidamt: Decimal;
        vle: record "Vendor Ledger Entry";
        wht: Decimal;
        prepaymentdocno: code[20];
        preprem: decimal;
        paid2: decimal;
        wht2: decimal;
        vat2: decimal;
        remamt: Decimal;
        prep2: code[20];
        OrderNo: code[20];
        PurchasesPayablesSetup1: record "Purchases & Payables Setup";
        b: Integer;
    // preprem: decimal;

}