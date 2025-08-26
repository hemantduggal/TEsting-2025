report 50037 inventoryvariance
{
    UsageCategory = ReportsAndAnalysis;
    caption = 'Inventory Variance';
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\inventory variance.rdl';
    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            column(Item_No_; "Item No.")
            {

            }
            column(Description; Description)
            {

            }
            column(Quantity; Quantity)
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
            column(FromDate; FromDate)
            {

            }
            column(ToDate; ToDate)
            { }
            trigger OnPreDataItem()
            var
            begin
                SetRange("Posting Date", FromDate, ToDate);
            end;

            trigger OnAfterGetRecord()
            var
                i: Record Item;
                ILERec: Record "Item Ledger Entry";
            begin
                recitem.Reset();
                if i.Get("Item Ledger Entry"."Item No.") then
                    Description := i.Description;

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
                group("Date Filter")
                {
                    Caption = 'Date Filter';
                    field(FromDate; FromDate)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'From Date';
                        Visible = true;
                        trigger OnValidate()
                        begin

                        end;
                    }
                    field(ToDate; ToDate)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'To Date';
                        trigger OnValidate()
                        begin

                        end;
                    }
                }
            }
        }
    }

    trigger OnPostReport()
    begin
        // dt := Today;
    end;

    trigger OnPreReport()
    begin
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;

    var
        companyinfo: Record "Company Information";
        recitem: record Item;

        FromDate: Date;
        ToDate: Date;
}