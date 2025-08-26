codeunit 50053 AnnulCheckBudget11
{
    procedure checkbudget(var GenGen: Record "Gen. Journal Line")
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
        if (GenGen."Account Type" = GenGen."Account Type"::Employee) or (GenGen.Amount <> 0) then begin
            clear(accperiod);
            clear(year);
            clear(budgname);
            clear(Quar);

            DimMgt.GetShortcutDimensions(GenGen."Dimension Set ID", ShortcutDimensionCode);

            postingdate := CALCDATE('-CM', Today);
            if accperiod.Get(postingdate) then;
            year := accperiod."Code Type";

            budhead.SetRange(FinancialYear, year);
            if budhead.FindFirst() then
                budgname := budhead."Budget Name";

            Clear(amt);

            emp.Reset();

            if emp.Get(GenGen."Account No.") then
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
            if GenGen."Shortcut dimension 9" <> '' then
                ann.SetRange(sd9, GenGen."Shortcut dimension 9");
            if GenGen."Shortcut dimension 10" <> '' then
                ann.SetRange(sd10, GenGen."Shortcut dimension 10");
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
            GenGen."Available Amount" := amt - encum - paym;
            GenGen.Modify();
        end;
    end;
}