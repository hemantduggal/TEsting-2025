tableextension 50007 GenJrnlLineExt extends "Gen. Journal Line"
{
    fields
    {
        modify("Bal. Account No.")
        {
            trigger OnAfterValidate()
            begin
                If Rec."Bal. Account Type" = Rec."Bal. Account Type"::"Bank Account" then begin
                    Rec."Payment Method Code" := 'BANK TRAN';
                end;
            end;
        }
        modify("Applies-to Doc. No.")
        {
            trigger OnAfterValidate()
            var
                pih: record "Purch. Inv. Header";
                puline: Record "Purchase Line";
            begin
                puline.Reset();
                puline.SetRange("Document No.", Rec."Applies-to Doc. No.");
                puline.SetFilter(Quantity, '<>%1', 0);
                if puline.FindFirst() then
                    Rec.Validate("Dimension Set ID", puline."Dimension Set ID");
                // pih.Reset();
                // pih.SetRange("No.", rec."Applies-to Doc. No.");
                // if pih.findfirst then
                //     rec.Validate(Description, pih."Subject of Procurement");
                // if pih.get(rec."Applies-to Doc. No.") then;
                // rec.Description := pih."Subject of Procurement";


            end;

        }
        modify("Journal Batch Name")
        {
            trigger OnAfterValidate()
            begin
                if Rec."Journal Batch Name" = 'PAYROLL' then begin
                    Rec.Validate("Account Type", Rec."Account Type"::Employee);
                    Rec.Validate("Bal. Account Type", Rec."Bal. Account Type"::"Bank Account");
                end;
            end;
        }
        modify("Recipient Bank Account")
        {
            TableRelation = IF ("Account Type" = CONST(Vendor)) "Vendor Bank Account".Code WHERE("Vendor No." = FIELD("Account No."), Status = filter('Approved'));
        }
        field(50000; "EFT/Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'EFT/Document No.';
        }
        field(50029; "Vendor Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Vendor Type';
            OptionCaption = ' ,Advance Vendors,Normal Vendors';
            OptionMembers = " ","Advance Vendors","Normal Vendors";
        }
        ////neha 05012023
        field(50037; "Employment Type"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50038; "Sacco Deduction"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50039; "Computer No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "PRDH_ID"; integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'PRDH_ID';
        }

        field(50002; "PR_MONTH"; integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'PR_MONTH';
        }

        field(50003; "PR_YEAR"; integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'PR_YEAR';
        }

        field(50004; "Status"; Option)
        {
            // DataClassification = ToBeClassified;
            Editable = false;
            OptionMembers = Open,Approved,Rejected,"Pending For Approval";
            Caption = 'Status';
            FieldClass = FlowField;
            CalcFormula = lookup("Gen. Journal Batch".Status where("Journal Template Name" = field("Journal Template Name"),
                                                Name = field("Journal Batch Name")));
        }
        field(50005; "EmpId"; integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'EmpId';
        }
        field(50006; "Vote"; integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Vote';
        }

        field(50007; "TINNumber"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'TINNumber';
        }
        field(50008; "SupplierNo"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'SupplierNo';
        }
        field(50009; "NSSFNo"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'NSSFNo';
        }
        field(50010; "ProgrammeCode"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'ProgrammeCode';
        }
        field(50011; "PayrollNames"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'PayrollNames';
        }
        field(50012; "IFMSNames"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'IFMSNames';
        }
        field(50013; "Title"; text[200])
        {
            DataClassification = ToBeClassified;
            Caption = 'Title';
        }
        field(50014; "IFMSAccNo"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'IFMSAccNo';
        }
        field(50015; "SalaryAccNo"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'SalaryAccNo';
        }
        field(50016; "PayScale"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'PayScale';
        }
        field(50017; "GrossPay"; decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'GrossPay';
        }
        field(50018; "BasicPay"; decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'BasicPay';
        }
        field(50019; "TaxableArreas"; decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'TaxableArreas';
        }
        field(50020; "TotalBasicPay"; decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'TotalBasicPay';
        }
        field(50021; "Paye"; decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Paye';
        }
        field(50022; "NSSF"; decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'NSSF';
        }
        field(50023; "LST"; decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'LST';
        }
        field(50024; "NetPay"; decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'NetPay';
        }
        /// 
        field(50025; "WHT Business Posting Group"; Code[20])
        {
            Caption = 'WHT Business Posting Group';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
            TableRelation = "WHT Business Posting Group";
        }
        field(50026; "WHT Product Posting Group"; Code[20])
        {
            Caption = 'WHT Product Posting Group';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
            TableRelation = "WHT Product Posting Group";
        }
        field(50027; "WHT Absorb Base"; Decimal)
        {
            Caption = 'WHT Absorb Base';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }
        field(50028; "WHT Entry No."; Integer)
        {
            Caption = 'WHT Entry No.';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }
        field(50030; "WHT Report Line No."; Code[20])
        {
            Caption = 'WHT Report Line No.';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }
        field(50031; "Skip WHT"; Boolean)
        {
            Caption = 'Skip WHT';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }

        field(50032; "WHT Payment"; Boolean)
        {
            Caption = 'WHT Payment';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';

            trigger OnValidate()
            var

            begin
                ReadGLSetup;
                //IF NOT GLSetup."Manual Sales WHT Calc." THEN  //PRU_RPG WHT
                "WHT Payment" := FALSE;
            end;
        }
        field(50033; "Is WHT"; Boolean)
        {
            Caption = 'Is WHT';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }
        field(50034; "Certificate Printed"; Boolean)
        {
            Caption = 'Certificate Printed';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }
        field(50035; "Interest Amount"; Decimal)
        {
            Caption = 'Interest Amount';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';

            trigger OnValidate()
            var
                CurrExchRate: Record "Currency Exchange Rate";
            begin

                IF "Currency Code" = '' THEN
                    "Interest Amount (LCY)" := "Interest Amount"
                ELSE
                    "Interest Amount (LCY)" := ROUND(
                        CurrExchRate.ExchangeAmtFCYToLCY(
                          "Posting Date", "Currency Code",
                          "Interest Amount", "Currency Factor"));
            end;
        }
        field(50036; "Interest Amount (LCY)"; Decimal)
        {
            Caption = 'Interest Amount (LCY)';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }
        field(50042; bankaccount; code[20])
        {
            TableRelation = "Bank Account";
            trigger OnValidate()
            begin
                "Bal. Account No." := bankaccount;
            end;
        }
        field(50043; entryno; Integer)
        {
            Editable = false;
        }
        field(50044; transactionID; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50045; "Shortcut dimension 9"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = field(SD9),
                                                          Blocked = CONST(false));
        }
        field(50046; "Shortcut dimension 10"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = field(SD10),
                                                          Blocked = CONST(false));
        }
        field(50047; "SD9"; code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50048; "SD10"; code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50049; "SD92"; code[30])
        {
            FieldClass = FlowField;

            Editable = false;

            CalcFormula = lookup("General Ledger Setup"."Shortcut Dimension 9");
        }
        field(50050; "SD102"; code[30])
        {
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = lookup("General Ledger Setup"."Shortcut Dimension 10");
        }
        field(50051; "Fleet Payment"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50052; "Title2"; text[200])
        {
            DataClassification = ToBeClassified;
            Caption = 'Title';
        }
        field(50053; "HCM Document No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50054; "Available Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50055; "FAGL Status"; option)
        {
            OptionMembers = "",Open,"Pending for approval",Cancelled,Approved,Rejected;
            DataClassification = ToBeClassified;
        }
        field(50056; "Preview posting"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50057; "Document Narration"; text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(50058; "Approval Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }

    var
        GLSetupRead: Boolean;
        GLSetup: Record "General Ledger Setup";
        CustText: Text[100];
        ApprovalEntry_Loc: Record "Approval Entry";
        CustRecordID: RecordId;
        Vendor_Loc: Record Vendor;


    trigger OnInsert()

    var

        batch: Record "Gen. Journal Batch";

    begin

        batch.Get(Rec."Journal Template Name", rec."Journal Batch Name");

        Rec."Fleet Payment" := batch."Fleet Payment";

    end;

    local procedure ReadGLSetup()
    begin
        IF NOT GLSetupRead THEN BEGIN
            GLSetup.GET;
            GLSetupRead := TRUE;
        END;
    end;

    trigger OnBeforeInsert()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Payment Journal", '%1', UserSetup."Access Payment Journal"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You can not create new General Journals');
        //PRU_DD 1.10
    end;

    procedure checkbudget(var Rec: Record "Gen. Journal Line")
    var
        invpos: Record "Inventory Posting Setup";
        budg: Record BudgetQuater;
        ann: Record BudgetQuater;
        item: Record item;
        purline: Record "Purchase Line";
        amt: Decimal;
        budgline: Record BudgetLines;
        Quar: option;
        postingdate: Date;
        year: code[20];
        header: Record "Purchase Header";
        accperiod: Record "Accounting Period";
        budhead: Record "OAG Budget Header";
        encumBuff: Record "Encumerance Buffer Table";
        budgname: code[30];
        DimMgt: Codeunit DimensionManagement;
        ShortcutDimensionCode: array[8] of Code[20];
        Sd2: array[8] of Code[20];
        purhead: Record "Purchase Header";
        encum: Decimal;
        purinv: Record "Purch. Inv. Header";
        purinvline: Record "Purch. Inv. Line";
        paym: Decimal;
        flag: Boolean;
        flag2: Boolean;
        flag3: Boolean;
        flag4: Boolean;
        flag5: Boolean;
        flag6: Boolean;
        flag7: Boolean;
        flag8: Boolean;
        emp: Record Employee;
        empgroup: Record "Employee Posting Group";
        budlist: Record "Budget Payment List";
        DimeSet: Record "Dimension Set Entry";
    begin
        if (Rec."Account Type" = Rec."Account Type"::Employee) or (Rec.Amount <> 0) then begin
            clear(accperiod);
            clear(year);
            clear(budgname);
            clear(Quar);

            DimMgt.GetShortcutDimensions(rec."Dimension Set ID", ShortcutDimensionCode);

            postingdate := CALCDATE('-CM', Today);
            if accperiod.Get(postingdate) then;
            year := accperiod."Code Type";

            budhead.SetRange(FinancialYear, year);
            if budhead.FindFirst() then
                budgname := budhead."Budget Name";

            Clear(amt);

            emp.Reset();

            if emp.Get(Rec."Account No.") then
                if empgroup.Get(emp."Employee Posting Group") then;

            ann.Reset();
            ann.SetRange(BudgetName, budgname);
            ann.SetRange(glacc, empgroup."Payables Account");
            ann.SetRange(Is_Supplementry, ann.Is_Supplementry::N);
            if ShortcutDimensionCode[1] <> '' then
                ann.SetRange(sd1, ShortcutDimensionCode[1]);
            if ShortcutDimensionCode[2] <> '' then
                ann.SetRange(sd2, ShortcutDimensionCode[2]);
            if ShortcutDimensionCode[3] <> '' then
                ann.SetRange(sd3, ShortcutDimensionCode[3]);
            if ShortcutDimensionCode[4] <> '' then
                ann.SetRange(sd4, ShortcutDimensionCode[4]);
            if ShortcutDimensionCode[5] <> '' then
                ann.SetRange(sd5, ShortcutDimensionCode[5]);
            if ShortcutDimensionCode[6] <> '' then
                ann.SetRange(sd6, ShortcutDimensionCode[6]);
            if ShortcutDimensionCode[7] <> '' then
                ann.SetRange(sd7, ShortcutDimensionCode[7]);
            if ShortcutDimensionCode[8] <> '' then
                ann.SetRange(sd8, ShortcutDimensionCode[8]);
            if Rec."Shortcut dimension 9" <> '' then
                ann.SetRange(sd9, "Shortcut dimension 9");
            if Rec."Shortcut dimension 10" <> '' then
                ann.SetRange(sd10, "Shortcut dimension 10");
            if ann.FindFirst() then
                ann.CalcSums(amount);
            // Error('ok');

            amt := ann.amount;

            Clear(encum);
            accperiod.Reset();
            accperiod.SetRange("Code Type", year);
            if accperiod.FindFirst() then;
            // purhead.Reset();
            // purhead.SetFilter(Status, '%1|%2|%3', purhead.Status::Released, purhead.Status::"Pending Approval", purhead.Status::"Pending Prepayment");
            // purhead.SetRange("Posting Date", accperiod."Starting Date", CalcDate('<+1Y>', accperiod."Starting Date"));
            // if purhead.FindFirst() then
            //     repeat
            encumBuff.Calc();
            encumBuff.Reset();
            encumBuff.SetRange("Posting Date", accperiod."Starting Date", CalcDate('<+1Y>', accperiod."Starting Date"));
            encumBuff.SetRange("Posting Gl", empgroup."Payables Account");
            if encumBuff.FindFirst() then
                repeat
                    flag := true;
                    flag2 := true;
                    flag3 := true;
                    flag4 := true;
                    flag5 := true;
                    flag6 := true;
                    flag7 := true;
                    flag8 := true;
                    clear(Sd2);
                    DimMgt.GetShortcutDimensions(encumBuff."Dimension Set ID", Sd2);
                    if ShortcutDimensionCode[1] <> '' then
                        if sd2[1] = ShortcutDimensionCode[1] then
                            flag := true
                        else
                            flag := false;

                    if ShortcutDimensionCode[2] <> '' then
                        if sd2[2] = ShortcutDimensionCode[2] then
                            flag2 := true
                        else
                            flag2 := false;

                    if ShortcutDimensionCode[3] <> '' then
                        if sd2[3] = ShortcutDimensionCode[3] then
                            flag3 := true
                        else
                            flag3 := false;

                    if ShortcutDimensionCode[4] <> '' then
                        if sd2[4] = ShortcutDimensionCode[4] then
                            flag4 := true
                        else
                            flag4 := false;

                    if ShortcutDimensionCode[5] <> '' then
                        if sd2[5] = ShortcutDimensionCode[5] then
                            flag5 := true
                        else
                            flag5 := false;

                    if ShortcutDimensionCode[6] <> '' then
                        if sd2[6] = ShortcutDimensionCode[6] then
                            flag6 := true
                        else
                            flag6 := false;

                    if ShortcutDimensionCode[7] <> '' then
                        if sd2[7] = ShortcutDimensionCode[7] then
                            flag7 := true
                        else
                            flag7 := false;

                    if ShortcutDimensionCode[8] <> '' then
                        if sd2[8] = ShortcutDimensionCode[8] then
                            flag8 := true
                        else
                            flag8 := false;

                    if (flag = true) and (flag2 = true) and (flag3 = true) and (flag4 = true) and (flag5 = true) and (flag6 = true) and (flag7 = true) and (flag8 = true) then begin
                        encum += encumBuff.Amount;
                    end;

                until encumBuff.Next() = 0;
            // until purhead.Next() = 0;

            Clear(paym);
            budlist.SetRange("Posting Date", accperiod."Starting Date", CalcDate('<+1Y>', accperiod."Starting Date"));
            budlist.SetRange("Posting G/L", empgroup."Payables Account");
            if budlist.FindFirst() then
                repeat
                    flag := true;
                    flag2 := true;
                    flag3 := true;
                    flag4 := true;
                    flag5 := true;
                    flag6 := true;
                    flag7 := true;
                    flag8 := true;
                    clear(Sd2);
                    DimMgt.GetShortcutDimensions(budlist."Dimension Set ID", Sd2);
                    if ShortcutDimensionCode[1] <> '' then
                        if sd2[1] = ShortcutDimensionCode[1] then
                            flag := true
                        else
                            flag := false;

                    if ShortcutDimensionCode[2] <> '' then
                        if sd2[2] = ShortcutDimensionCode[2] then
                            flag2 := true
                        else
                            flag2 := false;

                    if ShortcutDimensionCode[3] <> '' then
                        if sd2[3] = ShortcutDimensionCode[3] then
                            flag3 := true
                        else
                            flag3 := false;

                    if ShortcutDimensionCode[4] <> '' then
                        if sd2[4] = ShortcutDimensionCode[4] then
                            flag4 := true
                        else
                            flag4 := false;

                    if ShortcutDimensionCode[5] <> '' then
                        if sd2[5] = ShortcutDimensionCode[5] then
                            flag5 := true
                        else
                            flag5 := false;

                    if ShortcutDimensionCode[6] <> '' then
                        if sd2[6] = ShortcutDimensionCode[6] then
                            flag6 := true
                        else
                            flag6 := false;

                    if ShortcutDimensionCode[7] <> '' then
                        if sd2[7] = ShortcutDimensionCode[7] then
                            flag7 := true
                        else
                            flag7 := false;

                    if ShortcutDimensionCode[8] <> '' then
                        if sd2[8] = ShortcutDimensionCode[8] then
                            flag8 := true
                        else
                            flag8 := false;

                    if (flag = true) and (flag2 = true) and (flag3 = true) and (flag4 = true) and (flag5 = true) and (flag6 = true) and (flag7 = true) and (flag8 = true) then begin
                        paym += budlist.Amount;
                    end;
                until budlist.Next() = 0;
            //  Message('%1..%2..%3', amt, encum, paym);
            Rec."Available Amount" := amt - encum - paym;

        end;
    end;
}