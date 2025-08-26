
report 50034 "Inventory Performance Report"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'Inventory Performance Report';
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\inventoryperformance.rdl';

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            RequestFilterFields = "Item No.";
            DataItemTableView = sorting("Entry No.") order(ascending) where("Entry Type" = filter("Positive Adjmt." | "Purchase" | "Negative Adjmt."));

            column(Comp_picture; CompInfo.Picture)
            {

            }
            column(StartDate; StartDate)
            {

            }
            column(EndDate; EndDate)
            {

            }
            column(tc; tc)
            {

            }
            column(totalcostofgoodspurchased; totalcostofgoodspurchased)
            { }


            column(CompNmae; CompInfo.Name)
            {

            }
            column(CompAddress; CompInfo.Address)
            {

            }

            column(Compcity; CompInfo.City)
            {

            }

            column(Compphone; CompInfo."Phone No.")
            {

            }

            column(Location_Code; "Location Code")
            {

            }
            column(sno; sno) { }

            column(item_no; item."No.")
            {

            }
            column(Description; item.Description)
            {

            }

            column(Quantity; ABS(QTY)) { }
            column(Posting_Date; "Posting Date") { }
            column(totalgoods; totalgoods + totalgoods1)
            {

            }

            column(totalitems; totalitems)
            {

            }
            column(mostitem; mostitem)
            {

            }
            column(leastitem; leastitem)
            {

            }
            column(PQ; PQ)
            {

            }


            trigger OnPreDataItem()
            begin
                "Item Ledger Entry".SetRange("Posting Date", StartDate, EndDate);
            end;
            // end;

            trigger OnAfterGetRecord()
            var
                il: Record "Item Ledger Entry";
                ile: Record "Item Ledger Entry";
            begin
                Clear(QTY);
                Clear(tc);
                il.Reset();
                il.SetRange("Entry Type", "Item Ledger Entry"."Entry Type"::"Negative Adjmt.");
                il.SetRange("Item No.", "Item Ledger Entry"."Item No.");
                il.SetRange("Posting Date", StartDate, EndDate);
                // il.SetRange(Quantity, "Item Ledger Entry".Quantity);
                if il.FindFirst() then
                    repeat
                        // Message(' QTY %1', il.Quantity);
                        il.CalcFields("Cost Amount (Actual)", "Cost Amount (Expected)");
                        qty := il.Quantity;
                        tc += ABS("Cost Amount (Actual)" + "Cost Amount (Expected)");
                    until il.Next() = 0;


                // Message('%1', "Cost Amount (Actual)");

                sno += 1;
                //most
                int := mostrequesteditem("Item Ledger Entry"."Item No.");
                if check < int then begin
                    check := int;
                    mostitem := "Item Ledger Entry"."Item No.";

                end;//least
                if check1 > int then begin
                    check1 := int;
                    leastitem := "Item Ledger Entry"."Item No.";

                end;
                if sno = 1 then begin
                    check1 := int;
                    leastitem := "Item Ledger Entry"."Item No.";
                end;




                if item.Get(("Item Ledger Entry"."Item No.")) then;
                il.Reset();
                il.SETRANGE("Entry Type", "Entry Type"::"Positive Adjmt.");
                IF il.FindSet() THEN begin
                    il.CalcSums(Quantity);
                    totalgoods := il.Quantity;   ///total goods 
                end;
                if item.Get(("Item Ledger Entry"."Item No.")) then;
                il.Reset();
                il.SETRANGE("Entry Type", "Entry Type"::Purchase);
                IF il.FindSet() THEN begin
                    il.CalcSums(Quantity);
                    totalgoods1 := il.Quantity;   ///total goods 
                end;


                if item.Get(("Item Ledger Entry"."Item No.")) then;
                il.Reset();
                clear(totalcostofgoodsissued);
                // il.SetRange("Item No.", "Item Ledger Entry"."Item No.");
                // il.SETRANGE("Entry Type", "Entry Type"::"Negative Adjmt.");
                // IF il.FindSet() THEN begin
                //     repeat
                // CalcFields("Cost Amount (Actual)", "Cost Amount (Expected)");
                // totalcostofgoodsissued := il."Cost Amount (Actual)" + il."Cost Amount (Expected)";
                // until il.Next() = 0;
                ///total  
                // end;
                clear(totalcostofgoodspurchased);
                clear(PQ);
                // Message('ok');
                ile.Reset();
                ile.SetRange("Entry Type", "Item Ledger Entry"."Entry Type"::Purchase);
                ile.setfilter("Document Type", '%1|%2', "Item Ledger Entry"."Document Type"::"Purchase Receipt", "Item Ledger Entry"."Document Type"::"Purchase Return Shipment");
                ile.SetRange("Item No.", "Item Ledger Entry"."Item No.");
                ile.SetRange("Posting Date", StartDate, EndDate);
                IF ile.FindSet() THEN begin
                    // Message('5');
                    repeat
                        // Message('PQ..%1', ile.Quantity);
                        PQ := ABS(ile.Quantity);
                        // Message('ok');
                        ile.CalcFields("Cost Amount (Actual)", "Cost Amount (Expected)");
                        totalcostofgoodspurchased += ABS(ile."Cost Amount (Actual)" + ile."Cost Amount (Expected)");
                    until ile.Next() = 0;
                    ///total  
                end;
                // else begin
                //     clear(totalcostofgoodspurchased);
                //     il.SetRange("Item No.", "Item Ledger Entry"."Item No.");
                //     il.SETRANGE("Entry Type", "Entry Type"::"Positive Adjmt.");
                //     IF il.findfirst() THEN begin
                //         repeat
                //             // Message('ok');
                //             il.CalcFields("Cost Amount (Actual)", "Cost Amount (Expected)");
                //             totalcostofgoodspurchased += il."Cost Amount (Actual)" + il."Cost Amount (Expected)";
                //         until il.Next() = 0;
                ///total  ;



                // end;
                // end;
                il.Reset();
                // // il.SetRange("Entry No.", "Item Ledger Entry"."Entry No.");
                // il.SetRange("Item No.", "Item Ledger Entry"."Item No.");
                // il.SETRANGE("Entry Type", "Entry Type"::Purchase);
                // IF il.FindSet() THEN begin
                //     totalcostofgoodspurchased := il."Cost Amount (Actual)" + il."Cost Amount (Expected)";
                //     ///total  
                // end;


                //total items
                if item.Get(("Item Ledger Entry"."Item No.")) then;
                il.Reset();
                il.SETRANGE("Entry Type", "Entry Type"::"Negative Adjmt.");
                IF il.FindSet() THEN begin
                    il.CalcSums(Quantity);
                    totalitems := il.Quantity;

                end;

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
                    field(StartDate; StartDate)
                    {
                        ApplicationArea = all;
                        ShowMandatory = true;
                    }
                    field(EndDate; EndDate)
                    {
                        ApplicationArea = all;
                        ShowMandatory = true;
                    }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;

                }
            }
        }
    }


    trigger OnPreReport()
    var
    begin
        check := 0;
        sno := 0;
        CompInfo.Get;
        CompInfo.CalcFields(CompInfo.Picture);
        if StartDate = 0D then
            Error('Enter start date first');
        if EndDate = 0D then
            Error('Enter end date first');
    end;

    trigger OnPostReport()
    var
    begin
        // Message('%1', leastitem);
    end;

    procedure mostrequesteditem(itemno: Code[20]): Integer
    var
        itemled: Record "Item Ledger Entry";
    begin
        itemled.reset();
        itemled.SetRange("Item No.", itemno);
        itemled.SetRange("Entry Type", itemled."Entry Type"::"Negative Adjmt.");
        if itemled.FindFirst() then
            exit(itemled.Count);
    end;



    var
        myInt: Integer;
        CompInfo: Record "Company Information";
        item: record Item;
        sno: Integer;
        totalgoods: Decimal;
        totalgoods1: decimal;
        totalcostofgoodsissued: Decimal;
        totalcostofgoodspurchased: Decimal;

        totalitems: Integer;


        int: Integer;
        check: Integer;
        check1: integer;
        mostitem: code[20];
        leastitem: code[20];
        StartDate: Date;
        EndDate: Date;
        tc: decimal;
        QTY: decimal;
        PQ: decimal;

}