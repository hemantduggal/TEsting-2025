report 50014 "Payment Advice Report"
{
    UsageCategory = Administration;
    ApplicationArea = All;
    Caption = 'Payment Advice Report';
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayout\PaymentAdvice_Report.rdl';


    dataset
    {
        dataitem("EFT Excel Generation"; "EFT Excel Generation")
        {
            // RequestFilterFields = "Bal. Account No.";
            // DataItemTableView = where("Document Type" = filter("Payment"));
            DataItemTableView = where(Reversal = const(true));

            column(CompanyName; CompanyInfo.Name)
            {

            }
            column(Companypicture; CompanyInfo.Picture)
            {

            }
            column(docno; "INV no")
            {

            }
            column(FromDate; FromDate)
            {

            }
            column(ToDate; ToDate)
            {

            }
            column(Vendbankname; Vendbank.Name)
            {

            }
            column(Vendbankbranchname; Vendbank."Address 2")
            {

            }
            column(Vendbank; vendbank."Bank Account No.")
            {

            }
            column(Document_No_; "Originator Reference")
            {

            }
            column(SystemCreatedAt; "Approved invoice Date")
            {

            }
            column(Description; "PA Description")
            { }
            column(Amount; "PA AMount")
            { }
            column(vendcurrency; vend."Currency Code")
            { }
            column(accno; bank."Bank Account No.")
            { }
            column(accname; bank.Name) { }


            //>>>>>Header Trigger
            trigger OnPreDataItem()
            var
            begin
                // if FromDate <> 0D then
                SetRange("Approved invoice Date", FromDate, ToDate);

                SetRange("PA Debit account", "vend no");

                // SetRange("Debit Account", "Bal. acc no");
            end;

            trigger OnAfterGetRecord()
            var
                wht: record "WHT Entry";
            begin

                if "INV no" = '' then
                    CurrReport.Skip();

                if vend.get("PA Debit account") then;
                Vendbank.Reset();
                vendbank.SetRange("Vendor No.", vend."No.");
                vendbank.SetRange(Code, vend."Preferred Bank Account Code");
                if vendbank.FindFirst() then;
                clear(bankname);
                bank.Reset();
                if bank.get("Acc no") then;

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
                group("Filter")
                {
                    Caption = 'Filter';
                    // field(balacctype; balacctype)
                    // {
                    //     ApplicationArea = all;
                    //     Caption = 'Bal. Account Type';
                    //     TableRelation = "Vendor Ledger Entry"."Bal. Account Type";
                    // }
                    field(FromDate; FromDate)
                    {
                        ApplicationArea = all;
                    }
                    field(ToDate; ToDate)
                    {
                        ApplicationArea = all;
                    }
                    // field("Bal. Acount No"; "Bal. acc no")
                    // {
                    //     ApplicationArea = all;
                    //     TableRelation = "Bank Account"."No.";
                    //     // Visible = false;
                    //     ShowMandatory = true;
                    //     trigger OnValidate()
                    //     begin

                    //     end;
                    // }
                    field("Vendor No"; "Vend no")
                    {
                        ApplicationArea = all;
                        ShowMandatory = true;
                        TableRelation = Vendor."No.";
                        trigger OnValidate()
                        begin

                        end;
                    }
                }
            }
        }
    }
    trigger OnPreReport()
    var

    begin
        // if balacctype = '' then
        //     Error('Enter Bal. Account type');
        // if "vend no" = '' then
        //     Error('Enter Vendor No. First');
        // if "Bal. acc no" = '' then
        //     Error('Enter Bal.Account No. First');
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);


    end;

    trigger OnPostReport()
    var

    begin

    end;

    var
        CompanyInfo: Record "Company Information";
        FromDate: Date;

        ToDate: Date;
        vend: record Vendor;
        "vend no": code[20];
        balacctype: code[20];
        "Bal. acc no": code[20];
        Vendbank: record "Vendor Bank Account";
        p: page "Vendor Bank Account Card";
        bank: record "Bank Account";
        vle: record "Vendor Ledger Entry";
        docno: code[20];
        wht: record "WHT Entry";
        bankname: text[100];
        bnkledgentry: record "Bank Account Ledger Entry";
        bnk: code[20];
}