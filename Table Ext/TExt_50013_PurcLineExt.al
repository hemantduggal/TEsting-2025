tableextension 50013 PurcLineExt extends "Purchase Line"
{
    fields
    {
        modify("Location Code")
        {
            trigger OnAfterValidate()
            var
                itemrec: Record item;
                invepostset: Record "Inventory Posting Setup";
                farec: Record "Fixed Asset";
                fapostset: Record "FA Posting Group";
            begin
                // budgetgl();
                updatepostingacc();
            end;
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                fa: Record "Fixed Asset";
            begin
                updatepostingacc();
                // budgetgl();
                // if rec.Type = rec.Type::"Fixed Asset" then
                if fa.Get(Rec."No.") then begin
                    fa.CalcFields(Acquired);
                    if fa.Acquired = true then
                        Error('This Asset Is Already Acquired');
                    Rec."Gen. Prod. Posting Group" := fa."Gen. Prod. Posting Group";
                end;
            end;
        }
        modify("Direct Unit Cost")
        {
            trigger OnAfterValidate()
            begin
                WHTcalc(Rec);
                // if type <> type::"Fixed Asset" then

            end;
        }
        modify(Quantity)
        {
            trigger OnAfterValidate()
            begin
                updatepostingacc();
                WHTcalc(Rec);
                paid := false;
                // if type <> type::"Fixed Asset" then
                // if Rec.Quantity <> 0 then
                //     checkbudget();
            end;
        }
        modify("Line Amount")
        {
            trigger OnAfterValidate()
            begin
                // if type <> type::"Fixed Asset" then
                // if Rec.Quantity <> 0 then
                //     checkbudget();
            end;
        }
        modify("Quantity Received")
        {
            trigger OnAfterValidate()
            var
                smtp: Codeunit smtpmail;
                user: Record "User Setup";
            begin
                if user.get(UserId) then
                    smtp.sendmail('Approved : ', rec."No.", UserId, '', '', user."E-Mail", 'purchase recieved :' + Rec."No.");
            end;
        }
        field(50000; "Amount Inc VAT"; Decimal)
        {
            DataClassification = ToBeClassified;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount Including VAT';

        }
        field(50012; "WHT Business Posting Group"; Code[20])
        {
            Caption = 'WHT Business Posting Group';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
            TableRelation = "WHT Business Posting Group";
            trigger OnValidate()
            begin
                WHTcalc(Rec);
            end;
        }
        field(50013; "WHT Product Posting Group"; Code[20])
        {
            Caption = 'WHT Product Posting Group';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
            TableRelation = "WHT Product Posting Group";
        }
        field(50014; "WHT Absorb Base"; Decimal)
        {
            Caption = 'WHT Absorb Base';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }
        field(50015; "Budgeted GL"; code[40])
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Shortcut dimension 9"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(9),
                                                          Blocked = CONST(false));
        }
        field(50017; "Shortcut dimension 10"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(10),
                                                          Blocked = CONST(false));
        }
        field(50018; "SD9"; code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50019; "SD10"; code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50020; postingaccountno; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50021; "status"; code[20])
        {
        }
        field(50022; "SD3"; code[20])
        {

        }
        field(50023; "SD4"; code[20])
        {

        }
        field(50024; "WHT Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Amount Incl. WHT"; Decimal)
        {

        }
        field(50026; "Available Amount"; Decimal)
        {

        }
        field(50027; "paid"; Boolean)
        {

        }
        field(50028; "Task No"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Job Task"."Job Task No.";
        }
        field(50029; "Project No"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Job Task"."Job No.";
        }
        field(50030; "Subject of Procurement"; text[500])
        {
            DataClassification = ToBeClassified;
            // Caption = 'Subject of Procurement';
            caption = 'Document Narration';
            //h.d batch1
        }
    }
    procedure SDevent()
    var
        DimMgt: Codeunit DimensionManagement;
        ShortcutDimensionCode: array[8] of Code[20];
    begin
        DimMgt.GetShortcutDimensions(rec."Dimension Set ID", ShortcutDimensionCode);
        rec.SD3 := ShortcutDimensionCode[3];
        rec.sd4 := ShortcutDimensionCode[4]
    end;

    procedure WHTcalc(var line: Record "Purchase Line")
    var
        GenJnlLine: Record "Gen. Journal Line";
        GLReg: Record "G/L Register";
        WHTPostingSetup: Record "WHT Posting Setup";
        WHTEntry: Record "WHT Entry";
        PurchCrMemoHeader: record "Purch. Cr. Memo Hdr.";
        purchline: Record "Purchase Line";
        vatat: Decimal;
        vatwht: Decimal;
        purinvline: Record "Purch. Inv. Line";
        PRH: record "Purch. Rcpt. Header";
        PHRec: Record "Purchase Header";
        totalmt: Decimal;
        amtinwht: Decimal;
    begin
        if WHTPostingSetup.Get(Rec."WHT Business Posting Group", Rec."WHT Product Posting Group") then begin
            line."WHT Amount" := (line.Amount * WHTPostingSetup."WHT %") / 100;
            line."Amount Incl. WHT" := line.Amount;
        END;
    end;
    // insertvatwht(PurchInvHeader, TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group", vatwht);



    procedure checkbudget()
    var
        PLRec: Record "Purchase Line";
        CureAmt: Decimal;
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
        budgname: code[30];
        DimMgt: Codeunit DimensionManagement;
        ShortcutDimensionCode: array[8] of Code[20];
        Sd2: array[8] of Code[20];
        purhead: Record "Purchase Header";
        encum: Decimal;
        purinv: Record "Purch. Inv. Header";
        purinvline: Record "Purch. Inv. Line";
        encumBuff: Record "Encumerance Buffer Table";
        pylist: Record "Budget Payment List";
        paym: Decimal;
        flag: Boolean;
        flag2: Boolean;
        flag3: Boolean;
        flag4: Boolean;
        flag5: Boolean;
        flag6: Boolean;
        flag7: Boolean;
        flag8: Boolean;
    begin
        if Rec."Shortcut Dimension 1 Code" = '' then
            Error('Please Enter all dimension codes first');
        if Rec."Shortcut Dimension 2 Code" = '' then
            Error('Please Enter all dimension codes first');
        if Rec."Shortcut Dimension 9" = '' then
            Error('Please Enter all dimension codes first');
        if Rec."Shortcut Dimension 10" = '' then
            Error('Please Enter all dimension codes first');

        if rec."Document Type" <> rec."Document Type"::"Blanket Order" then begin
            clear(accperiod);
            clear(year);
            clear(budgname);
            clear(Quar);

            DimMgt.GetShortcutDimensions(rec."Dimension Set ID", ShortcutDimensionCode);
            //TestField(Rec."Location Code");
            header.get(rec."Document Type", rec."Document No.");
            // Year := DATE2DMY(header."Posting Date", 3);
            header.TestField("Posting Date");
            postingdate := CALCDATE('-CM', header."Posting Date");
            if accperiod.Get(postingdate) then;
            year := accperiod."Code Type";
            // Quar := accperiod.Quarter;

            budhead.SetRange(FinancialYear, year);
            if budhead.FindFirst() then
                budgname := budhead."Budget Name";

            // Message(budgname);

            Clear(amt);
            // budgline.Reset();
            // budgline.SetRange("Budget name", budgname);

            ann.Reset();
            ann.SetRange(BudgetName, budgname);
            ann.SetRange(glacc, Rec.postingaccountno);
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
            // purline.Reset();
            // purline.SetRange("Document No.", purhead."No.");
            // purline.SetRange(postingaccountno, Rec.postingaccountno);
            // purline.SetRange("Qty. Rcd. Not Invoiced", 0);
            encumBuff.Calc();
            encumBuff.Reset();
            encumBuff.SetRange("Posting Date", accperiod."Starting Date", CalcDate('<+1Y>', accperiod."Starting Date"));
            encumBuff.SetRange("Posting Gl", Rec.postingaccountno);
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
                        encum += encumBuff."Amount";
                    end;

                until encumBuff.Next() = 0;
            // until purhead.Next() = 0;

            Clear(paym);
            // purinv.Reset();
            // purinv.SetRange("Posting Date", accperiod."Starting Date", CalcDate('<+1Y>', accperiod."Starting Date"));
            // purinv.SetRange(Closed, true);
            // if purinv.FindFirst() then
            //     repeat
            pylist.Reset();
            pylist.SetRange("Posting Date", accperiod."Starting Date", CalcDate('<+1Y>', accperiod."Starting Date"));
            pylist.SetRange("Posting G/L", Rec.postingaccountno);
            if pylist.FindFirst() then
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
                    DimMgt.GetShortcutDimensions(pylist."Dimension Set ID", Sd2);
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
                        paym += pylist.Amount;
                    end;
                until pylist.Next() = 0;
            // until purhead.Next() = 0;
            // Message('%1..%2..%3', amt, encum, paym);

            Clear(CureAmt);
            PLRec.Reset();
            PLRec.SetRange("Document No.", Rec."Document No.");
            PLRec.SetRange(PLRec.postingaccountno, Rec.postingaccountno);
            PLRec.SetRange("Dimension Set ID", Rec."Dimension Set ID");
            PLRec.Setfilter("Line No.", '<>%1', Rec."Line No.");
            if PLRec.FindFirst() then
                repeat
                    CureAmt += PLRec."Amount Including VAT";
                until PLRec.Next() = 0;

            // Message();

            Message('%1..%2..%3..%4..%5', amt, encum, paym, CureAmt, Rec."Amount Including VAT");
            if (amt - encum - paym - CureAmt) < Rec."Amount Including VAT" then
                Error('Amount entered is more than Available Amount: %1', amt - encum - paym - CureAmt);
            /*
             if rec.Type = rec.Type::"Fixed Asset" then begin
                 Rec."Available Amount" := amt - encum - paym + CureAmt - rec."Amount Inc VAT";

                 Message('%1..%2..%3..%4..%5', amt, encum, paym, CureAmt, Rec."Amount Including VAT");
                 if (amt - encum - paym + CureAmt) < Rec."Amount Including VAT" then
                     Error('Amount entered is more than Available Amount: %1', amt - encum - paym + CureAmt);

             end

             else begin
                 */
            Rec."Available Amount" := amt - encum - paym - CureAmt;


            //      Message('%1..%2..%3..%4..%5 second', amt, encum, paym, CureAmt, Rec."Amount Including VAT");

            //    if (amt - encum - paym - CureAmt) < Rec."Amount Including VAT" then
            //      Error('Amount entered is more than Available Amount: %1', amt - encum - paym - CureAmt);

            //end;
            // invpos.Reset();
            // if rec.Type = rec.Type::Item then
            //     if item.Get(Rec."No.") then begin
            //         invpos.get(Rec."Location Code", item."Inventory Posting Group");
            //         budg.Reset();
            //         budg.SetRange(BudgetName, budgname);
            //         budg.SetRange(glacc, invpos."Inventory Account");
            //         if Rec."Shortcut Dimension 1 Code" <> '' then
            //             budg.SetRange(programcode, rec."Shortcut Dimension 1 Code");
            //         if Rec."Shortcut Dimension 2 Code" <> '' then
            //             budg.SetRange(directorate, rec."Shortcut Dimension 2 Code");
            //         if budg.FindSet() then
            //             repeat
            //                 if budg.Quater = budg.Quater::Q1 then
            //                     amt += budg.amount;
            //                 if budg.Quater = budg.Quater::Q2 then
            //                     amt += budg.amount;
            //                 if budg.Quater = budg.Quater::Q3 then
            //                     amt += budg.amount;
            //                 if budg.Quater = budg.Quater::Q4 then
            //                     amt += budg.amount;
            //             until budg.Next() = 0;
            //     end;
            // if rec.Type = rec.Type::"G/L Account" then begin
            //     budg.Reset();
            //     budg.SetRange(budgetname, budgname);
            //     budg.SetRange(glacc, rec."No.");
            //     if Rec."Shortcut Dimension 1 Code" <> '' then
            //         budg.SetRange(programcode, rec."Shortcut Dimension 1 Code");
            //     if Rec."Shortcut Dimension 2 Code" <> '' then
            //         budg.SetRange(directorate, rec."Shortcut Dimension 2 Code");
            //     if budg.FindSet() then
            //         repeat
            //             if budg.Quater = budg.Quater::Q1 then
            //                 amt += budg.amount;
            //             if budg.Quater = budg.Quater::Q2 then
            //                 amt += budg.amount;
            //             if budg.Quater = budg.Quater::Q3 then
            //                 amt += budg.amount;
            //             if budg.Quater = budg.Quater::Q4 then
            //                 amt += budg.amount;
            //         until budg.Next() = 0;
            // end;



        end;
    end;

    trigger OnInsert()
    var
        glsetup: record "General Ledger Setup";
    begin
        glsetup.get();
        rec.SD9 := glsetup."Shortcut Dimension 9";
        rec.SD10 := glsetup."Shortcut Dimension 10";
    end;

    procedure updatepostingacc()
    var
        itemrec: Record item;
        invepostset: Record "General Posting Setup";
        farec: Record "FA Depreciation Book";
        fapostset: Record "FA Posting Group";
    begin
        if rec.Type = rec.Type::Item then begin
            if itemrec.get(rec."No.") then
                if invepostset.get(Rec."Gen. Bus. Posting Group", Rec."Gen. Prod. Posting Group") then
                    rec.postingaccountno := invepostset."Purch. Account";
        end else if rec.type = rec.type::"G/L Account" then
                rec.postingaccountno := rec."No."
        else
            if rec.Type = rec.Type::"Fixed Asset" then begin
                farec.setrange("FA No.", rec."No.");
                if farec.FindFirst() then begin
                    fapostset.SetRange(Code, FARec."FA Posting Group");
                    if fapostset.FindFirst() then
                        rec.postingaccountno := fapostset."Acquisition Cost Account";
                end;
            end;
    end;

    procedure budgetgl()
    var
        invesetup: Record "Inventory Posting Setup";
        fagroup: Record "FA Posting Group";
    begin
        if Rec.Type = rec.Type::"G/L Account" then
            rec."Budgeted GL" := rec."No.";
        if Rec.Type = rec.Type::Item then
            if (Rec."Location Code" <> '') and (Rec."Posting Group" <> '') then
                if invesetup.get(Rec."Location Code", Rec."Posting Group") then
                    Rec."Budgeted GL" := invesetup."Inventory Account";
        if Rec.Type = rec.Type::"G/L Account" then
            if (Rec."Location Code" <> '') and (Rec."Posting Group" <> '') then
                if fagroup.get(Rec."Posting Group") then
                    Rec."Budgeted GL" := fagroup."Acquisition Cost Account";
    end;

    var
        myInt: Integer;
}