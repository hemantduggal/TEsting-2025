report 50056 "InventoryValueReport"
{
    Caption = 'Inventory Value Report 2';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\InventoryValuereport.rdl';

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            RequestFilterFields = "Item No.";
            DataItemTableView = where("Entry Type" = filter("Positive Adjmt." | "Purchase"));

            CalcFields = "Cost Amount (Actual)", "Cost Amount (Expected)";
            column(Item_No_; "Item No.")
            {

            }

            column(SNo; SNo)
            {

            }
            column(Description; Description)
            {

            }
            column(Quantity; Quantity)
            {

            }
            column(Purchase_Amount__Actual_; "Purchase Amount (Actual)")
            {

            }
            column(unit_cost; "unit cost")
            {

            }
            column(Posting_Date; "Posting Date")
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
            column(Cost_Amount__Actual_; "Cost Amount (Actual)" + "Cost Amount (Expected)")
            {

            }
            column(UnitCost; ("Cost Amount (Actual)" + "Cost Amount (Expected)") / Quantity)
            {

            }



            trigger OnPreDataItem()
            begin
                if StartDate <> 0D then
                    SetRange("Posting Date", StartDate, EndDate)
                else
                    SetRange("Posting Date", 0D, EndDate);
            end;

            trigger OnAfterGetRecord()
            var
                i: Record Item;
                ILERec: Record "Item Ledger Entry";
            begin
                recitem.Reset();
                if i.Get("Item Ledger Entry"."Item No.") then
                    Description := i.Description;
                "unit cost" := i."Unit Cost";
                SNo := SNo + 1;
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
                    }
                    field(EndDate; EndDate)
                    {
                        ApplicationArea = all;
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
    trigger OnInitReport()
    begin
        EndDate := Today;
    end;

    trigger OnPreReport()
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;

    var
        companyinfo: Record "Company Information";

        recitem: record Item;
        "unit cost": decimal;
        "SNo": Integer;

        StartDate: Date;
        EndDate: Date;
}