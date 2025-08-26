report 50043 "Lead time report"
{
    Caption = 'Lead time report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\leadtime.rdl';
    dataset
    {
        dataitem("Purch. Rcpt. Header"; "Purch. Rcpt. Header")
        {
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

            column(Buy_from_Vendor_No_; "Buy-from Vendor No.")
            {

            }
            column(Buy_from_Vendor_Name; "Buy-from Vendor Name")
            { }
            column(Order_No_; "Order No.")
            { }
            column(docdate; ph."Posting Date")
            { }
            column(GRN_NO; "GRN NO")
            {

            }
            column(No_; "No.") { }
            column(Posting_Date; "Posting Date") { }
            column(duration; duration) { }
            trigger OnAfterGetRecord()
            begin
                clear(duration);
                clear(datetime1);
                ph.Reset();
                ph.SetRange("Document Type", ph."Document Type"::Order);
                ph.SetRange("No.", "Order No.");
                if ph.FindFirst() then;

                datetime1 := (ph."Posting Date");
                // Message('%1 order  doc date', datetime1);
                if datetime1 <> 0D then
                    duration := datetime1 - "Posting Date";
                // Message('%1. grn posting date', "Posting Date");
                // Message('%1...%2', "Item Ledger Entry"."Posting Date", datetime1);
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
            area(Processing)
            {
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
        ph: record "Purchase Header";
        docdate: Date;
        timespend: text;
        duration: Integer;
        time: Time;
        date1: Date;
        datetime1: Date;
}
