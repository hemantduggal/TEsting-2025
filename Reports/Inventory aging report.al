report 50033 inventoryagingreport
{
    Caption = 'Inventory Ageing Report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\inventory aging.rdl';

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            DataItemTableView = where("Remaining Quantity" = filter('>0'));
            column(Item_No_; "Item No.")
            {

            }
            column(Description; Description)
            {

            }
            column(Quantity; ABS("Remaining Quantity"))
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
            column(duration; duration)
            {

            }

            column(Posting_Date; "Posting Date")
            {

            }
            column(timespend; timespend)
            {

            }

            trigger OnAfterGetRecord()
            var
                i: Record Item;
                ILERec: Record "Item Ledger Entry";
                time: Time;
                date1: Date;
                datetime1: Date;
            begin
                recitem.Reset();
                if i.Get("Item Ledger Entry"."Item No.") then
                    Description := i.Description;

                Clear(timespend);
                clear(duration);
                Clear(datetime1);

                // time := ;
                if "Remaining Quantity" > 0 then begin
                    ILERec.Reset();
                    ILERec.SetRange("Entry No.", "Item Ledger Entry"."Entry No.");
                    ILERec.SetRange("Item No.", "Item Ledger Entry"."Item No.");
                    ILERec.setrange("Posting Date", "Item Ledger Entry"."Posting Date");
                    ILERec.SetFilter("Remaining Quantity", '>0');
                    if ILERec.findfirst() then
                        datetime1 := (ILERec."Posting Date");
                    // Message('%1 1st', datetime1);
                    if datetime1 <> 0D then
                        duration := today - datetime1;
                    // Message('%1...%2', "Item Ledger Entry"."Posting Date", datetime1);
                end;
                Evaluate(timespend, format(duration) + ' Days');
                // Message('%1', timespend);
                // "Item Ledger Entry"."Posting Date"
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
        dueDate: Date;
        recitem: record Item;
        timespend: text;
        duration: Integer;
}