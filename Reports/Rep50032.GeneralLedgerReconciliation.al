report 50032 "General Ledger Reconciliation"
{
    ApplicationArea = All;
    Caption = 'General Ledger Reconciliation';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = 'ReportLayout\GeneralledgerReco.rdl';
    dataset
    {
        dataitem("Bank Account Ledger Entry"; "Bank Account Ledger Entry")
        {
            // RequestFilterFields = "Bank Account No.";
            column(FromDate; FromDate)
            {

            }
            column(Revbankclos1; Revbankclos1) { }
            column(Transaction_AmountRev1; Transaction_AmountRev1) { }
            column(transamtPay1; transamtPay1) { }
            column(MBal_account_No_; MBal_account_No_) { }
            column(ToDate; ToDate)
            {

            }
            column(CompanyName; CompanyInfo.Name)
            {

            }
            column(comppic; CompanyInfo.Picture)
            {

            }
            column(Bank_Account_No_; bank."Bank Account No.")
            {

            }
            column(Description; Description)
            { }
            column(BankBranch; BankBranch)
            {

            }
            column(bankname; bank.Name) { }
            column(bankaccno; bank."Bank Account No.") { }
            // column(bankaccname;bank.bankacc){}
            column(bankaccurrency; "Currency Code") { }
            column(Global_Dimension_1_Code; "Global Dimension 1 Code")
            {

            }
            column(Global_Dimension_2_Code; "Global Dimension 2 Code") { }
            column(Shortcut_Dimension_3_Code; "Shortcut Dimension 3 Code") { }
            column(Shortcut_Dimension_4_Code; "Shortcut Dimension 4 Code") { }
            column(Shortcut_Dimension_5_Code; "Shortcut Dimension 5 Code") { }
            column(Shortcut_Dimension_6_Code; "Shortcut Dimension 6 Code") { }
            column(Shortcut_Dimension_7_Code; "Shortcut Dimension 7 Code") { }
            column(Shortcut_Dimension_8_Code; "Shortcut Dimension 8 Code") { }
            column(Bal__Account_No_; "Bal. Account No.")
            { }
            column(bankbal; bankbal)
            { }
            column(bankclos1; bankclos) { }
            trigger OnPreDataItem()
            begin
                if ToDate <> 0D then
                    if FromDate <> 0D then
                        SetRange("Posting Date", FromDate, ToDate);
                if Bankaccno <> '' then
                    SetRange("Bank Account No.", Bankaccno);
                if "Program code" <> '' then
                    SetRange("Shortcut Dimension 5 Code", "Program code");
            end;




            trigger OnAfterGetRecord()
            var
                bank1: record "Bank Account Ledger Entry";
                bank2: record "Bank Account";
                bankaccpos: record "Bank Account Posting Group";
            begin
                // Message('bank acc no %1', "Bank Account Ledger Entry"."Bank Account No.");
                Clear(BankBranch);
                clear(bankbal);
                Clear(bankclos);
                if bank.get("Bank Account Ledger Entry"."Bank Account No.") then;
                // BankBranch:= bank.bank
                bank.CalcFields(Balance);
                bankbal := bank.Balance;
                Clear(MBal_account_No_1);
                Clear(Transaction_AmountRev1);
                // "Document Type" = filter('Refund')
                bankaccLedg.Reset();
                // bankaccLedg.SetRange("Entry No.", "Bank Account Ledger Entry"."Entry No.");
                bankaccLedg.SetRange("Bank Account No.", "Bank Account Ledger Entry"."Bank Account No.");
                bankaccLedg.SetRange("Document Type", "Bank Account Ledger Entry"."Document Type"::Refund);
                if bankaccLedg.FindSet() then
                    repeat
                        Transaction_AmountRev1 := bankaccLedg.Amount;
                    until bankaccLedg.Next() = 0;
                Clear(Transaction_AmountRev1);
                // "Document Type" = filter('Refund')
                bankaccLedg.Reset();
                // bankaccLedg.SetRange("Entry No.", "Bank Account Ledger Entry"."Entry No.");
                bankaccLedg.SetRange("Bank Account No.", "Bank Account Ledger Entry"."Bank Account No.");
                bankaccLedg.SetRange("Document Type", "Bank Account Ledger Entry"."Document Type"::Refund);
                if bankaccLedg.FindSet() then
                    repeat
                        Transaction_AmountRev1 := bankaccLedg.Amount;
                    until bankaccLedg.Next() = 0;
                Clear(Transaction_AmountRev1);
                // "Document Type" = filter('Refund')
                bankaccLedg.Reset();
                // bankaccLedg.SetRange("Entry No.", "Bank Account Ledger Entry"."Entry No.");
                bankaccLedg.SetRange("Bank Account No.", "Bank Account Ledger Entry"."Bank Account No.");
                bankaccLedg.SetRange("Document Type", "Bank Account Ledger Entry"."Document Type"::Refund);
                if bankaccLedg.FindSet() then
                    repeat
                        Transaction_AmountRev1 += bankaccLedg.Amount;
                    until bankaccLedg.Next() = 0;
                // DataItemTableView = where("Document Type" = filter('Payment'), Open = filter(TRUE), Reversed = filter(FALSE));
                Clear(transamtPay1);
                // "Document Type" = filter('Refund')
                bankaccLedg.Reset();
                // bankaccLedg.SetRange("Entry No.", "Bank Account Ledger Entry"."Entry No.");
                bankaccLedg.SetRange("Bank Account No.", "Bank Account Ledger Entry"."Bank Account No.");
                bankaccLedg.SetRange("Document Type", "Bank Account Ledger Entry"."Document Type"::payment);
                bankaccLedg.setrange(Open, true);
                if bankaccLedg.FindSet() then
                    repeat
                        transamtPay1 += bankaccLedg.Amount;
                    until bankaccLedg.Next() = 0;
                // yha
                // DataItemTableView = where(Reversed = filter(TRUE), "Document Type" = filter('Payment'));
                Clear(Revbankclos1);
                // "Document Type" = filter('Refund')
                bankaccLedg.Reset();
                // bankaccLedg.SetRange("Entry No.", "Bank Account Ledger Entry"."Entry No.");
                bankaccLedg.SetRange("Bank Account No.", "Bank Account Ledger Entry"."Bank Account No.");
                bankaccLedg.SetRange("Document Type", "Bank Account Ledger Entry"."Document Type"::payment);
                bankaccLedg.setrange(reversed, true);
                if bankaccLedg.FindSet() then
                    repeat
                        Revbankclos1 += bankaccLedg.Amount;
                    until bankaccLedg.Next() = 0;



                Clear(MBal_account_No_);
                MBal_account_No_1 := bank."Bank Acc. Posting Group";
                // Message(MBal_account_No_1);
                if MBal_account_No_1 <> '' then
                    if bankaccpos.get(MBal_account_No_1) then
                        MBal_account_No_ := copystr(bankaccpos."G/L Account No.", 1, 6);
                // Message('bank acc no%1', "Bank Account Ledger Entry"."Bank Account No.");
                bank1.Reset();
                // bank1.SetRange("Entry No.", "Bank Account Ledger Entry"."Entry No.");
                bank1.SetRange("Bank Account No.", "Bank Account Ledger Entry"."Bank Account No.");
                bank1.setfilter("Posting Date", '..%1', ToDate);
                if bank1.findset() then begin
                    bank2.Reset();
                    bank2.SetRange("No.", "Bank Account Ledger Entry"."Bank Account No.");
                    if bank2.FindFirst() then begin
                        bank2.CalcFields(Balance);
                        bankclos := bank2.Balance;
                    end;
                end;

            end;
        }
        dataitem("Bank Account Ledger EntryReceipts"; "Bank Account Ledger Entry")
        {
            DataItemTableView = where("Document Type" = filter('Refund'));

            column(RBank_Account_No_; bank."Bank Account No.")
            {

            }
            column(RDescription; Description)
            { }
            column(RBankBranch; BankBranch)
            {

            }
            column(Rbankname; bank.Name) { }
            column(Rbankaccno; bank."Bank Account No.")
            { }
            column(Rbankaccname; bank.Name)
            {

            }
            // column(bankaccname;bank.bankacc){}
            column(Rbankaccurrency; "Currency Code") { }
            column(RGlobal_Dimension_1_Code; "Global Dimension 1 Code")
            {

            }
            column(RGlobal_Dimension_2_Code; "Global Dimension 2 Code") { }
            column(RShortcut_Dimension_3_Code; "Shortcut Dimension 3 Code") { }
            column(RShortcut_Dimension_4_Code; "Shortcut Dimension 4 Code") { }
            column(RShortcut_Dimension_5_Code; "Shortcut Dimension 5 Code") { }
            column(RShortcut_Dimension_6_Code; "Shortcut Dimension 6 Code") { }
            column(RShortcut_Dimension_7_Code; "Shortcut Dimension 7 Code") { }
            column(RShortcut_Dimension_8_Code; "Shortcut Dimension 8 Code") { }
            column(RBal__Account_No_; RBal_account_No_)
            { }
            column(Rbankbal; bankbal)
            { }
            column(Rbankclos; bankclos) { }




            column(ReceiptDocument_No_; "Document No.")
            { }
            column(ReceiptPosting_Date; "Posting Date")
            {

            }
            // column(ReciptDocument_Date;"Document Date"){ }
            column(ReceiptDescription; Description) { }
            column(Transaction_AmountRev; amount) { }
            trigger OnPreDataItem()
            begin
                if ToDate <> 0D then
                    if FromDate <> 0D then
                        SetRange("Posting Date", FromDate, ToDate);
                if Bankaccno <> '' then
                    SetRange("Bank Account No.", Bankaccno);
                if "Program code" <> '' then
                    SetRange("Shortcut Dimension 5 Code", "Program code");
            end;

            trigger OnAfterGetRecord()
            var
                bank1: record "Bank Account Ledger Entry";
                bank2: record "Bank Account";
                bankaccpos: record "Bank Account Posting Group";
            begin
                if bank.get("Bank Account Ledger EntryReceipts"."Bank Account No.") then;
                // clear("Transaction AmountRev");
                //bank.CalcFields(Amount);
                // "Transaction AmountRev" := bank.Amount;
                Clear(RBal_account_No_1);
                Clear(RBal_account_No_);
                RBal_account_No_1 := bank."Bank Acc. Posting Group";
                if RBal_account_No_1 <> '' then
                    if bankaccpos.get(RBal_account_No_1) then
                        RBal_account_No_ := copystr(bankaccpos."G/L Account No.", 1, 6);


                Clear(BankBranch);
                clear(bankbal);
                Clear(bankclos);

                // BankBranch := bank.bank;
                bank.CalcFields(Balance);
                bankbal := bank.Balance;

                bank1.Reset();
                bank1.SetRange("Entry No.", "Bank Account Ledger EntryReceipts"."Entry No.");
                bank1.SetRange("Bank Account No.", "Bank Account Ledger EntryReceipts"."Bank Account No.");
                bank1.SetRange("Posting Date", ToDate);
                if bank1.FindFirst() then begin
                    bank2.Reset();
                    bank2.SetRange("No.", bank1."Bank Account No.");
                    if bank2.FindFirst() then begin
                        bank2.CalcFields(Balance);
                        bankclos := bank2.Balance;
                    end;
                end;

            end;
        }

        dataitem("Bank Account Ledger EntryPayment"; "Bank Account Ledger Entry")
        {
            DataItemTableView = where("Document Type" = filter('Payment'), Open = filter(TRUE), Reversed = filter(FALSE));

            column(bankclos; bankclos) { }
            column(Bankaccno1; Bankaccno) { }

            column(PBank_Account_No_; bank."Bank Account No.")
            {

            }
            column(PDescription; Description)
            { }
            column(PBankBranch; BankBranch)
            {

            }
            column(Pbankname; bank.Name) { }
            column(Pbankaccno; bank."Bank Account No.") { }
            // column(bankaccname;bank.bankacc){}
            column(Pbankaccurrency; "Currency Code") { }
            column(PGlobal_Dimension_1_Code; "Global Dimension 1 Code")
            {

            }
            column(PGlobal_Dimension_2_Code; "Global Dimension 2 Code") { }
            column(PShortcut_Dimension_3_Code; "Shortcut Dimension 3 Code") { }
            column(PShortcut_Dimension_4_Code; "Shortcut Dimension 4 Code") { }
            column(PShortcut_Dimension_5_Code; "Shortcut Dimension 5 Code") { }
            column(PShortcut_Dimension_6_Code; "Shortcut Dimension 6 Code") { }
            column(PShortcut_Dimension_7_Code; "Shortcut Dimension 7 Code") { }
            column(PShortcut_Dimension_8_Code; "Shortcut Dimension 8 Code") { }
            column(PBal__Account_No_; PBal_account_No_)
            { }
            column(Pbankbal; bankbal)
            { }
            column(Pbankclos; bankclos) { }
            column(PaymentDocument_No_; "Document No.")
            {

            }
            column(PaymentPosting_Date; "Posting Date")
            {

            }
            column(PBal_account_No_; PBal_account_No_) { }

            column(PaymentDescription; Description) { }
            column(transamtPay; amount) { }
            trigger OnPreDataItem()
            begin
                if ToDate <> 0D then
                    if FromDate <> 0D then
                        SetRange("Posting Date", FromDate, ToDate);
                if Bankaccno <> '' then
                    SetRange("Bank Account No.", Bankaccno);
                if "Program code" <> '' then
                    SetRange("Shortcut Dimension 5 Code", "Program code");
            end;

            trigger OnAfterGetRecord()
            var
                bank1: record "Bank Account Ledger Entry";
                bank2: record "Bank Account";
                bankaccpos: record "Bank Account Posting Group";
            begin
                if bank.get("Bank Account Ledger Entrypayment"."Bank Account No.") then;
                bank.CalcFields(Balance);
                Clear(bankclos);
                bankclos := bank.Balance;
                Clear(PBal_account_No_1);
                Clear(PBal_account_No_);
                PBal_account_No_1 := bank."Bank Acc. Posting Group";
                if PBal_account_No_1 <> '' then
                    if bankaccpos.get(PBal_account_No_1) then
                        PBal_account_No_ := copystr(bankaccpos."G/L Account No.", 1, 6);


                // PBal__Account_No_ := copystr("Bal. Account No.", 1, 6);

                // clear(transamtPay);
                // bank.CalcFields(Amount);
                // transamtPay := bank.Amount;
                Clear(BankBranch);
                clear(bankbal);
                Clear(bankclos);
                if bank.get("Bank Account Ledger Entrypayment"."Bank Account No.") then;
                // BankBranch:= bank.bank
                bank.CalcFields(Balance);
                bankbal := bank.Balance;

                bank1.Reset();
                bank1.SetRange("Entry No.", "Bank Account Ledger Entrypayment"."Entry No.");
                bank1.SetRange("Bank Account No.", "Bank Account Ledger Entrypayment"."Bank Account No.");
                bank1.SetRange("Posting Date", ToDate);
                if bank1.FindFirst() then begin
                    bank2.Reset();
                    bank2.SetRange("No.", bank1."Bank Account No.");
                    if bank2.FindFirst() then begin
                        bank2.CalcFields(Balance);
                        bankclos := bank2.Balance;
                    end;
                end;
            end;


        }
        dataitem("Bank Account Ledger EntryReversal"; "Bank Account Ledger Entry")
        {
            DataItemTableView = where(Reversed = filter(TRUE), "Document Type" = filter('Payment'));
            column(ReGlobal_Dimension_1_Code; "Global Dimension 1 Code")
            {

            }
            column(REGlobal_Dimension_2_Code; "Global Dimension 2 Code") { }
            column(ReShortcut_Dimension_3_Code; "Shortcut Dimension 3 Code") { }
            column(reShortcut_Dimension_4_Code; "Shortcut Dimension 4 Code") { }
            column(ReShortcut_Dimension_5_Code; "Shortcut Dimension 5 Code") { }
            column(ReShortcut_Dimension_6_Code; "Shortcut Dimension 6 Code") { }
            column(REShortcut_Dimension_7_Code; "Shortcut Dimension 7 Code") { }
            column(REShortcut_Dimension_8_Code; "Shortcut Dimension 8 Code") { }
            column(Currency_Code; "Currency Code")
            {

            }
            column(Statement_Status; "Statement Status")
            {

            }
            column(Document_Type; "Document Type")
            {

            }
            column(Statement_No_; "Statement No.")
            {

            }
            column(RevBank_Account_No_; bank."Bank Account No.")
            {

            }
            column(RevDescription; Description)
            {

            }
            column(RevBankBranch; BankBranch)
            {

            }
            column(Revbankname; bank.Name) { }
            column(Revbankaccno; bank."Bank Account No.") { }
            // column(bankaccname;bank.bankacc){}
            column(Revbankaccurrency; "Currency Code") { }
            column(RevGlobal_Dimension_1_Code; "Global Dimension 1 Code")
            {

            }
            column(RevGlobal_Dimension_2_Code; "Global Dimension 2 Code") { }
            column(RevShortcut_Dimension_3_Code; "Shortcut Dimension 3 Code") { }
            column(RevShortcut_Dimension_4_Code; "Shortcut Dimension 4 Code") { }
            column(RevShortcut_Dimension_5_Code; "Shortcut Dimension 5 Code") { }
            column(RevShortcut_Dimension_6_Code; "Shortcut Dimension 6 Code") { }
            column(RevShortcut_Dimension_7_Code; "Shortcut Dimension 7 Code") { }
            column(RevShortcut_Dimension_8_Code; "Shortcut Dimension 8 Code") { }
            column(RevBal__Account_No_; RevBal_account_No_)
            { }
            column(Revbankbal; amount)
            { }
            column(Revbankclos; amount) { }
            column(ReversedDocument_No_; "Document No.")
            {

            }
            column(ReversedPosting_Date; "Posting Date")
            {

            }

            column(ReversedDescription; Description) { }
            column(transamtRev; amount) { }
            column(dr; dr) { }
            trigger OnPreDataItem()
            begin
                if ToDate <> 0D then
                    if FromDate <> 0D then
                        SetRange("Posting Date", FromDate, ToDate);
                if Bankaccno <> '' then
                    SetRange("Bank Account No.", Bankaccno);
                if "Program code" <> '' then
                    SetRange("Shortcut Dimension 6 Code", "Program code");
            end;

            trigger OnAfterGetRecord()
            var
                bank1: record "Bank Account Ledger Entry";
                bank2: record "Bank Account";
                bankaccpos: record "Bank Account Posting Group";

            begin
                clear(dr);
                if "Bank Account Ledger EntryReversal".Amount >= 0 then
                    dr := 'Debit'
                else
                    if "Bank Account Ledger EntryReversal".Amount < 0 then
                        dr := 'Credit';


                if bank.get("Bank Account Ledger EntryReversal"."Bank Account No.") then;
                if bank.get("Bank Account Ledger EntryReversal"."Bank Account No.") then;
                Clear(RevBal_account_No_1);
                Clear(RevBal_account_No_);
                RevBal_account_No_1 := bank."Bank Acc. Posting Group";
                if RevBal_account_No_1 <> '' then
                    if bankaccpos.get(RevBal_account_No_1) then
                        RevBal_account_No_ := copystr(bankaccpos."G/L Account No.", 1, 6);

                // clear(transamtRev);
                // // bank.CalcFields(Amount);
                // transamtRev := bank.Amount;
                Clear(BankBranch);
                clear(bankbal);
                Clear(bankclos);
                if bank.get("Bank Account Ledger EntryReversal"."Bank Account No.") then;
                // BankBranch:= bank.bank
                bank.CalcFields(Balance);
                bankbal := bank.Balance;

                bank1.Reset();
                bank1.SetRange("Entry No.", "Bank Account Ledger EntryReversal"."Entry No.");
                bank1.SetRange("Bank Account No.", "Bank Account Ledger EntryReversal"."Bank Account No.");
                bank1.SetRange("Posting Date", ToDate);
                if bank1.FindFirst() then begin
                    bank2.Reset();
                    bank2.SetRange("No.", bank1."Bank Account No.");
                    if bank2.FindFirst() then begin
                        bank2.CalcFields(Balance);
                        bankclos := bank2.Balance;
                    end;
                end;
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
                field("Bank Account No"; Bankaccno)
                {
                    TableRelation = "Bank Account"."No.";
                    ApplicationArea = all;
                }
                field("Project code"; "Program code")
                {
                    ApplicationArea = all;
                    TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(6));
                }
            }
        }
    }


    trigger OnPreReport()
    var

    begin
        CompanyInfo.GET;
        if Bankaccno = '' then
            Error('Please select bank first');
        // CompanyInfo.CALCFIELDS(CompanyInfo.Picture);




    end;

    var
        CompanyInfo: Record "Company Information";
        "Program code": code[20];
        FromDate: Date;
        ToDate: Date;
        bank: record "Bank Account";
        BankBranch: Text[100];
        bankbal: Decimal;
        bankclos: Decimal;
        "Transaction AmountRev": Decimal;
        transamtPay: Decimal;
        transamtRev: Decimal;
        AccountedAmt: decimal;
        dr: Text;
        cr: Text;
        Bankaccno: code[50];
        PBal_account_No_: code[20];
        PBal_account_No_1: code[20];
        RevBal_account_No_: code[20];
        RevBal_account_No_1: code[20];
        RBal_account_No_1: code[20];
        RBal_account_No_: code[20];
        MBal_account_No_1: code[20];
        MBal_account_No_: code[20];
        Transaction_AmountRev1: Decimal;
        bankaccLedg: Record "Bank Account Ledger Entry";
        transamtPay1: decimal;
        Revbankclos1: Decimal;



}
