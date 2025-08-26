report 50035 Stocklevels
{
    Caption = 'Stock Level Report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\Stock levels.rdl';

    dataset
    {
        dataitem(Item; Item)
        {
            CalcFields = Inventory;
            column(Item_No_; "No.")
            {

            }
            column(Statuss; Statuss)
            {

            }
            column(Reorder_Point; "Reorder Point")
            {

            }
            column(Minimum_Qty_; "Minimum Qty.") { }
            column(Inventory; Inventory) { }
            column(Description; Description)
            {

            }
            column(CompanyName; CompanyInfo.Name)
            {

            }
            column(companyAddress; companyinfo.Address)
            {

            }
            column(companyAddress2; companyinfo."Address 2")
            {

            }
            column(companycity; companyinfo.City)
            {

            }
            column(companystate; companyinfo."Post Code")
            {

            }
            column(companyphone; companyinfo."Phone No.")
            {

            }
            column(companypicture; companyinfo.Picture)
            {

            }
            column(nextdue; nextdue)
            {

            }
            // column(Inventory; Inventory)
            // {

            // }

            trigger OnAfterGetRecord()
            var
                i: Record Item;
                ILERec: Record "Item Ledger Entry";
                qty: Decimal;
                qty1: Decimal;
                qty2: Decimal;
                qty3: Decimal;
                qty4: Decimal;
                qty5: Decimal;
                qty6: Decimal;
                mnth: Integer;
                mnth1: Decimal;

            begin

                if Inventory <= "Reorder Point" then
                    statuss := 'Reorder Required'
                else
                    Statuss := 'OK';

                Clear(qty);
                Clear(qty1);
                Clear(qty2);
                Clear(qty3);
                Clear(qty4);
                Clear(qty5);
                Clear(qty6);

                ILERec.Reset();
                ILERec.SetRange("Item No.", "No.");
                ILERec.SetRange("Entry Type", ILERec."Entry Type"::"Negative Adjmt.");
                ILERec.SetRange("Posting Date", CalcDate('<-1M>', Today), Today);
                if ILERec.FindFirst() then
                    ILERec.CalcSums(Quantity);

                qty1 := ILERec.Quantity;

                ILERec.Reset();
                ILERec.SetRange("Item No.", "No.");
                ILERec.SetRange("Entry Type", ILERec."Entry Type"::"Negative Adjmt.");
                ILERec.SetRange("Posting Date", CalcDate('<-2M>', Today), CalcDate('<-1M>', Today));
                if ILERec.FindFirst() then
                    ILERec.CalcSums(Quantity);

                qty2 := ILERec.Quantity;

                ILERec.Reset();
                ILERec.SetRange("Item No.", "No.");
                ILERec.SetRange("Entry Type", ILERec."Entry Type"::"Negative Adjmt.");
                ILERec.SetRange("Posting Date", CalcDate('<-3M>', Today), CalcDate('<-2M>', Today));
                if ILERec.FindFirst() then
                    ILERec.CalcSums(Quantity);

                qty3 := ILERec.Quantity;

                ILERec.Reset();
                ILERec.SetRange("Item No.", "No.");
                ILERec.SetRange("Entry Type", ILERec."Entry Type"::"Negative Adjmt.");
                ILERec.SetRange("Posting Date", CalcDate('<-4M>', Today), CalcDate('<-3M>', Today));
                if ILERec.FindFirst() then
                    ILERec.CalcSums(Quantity);

                qty4 := ILERec.Quantity;

                ILERec.Reset();
                ILERec.SetRange("Item No.", "No.");
                ILERec.SetRange("Entry Type", ILERec."Entry Type"::"Negative Adjmt.");
                ILERec.SetRange("Posting Date", CalcDate('<-5M>', Today), CalcDate('<-4M>', Today));
                if ILERec.FindFirst() then
                    ILERec.CalcSums(Quantity);

                qty5 := ILERec.Quantity;

                ILERec.Reset();
                ILERec.SetRange("Item No.", "No.");
                ILERec.SetRange("Entry Type", ILERec."Entry Type"::"Negative Adjmt.");
                ILERec.SetRange("Posting Date", CalcDate('<-6M>', Today), CalcDate('<-5M>', Today));
                if ILERec.FindFirst() then
                    ILERec.CalcSums(Quantity);

                qty6 := ILERec.Quantity;

                qty := qty1 + qty2 + qty3 + qty4 + qty5 + qty6;

                qty := Round((ABS(qty) / 6), 100, '=');

                Clear(mnth);
                clear(mnth1);
                if Inventory <> 0 then
                    if qty <> 0 then
                        mnth := Round((Inventory / qty), 100, '=');


                Clear(nextdue);
                nextdue := CalcDate('<' + Format(mnth) + 'M>', today);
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
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;

    var
        companyinfo: Record "Company Information";
        nextdue: date;
        recitem: record Item;
        Statuss: code[20];
}