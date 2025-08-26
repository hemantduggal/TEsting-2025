pageextension 50118 reqtoapprov extends "Requests to Approve"
{
    layout
    {
        modify(ToApprove)
        {
            Visible = false;
        }

        modify(Amount)
        {
            Visible = false;
        }
        // modify("Amount (LCY)")
        // {
        //     Visible = false;
        // }
        addafter(ToApprove)
        {
            field("Document Type"; Rec."Document Type")
            {
                ApplicationArea = all;
            }
        }
        addafter("Due Date")
        {
            field("Vendor Name"; Rec."Vendor Name")
            {
                ApplicationArea = all;
            }
            field("Total Amount"; Rec."Total Amount")
            {
                ApplicationArea = all;
            }
            field("Total Amount (Inc. Vat)"; Rec."Total Amount (Inc. Vat)")
            {
                ApplicationArea = all;
            }
            field("Vat Amount"; Rec."Vat Amount")
            {
                ApplicationArea = all;
            }
            field("WHT Amount"; Rec."WHT Amount")
            {
                ApplicationArea = all;
            }
        }
    }
    actions
    {
        modify(Reject)
        {
            trigger OnBeforeAction()
            var
                appvalcomment: Record "Approval Comment Line";
            begin
                appvalcomment.Reset();
                appvalcomment.SetRange("Table ID", Rec."Table ID");
                appvalcomment.SetRange("Record ID to Approve", Rec."Record ID to Approve");
                if not appvalcomment.FindFirst() then
                    Error('You need to add comment First');
            end;

            trigger OnAfterAction()
            var
                myInt: Integer;
                entry: Record "Approval Entry";
                entry1: Record "Approval Entry";
                wrkflow: Record "Workflow User Group Member";
                entryno: Integer;
                bnk: Record "Vendor Bank Account";
                recr: RecordRef;
                fabatch: Record "FA Reclass. Journal Batch";
                genjnlbatch: Record "Gen. Journal Batch";
                vend: Record Vendor;
                restr: Record "Restricted Record";
                it: record Item;
                items: Record item;
                glbatch: record "Gen. Journal Batch";
                gl: record "Gen. Journal Line";
                appvalcomment: Record "Approval Comment Line";
                t: record 281;


            begin


                if rec."Table ID" = 23 then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(vend);
                    vend.Status := vend.Status::Open;
                    vend.Modify();
                end;
                if rec."Table ID" = 288 then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(bnk);
                    bnk.Status := bnk.Status::Open;
                    bnk.Modify();
                end;
                if rec."Table ID" = 232 then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(genjnlbatch);
                    genjnlbatch.Status := genjnlbatch.Status::Open;
                    genjnlbatch."BOU Transaction Type" := genjnlbatch."BOU Transaction Type";
                    gl.Reset();
                    gl.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                    gl.SetRange("Journal Batch Name", genjnlbatch.Name);
                    if gl.findfirst then
                        repeat
                            gl."Preview posting" := false;
                        until gl.Next() = 0;
                    gl.Modify();
                    genjnlbatch.Modify();
                    // recr.SetTable(gl);
                    // gl."Preview posting" := false;
                    // gl.Modify();
                    restr.Reset();
                    restr.SetRange("Record ID", Rec."Record ID to Approve");
                    if restr.FindFirst() then
                        restr.Delete();
                end;
                if rec."Table ID" = 81 then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(gl);
                    Message('hell');
                    gl."Preview posting" := false;
                    gl.Modify();
                end;
                if rec."Table ID" = 5623 then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(fabatch);
                    fabatch.Status := fabatch.Status::Open;

                    fabatch.Modify();
                end;
                if rec."Table ID" = 232 then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(glbatch);
                    glbatch.Status := glbatch.Status::Open;
                    glbatch.Modify();
                end;
                if rec."Table ID" = 281 then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(gl);
                    gl.Status := gl.Status::Open;
                    gl."FAGL Status" := gl."FAGL Status"::Open;
                    gl.Modify();
                end;

                appvalcomment.Reset();
                appvalcomment.SetRange("Table ID", Rec."Table ID");
                appvalcomment.SetRange("Record ID to Approve", Rec."Record ID to Approve");
                if appvalcomment.FindFirst() then
                    appvalcomment.delete;
            end;
        }
        modify(Approve)
        {
            trigger OnBeforeAction()
            begin
                if Rec."Table ID" = Database::"Gen. Journal Batch" then begin
                    if not Confirm('Do you want to proceed approving ', true) then begin
                        Error('');
                    end;
                end else begin
                    if not Confirm('Do you want to proceed approving this document', true) then begin
                        Error('');
                    end;
                end;
            end;

            trigger OnAfterAction()
            var
                PRH: Record "Purch. Rcpt. Header";
                PHRec: record "Purchase Header";
                WHTAmt: Decimal;
                vatWHTAMt: decimal;
                lineno1: Integer;
                PIL3: record "Purch. Inv. Line";
                PIL2: record "Purch. Inv. Line";
                PIL1: record "Purch. Inv. Line";
                WHTPostingSetup: Record "WHT Posting Setup";
                nextdate: date;
                monthstr: Text;
                yearstr: text;
                daystr: Text;
                batchNO: Integer;
                WHTPos: Record "WHT Posting Setup";
                VenodrRec: Record Vendor;
                Genledset: Record "General Ledger Setup";
                VenPostGr: Record "Vendor Posting Group";
                GenJnlPostLine: Codeunit 12;
                GLAcc: Record Vendor;
                GenLine1: Record 81;
                GenLine: Record 81;
                PILRec: Record "Purch. Inv. Line";
                myInt: Integer;
                entry: Record "Approval Entry";
                entry1: Record "Approval Entry";
                wrkflow: Record "Workflow User Group Member";
                entryno: Integer;
                batch: Record "Gen. Journal Batch";
                bnk: Record "Vendor Bank Account";
                recr: RecordRef;
                faset: Record "FA Setup";
                fabatch: Record "FA Reclass. Journal Batch";
                genjnlsetup: Record "General Ledger Setup";
                genjnlbatch: Record "Gen. Journal Batch";
                item: Record Item;
                postgenjnl: codeunit "Gen. Jnl.-Post Batch";
                genjnlline: Record "Gen. Journal Line";
                genjnlline1: Record "Gen. Journal Line";
                vend: Record Vendor;
                reverseentyr: page "Reverse Entries";
                vend1: Record Vendor;
                wht: Record "WHT Entry";
                eft: Codeunit genjnlline;
                gnjlline2: Record "Gen. Journal Line";
                cod: Codeunit 50045;
                vendbnk: Record "Vendor Bank Account";
                genjnl1: Record "Gen. Journal Line" temporary;
                // EDMSLin1: DotNet PGP_EncryptionCode;//vs
                // wht: Record "WHT Entry";
                genbatch: Record "Gen. Journal Batch";
                // vend: Record Vendor;
                data: Text[2000];
                maindata: BigText;
                TempFile: File;
                NewStream: InsTream;
                ToFileName: text[2000];
                encr: Codeunit "Base64 Convert";
                range: Integer;
                log: Record "EFT Logs";
                ent1: Integer;
                eftsetup: Record "EFT Setup";
                outStream: OutStream;
                bnk1: Record "Bank Account";
                zero: Text;
                i: Integer;
                coun: Integer;
                vendbank: Record "Vendor Bank Account";
                pymcode: Text;
                excelbuff: Record "Excel Buffer" temporary;
                name: Text;
                emp: Record Employee;
                zeroDate: text;
                usersetup: Record "User Setup";
                zeroMonth: text;
                NoSeriesMgt: Codeunit NoSeriesManagement;
                FilePath3: Text;
                genledsetp: Record "General Ledger Setup";
                noser: Code[20];
                instr: InStream;
                mailsend: Codeunit smtpmail;
                attchmnt: Codeunit "Temp Blob";
                outstr: OutStream;
                GenJournalLine: Record 81;
                TxtBuilder: TextBuilder;
                WorkFlowUserGrou: Record "Workflow User Group Member";
                SeqNo: Decimal;
                BenName: Text[100];
                ph: Record "Purchase Header";
                user: record User;
                reqhead: Record "Approval Entry requistion";
                smtp: Codeunit smtpmail;
                budpay: Record "Budget Payment List";
                budpay1: Record "Budget Payment List";
                entry5: Integer;
                purchinv: record "Purch. Inv. Header";
                purchinv1: record "Purch. Inv. Header";
                fare: record "FA Reclass. Journal Line";
                fare1: record "FA Reclass. Journal Line";
                it: record Item;
                items: Record item;
                item1: record Item;
                glbatch: record "Gen. Journal Batch";
                glbatch1: record "Gen. Journal Batch";

                gl: record "Gen. Journal Line";
                bud: record reallocationquater;
                bud1: record reallocationquater;
                notif: Record "Notification Matrix";
                lines: Record reallocationquater;
                reallobatch: record "Reallocation Batch";
                reallobatch1: record "Reallocation Batch";

                annual: Record BudgetQuater;
                annual1: record AnnualBudgetQuater;
                head: Record "OAG Budget Header";
                PurchaseHeader: record "Purchase Header";

                lineno: Integer;
                vendledg1: record "Vendor Ledger Entry";
                vends: record "Vendor Ledger Entry";
                banks: record "Bank Account Ledger Entry";
                bank1: record "Bank Account Ledger Entry";
                EftexcelGen: record "EFT Excel Generation";
                bank: record "Bank Account";
                ent2: integer;
                userset: record "User Setup";
                pih: record "Purch. Inv. Header";

            begin
                if rec."Table ID" = Database::"Purchase Header" then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(ph);
                    PurchaseHeader.Reset();
                    PurchaseHeader.SetRange("No.", ph."No.");
                    if PurchaseHeader.findfirst then begin
                        userset.Reset();
                        Message('%1..%2', userset."E-Mail", PurchaseHeader.ContractorApprover);
                        if userset.get(PurchaseHeader.ContractorApprover) then;
                        smtp.SendPOApprovalNotification(PurchaseHeader, rec."approver ID", Format(rec."Document Type"), rec."Document No.", rec."Sender ID", userset."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        Message('Ok mail sent ');

                    end;
                end;

                if rec."Table ID" = Database::Item then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(items);
                    item1.Reset();
                    item1.SetRange("No.", items."No.");
                    if item1.findfirst then begin
                        // message('After enter %1', item1."No.");
                        item1.Status := item1.Status::Approved;
                        item1.Modify();
                    end;
                end;

                if rec."Table ID" = Database::"Reallocation Batch" then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(reallobatch1);
                    reallobatch.Reset();


                    reallobatch.SetRange(batchname, reallobatch1.BatchName);
                    if reallobatch.findfirst then;
                    bud1.Reset();
                    bud1.SetRange("Batch Name", reallobatch1.BatchName);
                    // if bud1.findfirst then;
                    if bud1.FindSet() then begin
                        repeat
                            head.Reset();
                            head.SetRange("Budget Name", reallobatch1.BatchName);
                            if head.FindFirst() then begin
                                head.BudgetStatus := head.BudgetStatus::"Revised Budget";
                                head.Modify();
                            end;
                            clear(lineno);
                            annual1.Reset();
                            if annual1.FindLast() then
                                lineno := annual1."Entry No.";
                            annual1.Reset();
                            annual1."Entry No." := lineno + 1;
                            annual1.BudgetName := bud1.BudgetName;
                            annual1.BudgetStatus := annual1.BudgetStatus::"Revised Budget";
                            annual1.glacc := bud1.glacc;
                            annual1.Quater := bud1.Quater;
                            annual1.amount := -bud1.amount;
                            annual1.isreallocated := true;
                            annual1.Is_Supplementry := annual1.Is_Supplementry::Y;
                            //old Shor 1 to 19
                            //
                            annual1.sd1 := bud1.OldSd1;
                            annual1.sd2 := bud1.OldSd2;
                            annual1.sd3 := bud1.OldSd3;
                            annual1.sd4 := bud1.OldSd4;
                            annual1.sd5 := bud1.OldSd5;
                            annual1.sd6 := bud1.OldSd6;
                            annual1.sd7 := bud1.OldSd7;
                            annual1.sd8 := bud1.OldSd8;
                            annual1.sd9 := bud1.OldSd9;
                            annual1.sd10 := bud1.OldSd10;
                            annual1.Insert();
                            annual1.Reset();
                            annual1."Entry No." := lineno + 2;
                            annual1.BudgetName := bud1.BudgetName;
                            annual1.BudgetStatus := annual1.BudgetStatus::"Revised Budget";
                            annual1.glacc := bud1.newglacc;
                            annual1.Quater := bud1.newquater;
                            annual1.amount := bud1.amount;
                            annual1.isreallocated := true;
                            annual1.Is_Supplementry := annual1.Is_Supplementry::Y;
                            //NEW Shor 1 to 19
                            //
                            annual1.sd1 := bud1.NewSd1;
                            annual1.sd2 := bud1.NewSd2;
                            annual1.sd3 := bud1.NewSd3;
                            annual1.sd4 := bud1.NewSd4;
                            annual1.sd5 := bud1.NewSd5;
                            annual1.sd6 := bud1.NewSd6;
                            annual1.sd7 := bud1.NewSd7;
                            annual1.sd8 := bud1.NewSd8;
                            annual1.sd9 := bud1.NewSd9;
                            annual1.sd10 := bud1.NewSd10;
                            annual1.Insert();
                            bud1.Delete();
                        until bud1.Next() = 0;

                        Message('Done Posting');
                        reallobatch.Status := reallobatch.Status::Open;
                        reallobatch.Modify();
                    end;

                    // message('After enter %1', item1."No.");;;;

                    if notif.get then;
                    // message('ok');
                    if rec."Sequence No." = 1 then begin
                        Message(notif."Budget Reallocation To1");
                        if notif."Budget Reallocation To1" <> '' then
                            smtp.sendforapprovedBudget(userid, rec."Document No.", reallobatch1.BatchName, entry."Approver ID", notif."Budget Reallocation To1", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', rec.amount);
                        Message('%1 To1', notif."Budget Reallocation To1");
                        if notif."Budget Reallocation cc1" <> '' then
                            smtp.sendforapprovedBudget(userid, rec."Document No.", reallobatch1.BatchName, entry."Approver ID", notif."Budget Reallocation cc1", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', rec.amount);
                        Message('%1 cc1', notif."Budget Reallocation cc1");
                        if notif."Budget Reallocation cc2" <> '' then
                            smtp.sendforapprovedBudget(userid, rec."Document No.", reallobatch1.BatchName, entry."Approver ID", notif."Budget Reallocation cc2", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', rec.amount);
                        Message('%1 cc2', notif."Budget Reallocation cc2");
                        if notif."Budget Reallocation cc3" <> '' then
                            smtp.sendforapprovedBudget(userid, rec."Document No.", reallobatch1.BatchName, entry."Approver ID", notif."Budget Reallocation cc3", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', rec.amount);
                        Message('%1 cc31', notif."Budget Reallocation CC3");
                        userset.Reset();
                        if userset.get(rec."Sender ID") then
                            smtp.sendforapprovedBudget(userid, rec."Document No.", reallobatch1.BatchName, entry."Approver ID", userset."E-Mail", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', rec.amount);
                        Message('sender ko gyi 2nd jgh..%1', userset."E-Mail");
                    end;
                end;
                if rec."Table ID" = Database::reallocationquater then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(bud);
                    bud1.Reset();
                    bud1.setrange("line No.", bud."line No.");
                    bud1.SetRange("Batch Name", bud."Batch Name");
                    if bud1.findfirst then;

                    // message('After enter %1', item1."No.");;;;


                    if bud1.FindSet() then begin
                        repeat
                            head.Reset();
                            head.SetRange("Budget Name", bud1.BudgetName);
                            if head.FindFirst() then begin
                                head.BudgetStatus := head.BudgetStatus::"Revised Budget";
                                head.Modify();
                            end;
                            clear(lineno);
                            annual.Reset();
                            if annual.FindLast() then
                                lineno := annual."Entry No.";
                            annual.Reset();
                            annual."Entry No." := lineno + 1;
                            annual.BudgetName := bud1.BudgetName;
                            annual.BudgetStatus := annual.BudgetStatus::"Revised Budget";
                            annual.glacc := bud1.glacc;
                            annual.Quater := bud1.Quater;
                            annual.amount := -bud1.amount;
                            annual.isreallocated := true;
                            annual.Is_Supplementry := annual.Is_Supplementry::N;
                            annual.Insert();
                            annual.Reset();
                            annual."Entry No." := lineno + 2;
                            annual.BudgetName := bud1.BudgetName;
                            annual.BudgetStatus := annual.BudgetStatus::"Revised Budget";
                            annual.glacc := bud1.newglacc;
                            annual.Quater := bud1.newquater;
                            annual.amount := bud1.amount;
                            annual.isreallocated := true;
                            annual.Is_Supplementry := annual.Is_Supplementry::N;
                            annual.Insert();
                        // bu.Delete();
                        until bud1.Next() = 0;
                        Message('Posting Done');
                    end;
                    // bud1."Approval Status" := bud1."Approval Status"::Approved;
                    // bud1.Modify();

                end;



                if rec."Table ID" = Database::Vendor then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(vend);
                    vend1.Reset();
                    vend1.SetRange("No.", vend."No.");
                    if vend1.FindFirst() then begin
                        vend1.Status := vend1.Status::Approved;
                        if vend1.Modify() then begin
                            vendbnk.Reset();
                            vendbnk.SetRange("Vendor No.", vend."No.");
                            if vendbnk.FindFirst() then
                                repeat
                                    vendbnk.Status := vendbnk.Status::Released;
                                    vendbnk.Modify();
                                until vendbnk.Next() = 0;
                        end;
                    end;
                end;


                if rec."Table ID" = 281 then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(gl);
                    gl.Status := gl.Status::Open;
                    gl."FAGL Status" := gl."FAGL Status"::Open;
                    gl.Modify();
                end;

                if rec."Table ID" = 5623 then begin
                    faset.get();
                    // rec.Status := rec.Status::Approved;
                    // rec."Last Date-Time Modified" := CurrentDateTime;
                    // rec."Last Modified By User ID" := UserId;
                    // rec.Modify();
                    wrkflow.SetRange("Workflow User Group Code", faset."Reclassification User Group");
                    wrkflow.SetRange("Sequence No.", rec."Sequence No." + 1);
                    if wrkflow.FindFirst() then begin
                        entry.Reset();
                        if entry.FindLast() then
                            entryno := entry."Entry No.";
                        entry.Reset();
                        entry.Init();
                        entry."Entry No." := entryno + 1;
                        entry."Table ID" := 5623;
                        entry."Document Type" := entry."Document Type"::Payment;
                        entry."Document No." := Rec."Document No.";
                        entry."Sequence No." := wrkflow."Sequence No.";
                        entry."Approval Code" := 'MS-FARCAPW-01';
                        entry."Sender ID" := rec."Sender ID";
                        entry."Approver ID" := wrkflow."User Name";
                        entry.Status := entry.Status::Open;
                        entry."Date-Time Sent for Approval" := rec."Date-Time Sent for Approval";
                        entry."Record ID to Approve" := rec."Record ID to Approve";
                        entry1.Reset();
                        entry1.SetRange("Record ID to Approve", rec."Record ID to Approve");
                        entry1.SetRange(Status, entry1.Status::Open);
                        if not entry1.FindFirst() then begin
                            if entry.Insert() then
                                Message('Done');
                        end;
                    end
                    else begin
                        recr := rec."Record ID to Approve".GetRecord();
                        recr.SetTable(fabatch);
                        fabatch.Status := fabatch.Status::Approved;
                        fabatch.Modify();
                    end;
                end; //fareclass\
                if Rec."Table ID" = 232 then begin
                    //     Clear(recr);
                    //     recr := Rec."Record ID to Approve".GetRecord();
                    //     recr.SetTable(genjnlbatch);
                    //     genjnlsetup.get();
                    Clear(SeqNo);
                    WorkFlowUserGrou.RESET;
                    WorkFlowUserGrou.SETCURRENTKEY("Workflow User Group Code", "Sequence No.", "User Name");
                    WorkFlowUserGrou.ASCENDING;
                    WorkFlowUserGrou.SETRANGE("Workflow User Group Code", 'PAYMENT JOURNAL');
                    WorkFlowUserGrou.SETFILTER("Sequence No.", '<>%1', 0);
                    IF WorkFlowUserGrou.FINDLAST THEN;
                    SeqNo := WorkFlowUserGrou."Sequence No.";
                    IF UserId = WorkFlowUserGrou."User Name" THEN begin
                        // Error('%1..%2', Rec."Sequence No.", SeqNo);
                        recr := rec."Record ID to Approve".GetRecord();
                        recr.SetTable(genjnlbatch);
                        batch.Reset();
                        batch.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                        batch.SetRange(Name, genjnlbatch.Name);
                        if batch.FindFirst() then begin
                            batch.Status := batch.Status::Open;
                            batch."BOU Transaction Type" := rec."BOU Transaction Type";
                            batch.Modify();
                        end;
                        recr.SetTable(genjnlbatch);
                        //
                        // IF UserId = WorkFlowUserGrou."User Name" THEN BEGIN                        // Error('%1..%2', Rec."Sequence No.", SeqNo);

                        genjnlline.Reset();
                        genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                        genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
                        genjnlline.SetRange("Account Type", genjnlline."Account Type"::Employee);
                        if genjnlline.FindFirst() then begin
                            emp.Reset();
                            if emp.get(genjnlline."Account No.") then;
                            smtp.sendforapprovedEmployee(emp.FullName(), emp."E-Mail", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', genjnlline.Amount, genjnlline.Description, rec."Document No.", rec."Approver ID");

                        end;

                        genjnlline.Reset();
                        genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                        genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
                        if genjnlline.FindFirst() then begin
                            repeat
                                genjnlline."FAGL Status" := genjnlline."FAGL Status"::Approved;
                                if genjnlline."Applies-to Doc. Type" IN [genjnlline."Applies-to Doc. Type"::"WHT entry", genjnlline."Applies-to Doc. Type"::"Vat WHT entry"] then begin //S.M
                                    wht.Reset();
                                    wht.Get(genjnlline.entryno);
                                    wht.TestField(Closed, false);
                                    wht.Closed := true;
                                    wht."Remaining Unrealized Amount" := 0;
                                    wht."Approval Date" := Today;
                                    wht.Modify();

                                    Clear(entry5);
                                    budpay.Reset();
                                    if budpay.FindLast() then
                                        entry5 := budpay."Entry No.";

                                    //   Message('%1..%2', wht.Amount, wht."Document No.");
                                    //Prepay
                                    PIL1.Reset();
                                    PIL1.SetRange("Document No.", wht."Document No.");
                                    PIL1.SetRange(PIL1."Prepayment Line", true);
                                    if PIL1.FindFirst() then begin
                                        Clear(lineno1);
                                        PILRec.Reset();
                                        PILRec.SetRange("Document No.", wht."Document No.");
                                        PILRec.SetFilter(postingaccountno, '<>%1', '');
                                        PILRec.SetRange(PILRec."Prepayment Line", false);
                                        if PILRec.FindFirst() then
                                            repeat
                                                Clear(entry5);
                                                budpay.Reset();
                                                if budpay.FindLast() then
                                                    entry5 := budpay."Entry No.";

                                                budpay.Reset();
                                                budpay.Init();
                                                budpay."Entry No." := entry5 + 1;
                                                budpay."Payment Type" := budpay."Payment Type"::Vendor;
                                                budpay."Account No." := genjnlline."Account No.";
                                                // budpay."Account Name" := genjnlline.
                                                if GLAcc.Get(genjnlline."Account No.") then;
                                                budpay."Account Name" := GLAcc.Name;
                                                budpay."Invoice number" := genjnlline."Applies-to Doc. No.";
                                                budpay.Description := genjnlline.Description;
                                                // if genjnlline."Document Type" = genjnlline."Document Type"::Payment then
                                                budpay."Document Narration" := genjnlline.Description;
                                                // else   
                                                pih.Reset();
                                                if pih.get(pilrec."Document No.") then;
                                                WHTPostingSetup.Reset();
                                                WHTPostingSetup.SetRange("WHT Business Posting Group", PILRec."WHT Business Posting Group");
                                                WHTPostingSetup.SetRange("WHT Product Posting Group", PILRec."WHT Product Posting Group");
                                                if WHTPostingSetup.FindFirst() then begin
                                                    if pih."Currency Code" = 'UGX' then begin
                                                        If genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"Vat WHT entry" then begin
                                                            Clear(vatWHTAMt);
                                                            PRH.Reset();
                                                            PRH.SetRange("No.", PILRec."Receipt No.");
                                                            if PRH.FindFirst() then begin
                                                                PHRec.Reset();
                                                                PHRec.SetRange("No.", PRH."Order No.");
                                                                if PHRec.FindFirst() then
                                                                    vatWHTAMt := ((PILRec."Amount Including VAT" - PILRec."VAT Base Amount") * PHRec."Prepayment %") / 100;
                                                            END;
                                                            budpay.Amount := ABS(Round((((PILRec."Amount Including VAT" - PILRec."VAT Base Amount") - vatWHTAMt) * 1) / 3, 0.01, '>'));

                                                        end;
                                                        if genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"WHT entry" then begin
                                                            // Message('%1..%2..%3', purinvline."Amount Including VAT", VatWhtAMt, vatwht);
                                                            Clear(WHTAmt);
                                                            PRH.Reset();
                                                            PRH.SetRange("No.", PILRec."Receipt No.");
                                                            if PRH.FindFirst() then begin
                                                                PHRec.Reset();
                                                                PHRec.SetRange("No.", PRH."Order No.");
                                                                if PHRec.FindFirst() then begin
                                                                    WHTAmt := (PILRec."Line Amount" * PHRec."Prepayment %") / 100;
                                                                    //       Message('%1..%2', WHTAmt, PHRec."Prepayment %");
                                                                END;
                                                            END;

                                                            budpay.Amount := ABS(Round(((PILRec."Line Amount" - ABS(WHTAmt)) * WHTPostingSetup."WHT %") / 100, 0.01, '>'));
                                                            //S.M
                                                        END;
                                                    END ELSE begin
                                                        If genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"Vat WHT entry" then begin
                                                            Clear(vatWHTAMt);
                                                            PRH.Reset();
                                                            PRH.SetRange("No.", PILRec."Receipt No.");
                                                            if PRH.FindFirst() then begin
                                                                PHRec.Reset();
                                                                PHRec.SetRange("No.", PRH."Order No.");
                                                                if PHRec.FindFirst() then
                                                                    vatWHTAMt := ((PILRec."Amount Including VAT" / PIH."Currency Factor" - PILRec."VAT Base Amount" / PIH."Currency Factor") * PHRec."Prepayment %") / 100;
                                                            END;

                                                            budpay.Amount := Round((((PILRec."Amount Including VAT" / PIH."Currency Factor" - PILRec."VAT Base Amount" / PIH."Currency Factor") - vatWHTAMt) * 1) * 3, 0.01, '>');
                                                        end;
                                                        if genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"WHT entry" then Begin
                                                            // Message('%1..%2..%3', purinvline."Amount Including VAT", VatWhtAMt, vatwht);
                                                            Clear(WHTAmt);
                                                            PRH.Reset();
                                                            PRH.SetRange("No.", PILRec."Receipt No.");
                                                            if PRH.FindFirst() then begin
                                                                PHRec.Reset();
                                                                PHRec.SetRange("No.", PRH."Order No.");
                                                                if PHRec.FindFirst() then
                                                                    WHTAmt := ((PILRec."Line Amount" / PIH."Currency Factor") * PHRec."Prepayment %") / 100;
                                                            END;
                                                            budpay.Amount := Round((((PILRec."Line Amount" / PIH."Currency Factor") - WHTAmt) * WHTPostingSetup."WHT %") * 100, 0.01, '>');
                                                            //S.M
                                                        END;
                                                    END;
                                                END;

                                                //  budpay.Amount := ABS(wht.Amount); //S.M
                                                budpay."Dimension Set ID" := genjnlline."Dimension Set ID";
                                                budpay."Document No." := genjnlline."Document No.";
                                                budpay."Posting Date" := genjnlline."Posting Date";

                                                budpay."Posting G/L" := PILRec.postingaccountno;
                                                budpay.SD9 := genjnlline."Shortcut dimension 9";
                                                budpay.SD10 := genjnlline."Shortcut dimension 10";
                                                budpay."Refrence Entry No." := genjnlline.entryno;
                                                budpay.Insert();
                                            until PILRec.Next() = 0;
                                    END ELSE BEGIN
                                        PILRec.Reset();
                                        PILRec.SetRange("Document No.", wht."Document No.");
                                        PILRec.SetFilter(postingaccountno, '<>%1', '');
                                        if PILRec.FindFirst() then
                                            repeat
                                                Clear(entry5);
                                                budpay.Reset();
                                                if budpay.FindLast() then
                                                    entry5 := budpay."Entry No.";

                                                budpay.Reset();
                                                budpay.Init();
                                                budpay."Entry No." := entry5 + 1;
                                                budpay."Payment Type" := budpay."Payment Type"::Vendor;
                                                budpay."Account No." := genjnlline."Account No.";
                                                // budpay."Account Name" := genjnlline.
                                                if GLAcc.Get(genjnlline."Account No.") then;
                                                budpay."Account Name" := GLAcc.Name;
                                                budpay."Invoice number" := genjnlline."Applies-to Doc. No.";
                                                budpay.Description := genjnlline.Description;
                                                // if genjnlline."Document Type" = genjnlline."Document Type"::Payment then
                                                budpay."Document Narration" := genjnlline.Description;
                                                // else
                                                pih.Reset();
                                                if pih.get(pilrec."Document No.") then;
                                                WHTPostingSetup.Reset();
                                                WHTPostingSetup.SetRange("WHT Business Posting Group", PILRec."WHT Business Posting Group");
                                                WHTPostingSetup.SetRange("WHT Product Posting Group", PILRec."WHT Product Posting Group");
                                                if WHTPostingSetup.FindFirst() then begin
                                                    if pih."Currency Code" = 'UGX' then begin
                                                        If genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"Vat WHT entry" then begin
                                                            budpay.Amount := Round(((PILRec."Amount Including VAT" - PILRec."VAT Base Amount") * 1) / 3, 0.01, '>');

                                                        end;
                                                        if genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"WHT entry" then
                                                            // Message('%1..%2..%3', purinvline."Amount Including VAT", VatWhtAMt, vatwht);

                                                            budpay.Amount := Round((PILRec."Line Amount" * WHTPostingSetup."WHT %") / 100, 0.01, '>');
                                                        //S.M
                                                    END ELSE begin
                                                        If genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"Vat WHT entry" then begin
                                                            budpay.Amount := Round(((PILRec."Amount Including VAT" / PIH."Currency Factor" - PILRec."VAT Base Amount" / PIH."Currency Factor") * 1) * 3, 0.01, '>');
                                                        end;
                                                        if genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"WHT entry" then
                                                            // Message('%1..%2..%3', purinvline."Amount Including VAT", VatWhtAMt, vatwht);

                                                            budpay.Amount := Round((PILRec."Line Amount" / PIH."Currency Factor" * WHTPostingSetup."WHT %") * 100, 0.01, '>');
                                                        //S.M
                                                    end;
                                                END;
                                                //  budpay.Amount := ABS(wht.Amount); //S.M
                                                budpay."Dimension Set ID" := genjnlline."Dimension Set ID";
                                                budpay."Document No." := genjnlline."Document No.";
                                                budpay."Posting Date" := genjnlline."Posting Date";
                                                budpay."Posting G/L" := PILRec.postingaccountno;
                                                budpay.SD9 := genjnlline."Shortcut dimension 9";
                                                budpay.SD10 := genjnlline."Shortcut dimension 10";
                                                budpay."Refrence Entry No." := genjnlline.entryno;
                                                budpay.Insert();
                                                //yha
                                                //h.d eft
                                                Clear(ent2);
                                                EftexcelGen.Reset();
                                                if EftexcelGen.FindLast() then begin
                                                    ent2 := EftexcelGen."Entry No.";
                                                    message('ok 10');
                                                    // EftexcelGen.Reset();
                                                    EftexcelGen.Init();
                                                    EftexcelGen."Entry No." := ent2 + 1;
                                                    EftexcelGen.Insert();
                                                    EftexcelGen."PA Debit account" := genjnlline."Account No.";
                                                    EftexcelGen."Originator Reference" := genjnlline."Document No.";
                                                    EftexcelGen."Acc no" := genjnlline."Bal. Account No.";//for acc number
                                                    EftexcelGen."INV no" := GenLine."Applies-to Doc. No.";//for inv no 
                                                    EftexcelGen."Debit Account" := genjnlline."Bal. Account No.";//for account name
                                                    EftexcelGen."PA Ref Entry No" := genjnlline.entryno;
                                                    EftexcelGen."PA Description" := genjnlline.Description;
                                                    EftexcelGen.Reversal := true;
                                                    // EftexcelGen."Debit Amount Currency" := GenJournalLine."Currency Code";
                                                    EftexcelGen."PA AMount" := genjnlline."Amount (LCY)";
                                                    EftexcelGen."Approved invoice Date" := Today;
                                                    EftexcelGen.Modify();
                                                end;

                                            until PILRec.Next() = 0;
                                    END;

                                    // genjnlline.Delete();//S.M
                                end;
                            //Prepay
                            // genjnlline."FAGL Status" := genjnlline."FAGL Status"::Approved;
                            // genjnlline.Modify();
                            until genjnlline.Next() = 0;

                            Clear(genjnl1);
                            genjnlline.Reset();
                            genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                            genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
                            if genjnlline.FindFirst() then
                                repeat
                                    genjnl1.TransferFields(genjnlline);
                                    genjnl1.Insert();
                                until genjnlline.Next() = 0;

                            genjnlline.Reset();
                            genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                            genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
                            genjnlline.SetRange("Account Type", genjnlline."Account Type"::Vendor);
                            if genjnlline.FindFirst() then
                                repeat
                                    if genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"WHT entry" then begin
                                        wht.Reset();
                                        wht.Get(genjnlline.entryno);

                                        WHTPos.Reset();
                                        WHTPos.SetRange("WHT Business Posting Group", wht."WHT Bus. Posting Group");
                                        WHTPos.SetRange("WHT Product Posting Group", wht."WHT Prod. Posting Group");
                                        if WHTPos.FindFirst() then;

                                        GenLine1.Reset();
                                        GenLine1.SetRange("Journal Template Name", genjnlline."Journal Template Name");
                                        GenLine1.SetRange("Journal Batch Name", genjnlline."Journal Batch Name");
                                        if GenLine1.FindLast() then;
                                        VenodrRec.Reset();
                                        if VenodrRec.get(genjnlline."Account No.") then;
                                        VenPostGr.Reset();
                                        VenPostGr.SetRange(Code, VenodrRec."Vendor Posting Group");
                                        if VenPostGr.FindFirst() then;

                                        GenLine.Init();
                                        GenLine.TransferFields(genjnlline);
                                        GenLine."Line No." := GenLine1."Line No." + 10000;
                                        GenLine."Account Type" := GenLine."Account Type"::"G/L Account";
                                        GenLine."Account No." := WHTPos."Payable WHT Account Code";
                                        GenLine.Status := GenLine.Status::Approved;
                                        GenJnlPostLine.RunWithCheck(GenLine);
                                        //h.d eft
                                        Clear(ent2);
                                        EftexcelGen.Reset();
                                        if EftexcelGen.FindLast() then begin
                                            ent2 := EftexcelGen."Entry No.";
                                            message('ok Pr');
                                            // EftexcelGen.Reset();
                                            EftexcelGen.Init();
                                            EftexcelGen."Entry No." := ent2 + 1;
                                            EftexcelGen.Insert();
                                            EftexcelGen."PA Debit account" := genjnlline."Account No.";
                                            EftexcelGen."Originator Reference" := genjnlline."Document No.";
                                            EftexcelGen."Acc no" := genjnlline."Bal. Account No.";//for acc number
                                            EftexcelGen."INV no" := GenLine."Applies-to Doc. No.";//for inv no 
                                            EftexcelGen."Debit Account" := genjnlline."Bal. Account No.";//for account name
                                            EftexcelGen."PA Ref Entry No" := genjnlline.entryno;
                                            EftexcelGen."PA Description" := genjnlline.Description;
                                            EftexcelGen.Reversal := true;
                                            // EftexcelGen."Debit Amount Currency" := GenJournalLine."Currency Code";
                                            EftexcelGen."PA AMount" := genjnlline."Amount (LCY)";
                                            EftexcelGen."Approved invoice Date" := Today;
                                            EftexcelGen.Modify();
                                        end;
                                        genjnlline.Delete();
                                    END else if genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"Vat WHT entry" then begin//S.M
                                        Genledset.Reset();
                                        Genledset.Get();
                                        GenLine1.Reset();
                                        GenLine1.SetRange("Journal Template Name", genjnlline."Journal Template Name");
                                        GenLine1.SetRange("Journal Batch Name", genjnlline."Journal Batch Name");
                                        if GenLine1.FindLast() then;
                                        VenodrRec.Reset();
                                        if VenodrRec.get(genjnlline."Account No.") then;
                                        VenPostGr.Reset();
                                        VenPostGr.SetRange(Code, VenodrRec."Vendor Posting Group");
                                        if VenPostGr.FindFirst() then;

                                        GenLine.Init();
                                        GenLine.TransferFields(genjnlline);
                                        GenLine."Line No." := GenLine1."Line No." + 10000;
                                        GenLine."Account Type" := GenLine."Account Type"::"G/L Account";
                                        GenLine."Account No." := Genledset."Vat Account";
                                        GenLine.Status := GenLine.Status::Approved;
                                        GenJnlPostLine.RunWithCheck(GenLine);
                                        //h.d eft
                                        Clear(ent2);
                                        EftexcelGen.Reset();
                                        if EftexcelGen.FindLast() then begin
                                            ent2 := EftexcelGen."Entry No.";
                                            message('ok 6');
                                            // EftexcelGen.Reset();
                                            EftexcelGen.Init();
                                            EftexcelGen."Entry No." := ent2 + 1;
                                            EftexcelGen.Insert();
                                            EftexcelGen."PA Debit account" := genjnlline."Account No.";
                                            EftexcelGen."Originator Reference" := genjnlline."Document No.";
                                            EftexcelGen."Acc no" := genjnlline."Bal. Account No.";//for acc number
                                            EftexcelGen."INV no" := GenLine."Applies-to Doc. No.";//for inv no 
                                            EftexcelGen."Debit Account" := genjnlline."Bal. Account No.";//for account name
                                            EftexcelGen."PA Ref Entry No" := genjnlline.entryno;
                                            EftexcelGen."PA Description" := genjnlline.Description;
                                            EftexcelGen.Reversal := true;
                                            // EftexcelGen."Debit Amount Currency" := GenJournalLine."Currency Code";
                                            EftexcelGen."PA AMount" := genjnlline."Amount (LCY)";
                                            EftexcelGen."Approved invoice Date" := Today;
                                            EftexcelGen.Modify();
                                        end;
                                        genjnlline.Delete();
                                    END;
                                Until genjnlline.Next() = 0;


                            genjnlline.Reset();
                            genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                            genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
                            genjnlline.SetFilter("Applies-to Doc. Type", '<>%1', genjnlline."Applies-to Doc. Type"::"WHT entry");
                            if genjnlline.FindFirst() then begin
                                postgenjnl.Run(genjnlline);
                            end;
                            if (Date2DMY(Today, 2)) < 10 then
                                zeroDate := '0'
                            else
                                zeroDate := '';

                            if (Date2DMY(Today, 1)) < 10 then
                                zeroMonth := '0'
                            else
                                zeroMonth := '';



                            genledsetp.Get();
                            Clear(data);
                            Clear(i);
                            // coun := genjnl1.Count;
                            if genjnl1.FindFirst() then
                                repeat
                                    Clear(pymcode);

                                    // Error(Format(coun));
                                    i += 1;
                                    if genjnl1."Bal. Account Type" = genjnl1."Bal. Account Type"::"Bank Account" then
                                        if bnk1.get(genjnl1."Bal. Account No.") then;

                                    Clear(name);
                                    vend.Reset();
                                    if vend.Get(genjnl1."Account No.") then
                                        name := vend.Name.Replace(',', ' ');
                                    vend.Reset();
                                    if vend.Get(genjnl1."Account No.") then;
                                    if genjnl1."Account Type" = genjnl1."Account Type"::Employee then begin
                                        if emp.get(genjnl1."Account No.") then;
                                    end;
                                    pymcode := '6000';
                                    vendbank.Reset();
                                    vendbank.SetRange("Vendor No.", vend."No.");
                                    if vendbank.FindFirst() then;

                                    Clear(data);

                                    //inserthere EFT EXCEL 
                                    Clear(ent2);
                                    EftexcelGen.Reset();
                                    if EftexcelGen.FindLast() then begin
                                        ent2 := EftexcelGen."Entry No.";


                                    end;
                                    if bank.get(genjnl1."Bal. Account No.") then;
                                    genbatch.Reset();
                                    genbatch.SetRange("Journal Template Name", genjnl1."Journal Template Name");
                                    genbatch.SetRange(Name, genjnl1."Journal Batch Name");
                                    if genbatch.findfirst then;
                                    // Message('%1..%2..%3..%4', genjnl1."Journal Batch Name", genbatch.name, genbatch."Journal Template Name", genjnl1."Journal Template Name");
                                    if genbatch."BOU Transaction Type" <> genbatch."BOU Transaction Type"::Cash then begin
                                        EftexcelGen.Reset();
                                        EftexcelGen.Init();
                                        EftexcelGen."Entry No." := ent2 + 1;

                                        EftexcelGen.Insert();

                                        EftexcelGen."Batch number" := format(Date2DMY(Today, 1)) + zerodate + format(Date2DMY(Today, 2));
                                        // if CALCDATE('+1M', ())then;
                                        Clear(nextdate);
                                        nextdate := Today + 1;
                                        daystr := Format(Date2DMY(nextdate, 1));
                                        monthstr := Format(Date2DMY(nextdate, 2));
                                        yearstr := Format(Date2DMY(nextdate, 3));
                                        Message('eff date...%1..%2..%3..%4..%5', nextdate, daystr, monthstr, yearstr);

                                        EftexcelGen."Effective Date" := yearstr + zeroDate + monthstr + zeroMonth + daystr;//h.d 01082025;
                                        // EftexcelGen."Effective Date" := format(Date2DMY(Today, 3)) + zeroDate + format(Date2DMY(Today, 2)) + zeroMonth + format(Date2DMY(Today, 1) + 1);
                                        EftexcelGen."Debit Account" := copystr(bnk1."Bank Account No.", 1, 20);
                                        if rec."Bou Transaction Type" <> rec."Bou Transaction Type"::Pay then
                                            EftexcelGen."Debit Account Branch" := copystr(bnk1."Bank Branch No.", 1, 20)
                                        else
                                            EftexcelGen."Debit Account Branch" := '9901';

                                        EftexcelGen."BOU Transaction Type" := rec."BOU Transaction Type";
                                        eftexcelgen."Debit Account Currency" := 'UGX';
                                        Message('%1', genbatch."BOU Transaction Type");
                                        if genjnl1."Account Type" = genjnl1."Account Type"::Employee then begin
                                            // EftexcelGen."Debit Account Currency" := 'UGX';
                                            EftexcelGen."Debit amount" := Format(Round(genjnl1."Amount (LCY)", 1, '='), 0, '<Integer><Decimal>');
                                            EftexcelGen."Foreign Amount" := genjnl1."Amount";

                                            EftexcelGen."Beneficiary Account" := (copystr(emp."Bank Account No.", 1, 20));
                                            EftexcelGen."Beneficiary Account currency" := 'UGX';
                                            if rec."Bou Transaction Type" <> rec."Bou Transaction Type"::EXT then
                                                EftexcelGen."Beneficiary Name" := CopyStr(emp.FullName().Replace(',', ''), 1, 30)
                                            else
                                                EftexcelGen."Beneficiary Name" := CopyStr(emp.FullName().Replace(',', ''), 1, 35);
                                            EftexcelGen."Beneficiary Address" := '7083';
                                            EftexcelGen."Beneficiary city" := 'KAMPALA';
                                            EftexcelGen."Beneficiary Country" := 'UGANDA';
                                            EftexcelGen."Beneficiary Bank ID Code" := copystr(emp."Bank Code", 1, 6);
                                            EftexcelGen."Beneficiary Country Code" := 'UG';
                                            EftexcelGen."Approved invoice Date" := Today;//h.d batch1
                                            EftexcelGen."Cr ccy code" := genjnl1."Currency Code";
                                            // eftexcelgen."Brn code origin acc" := emp.Code;
                                            EftexcelGen."Txn code" := 'FTO';
                                            // if rec."Bou Transaction Type"<>rec."Bou Transaction Type"::
                                            eftexcelgen."Credit Amount" := genjnl1.Amount;
                                            // eftexcelgen."Ultimate ben1" := vendbank."Bank Account No.";
                                            // EftexcelGen."Ultimate ben2" := vendbank.Name;
                                            // EftexcelGen."Acc with inst1" := vendbank."SWIFT Code";
                                            eftexcelgen."Ultimate ben3" := emp.Address.Replace(',', '');
                                            EftexcelGen."Ultimate ben4" := emp.City;

                                            //CopyStr((emp."Country/Region Code"), 1, 2
                                        end;
                                        if genjnl1."Account Type" = genjnl1."Account Type"::Vendor then begin
                                            vend.Reset();
                                            if vend.get(genjnl1."Account No.") then;
                                            if vend."Vendor Type" <> vend."Vendor Type"::staff then begin
                                                EftexcelGen."Cr ccy code" := genjnl1."Currency Code";
                                                eftexcelgen."Brn code origin acc" := '991';
                                                EftexcelGen."Txn code" := 'FTO';
                                                eftexcelgen."Credit Amount" := genjnl1.Amount;
                                                eftexcelgen."Ultimate ben1" := vendbank."Bank Account No.";
                                                if rec."Bou Transaction Type" = rec."Bou Transaction Type"::EXT then begin
                                                    EftexcelGen."Ultimate ben2" := copystr(vend.Name, 1, 30);
                                                    eftexcelgen."Ultimate ben3" := copystr(vend.Address.Replace(',', ''), 1, 30);

                                                end else begin
                                                    EftexcelGen."Ultimate ben2" := vend.Name.Replace(',', '');
                                                    eftexcelgen."Ultimate ben3" := vend.Address.Replace(',', '');
                                                end;
                                                EftexcelGen."Acc with inst1" := vendbank."SWIFT Code";

                                                EftexcelGen."Ultimate ben4" := vend.City;
                                                // EftexcelGen."Debit Account Currency" := copystr(genjnl1."Currency Code", 1, 3);
                                                EftexcelGen."Foreign Amount" := genjnl1."Amount";
                                                EftexcelGen."Debit amount" := Format(Round(genjnl1."Amount (LCY)", 1, '='), 0, '<Integer,0><Filler Character,0>');
                                                // EftexcelGen."Debit amount Currency" := format(copystr(vendbank."Currency Code", 1, 3));
                                                EftexcelGen."Beneficiary Account" := copystr(vendbank."Bank Account No.", 1, 20);
                                                EftexcelGen."Beneficiary account currency" := copystr(vendbank."Currency Code", 1, 3);
                                                if rec."Bou Transaction Type" = rec."Bou Transaction Type"::pay then begin
                                                    EftexcelGen."Beneficiary name" := copystr(name.Replace(',', ''), 1, 30);
                                                    EftexcelGen."Beneficiary address" := '7083';
                                                    EftexcelGen."Beneficiary city" := 'Kampala';
                                                    EftexcelGen."Beneficiary country" := 'Uganda';
                                                    EftexcelGen."Beneficiary Country code" := 'UG';
                                                end
                                                else begin
                                                    EftexcelGen."Beneficiary address" := copystr(vendbank.Address.Replace(',', ''), 1, 35);
                                                    EftexcelGen."Beneficiary city" := copystr(vendbank.city, 1, 35);
                                                    EftexcelGen."Beneficiary country" := copystr(vendbank."Country/Region Code", 1, 35);
                                                    EftexcelGen."Beneficiary Country code" := CopyStr((vendbank."Country/Region Code"), 1, 2);
                                                    if rec."Bou Transaction Type" = rec."Bou Transaction Type"::INT then
                                                        EftexcelGen."Beneficiary name" := copystr(name.Replace(',', ''), 1, 30);
                                                end;

                                                EftexcelGen."Beneficiary bank id code" := copystr(vendbank.Code, 1, 6);
                                                EftexcelGen."Approved invoice Date" := Today;//h.d batch1
                                            end
                                            else begin
                                                if vend."Vendor Type" = vend."Vendor Type"::staff then begin
                                                    // EftexcelGen."Debit Account Currency" := 'UGX';
                                                    EftexcelGen."Cr ccy code" := genjnl1."Currency Code";
                                                    EftexcelGen."Foreign Amount" := genjnl1."Amount (LCY)";
                                                    // EftexcelGen."Debit Amount" := format(genjnl1.Amount);
                                                    eftexcelgen."Brn code origin acc" := '991';
                                                    EftexcelGen."Txn code" := 'FTO';
                                                    eftexcelgen."Credit Amount" := genjnl1.Amount;
                                                    eftexcelgen."Ultimate ben1" := vendbank."Bank Account No.";
                                                    if rec."Bou Transaction Type" = rec."Bou Transaction Type"::EXT then begin
                                                        EftexcelGen."Ultimate ben2" := copystr(vend.Name, 1, 30);
                                                        eftexcelgen."Ultimate ben3" := copystr(vend.Address.Replace(',', ''), 1, 30);

                                                    end else begin
                                                        EftexcelGen."Ultimate ben2" := vend.Name;
                                                        eftexcelgen."Ultimate ben3" := vend.Address.Replace(',', '');
                                                    end;
                                                    EftexcelGen."Acc with inst1" := vendbank."SWIFT Code";
                                                    // eftexcelgen."Ultimate ben3" := vend.Address;
                                                    EftexcelGen."Ultimate ben4" := vend.City;
                                                    EftexcelGen."Debit amount" := Format(Round(genjnl1."Amount", 1, '='), 0, '<Integer,0><Filler Character,0>');
                                                    // EftexcelGen."Debit amount Currency" := vendbank."Currency Code";
                                                    EftexcelGen."Beneficiary Account" := copystr(vendbank."Bank Account No.", 1, 20);
                                                    EftexcelGen."Beneficiary account currency" := 'UGX';
                                                    if rec."Bou Transaction Type" = rec."Bou Transaction Type"::pay then begin
                                                        EftexcelGen."Beneficiary name" := copystr(name.Replace(',', ' '), 1, 30);
                                                        Message('ben name..%1', copystr(name.Replace(',', ' '), 1, 30)
                                                       );
                                                        EftexcelGen."Beneficiary address" := '7083';
                                                        EftexcelGen."Beneficiary city" := 'Kampala';
                                                        EftexcelGen."Beneficiary country" := 'Uganda';
                                                        EftexcelGen."Beneficiary Country code" := 'UG';
                                                    end
                                                    else begin
                                                        // EftexcelGen."Beneficiary name" := copystr(name.Replace(',', ''), 1, 35);
                                                        EftexcelGen."Beneficiary address" := copystr(vendbank.Address.Replace(',', ''), 1, 35);
                                                        EftexcelGen."Beneficiary city" := copystr(vendbank.city, 1, 35);
                                                        EftexcelGen."Beneficiary country" := copystr(vendbank."Country/Region Code", 1, 35);
                                                        EftexcelGen."Beneficiary Country code" := CopyStr((vendbank."Country/Region Code"), 1, 2);
                                                        if rec."Bou Transaction Type" = rec."Bou Transaction Type"::INT then
                                                            EftexcelGen."Beneficiary name" := copystr(name.Replace(',', ''), 1, 30);
                                                    end;

                                                    EftexcelGen."Beneficiary bank id code" := copystr(vendbank.Code, 1, 6);



                                                end;
                                            end;


                                        end;
                                        if rec."BOU Transaction Type" = rec."BOU Transaction Type"::EXT then begin
                                            EftexcelGen."Payment Description 1" := CopyStr((genjnl1.Description), 1, 12);
                                            EftexcelGen."Payment Description 2" := CopyStr((genjnl1.Description), 13, 30);
                                            // message('%1..%2 pay des 2', EftexcelGen."Payment Description 2", CopyStr((genjnl1.Description), 13, 30);
                                            EftexcelGen."Payment Description 3" := CopyStr((genjnl1.Description), 43, 30);
                                            EftexcelGen."Originator Reference" := copystr(genjnl1."Document No.", 1, 35);
                                            EftexcelGen."Payment details4" := CopyStr((genjnl1.Description), 73, 100);
                                        end
                                        else begin
                                            EftexcelGen."Originator Reference" := copystr(genjnl1."Document No.", 1, 35);
                                            EftexcelGen."Payment Description 2" := 'Invoice payment';
                                            if rec."Bou Transaction Type" = rec."Bou Transaction Type"::pay then
                                                EftexcelGen."Payment Description 3" := '' + CopyStr(genjnl1.Description.Replace(',', ''), 1, 30)
                                            else
                                                if rec."Bou Transaction Type" = rec."Bou Transaction Type"::int then
                                                    EftexcelGen."Payment Description 3" := '' + CopyStr(genjnl1.Description.Replace(',', ''), 1, 30);
                                            EftexcelGen."Payment details4" := '';
                                        end;
                                        EftexcelGen."Intermediary detail1" := '';
                                        EftexcelGen."Intermediary detail2" := '';

                                        EftexcelGen."Intermediary detail3" := '';
                                        EftexcelGen."Intermediary detail4" := '';
                                        EftexcelGen.Charges := 'OUR';
                                        EftexcelGen."Addl info" := '';
                                        EftexcelGen."Debit amount Currency" := 'UGX';





                                        EftexcelGen."Payment code" := copystr(pymcode, 1, 35);
                                        // end;s
                                        EftexcelGen.Modify();
                                    end;
                                    // Message('DATA INSERTED IN EFT PAARKING TABLE');
                                    Commit();
                                until genjnl1.Next() = 0;

                            // if rec."Table ID" = 232 then begin
                            //     recr := rec."Record ID to Approve".GetRecord();
                            //     recr.SetTable(glbatch);
                            //     glbatch1.Reset();
                            //     glbatch1.setrange("Journal Template Name", glbatch."Journal Template Name");
                            //     glbatch1.SetRange(Name, glbatch."Name");
                            //     if glbatch1.FindFirst() then begin
                            //         glbatch1.Status := glbatch1.Status::Open;
                            //         glbatch1."BOU Transaction Type" := glbatch."BOU Transaction Type";
                            //         glbatch1.Modify();//h.d batch1
                            //         // glbatch1."BOU Transaction Type" := glbatch."BOU Transaction Type";
                            //     end;
                            // end;

                            //cod.createMultiplelineEFt(genjnl1);
                        end;

                    END;
                end;  //payment journal
                if rec."Table ID" = 288 then begin
                    // rec.Status := rec.Status::Approved;
                    // rec."Last Date-Time Modified" := CurrentDateTime;
                    // rec."Last Modified By User ID" := UserId;
                    // rec.Modify();
                    wrkflow.SetRange("Workflow User Group Code", 'VENDBANK');
                    wrkflow.SetRange("Sequence No.", rec."Sequence No." + 1);
                    if wrkflow.FindFirst() then begin
                        entry.Reset();
                        if entry.FindLast() then
                            entryno := entry."Entry No.";
                        entry.Reset();
                        entry.Init();
                        entry."Entry No." := entryno + 1;
                        entry."Table ID" := 288;
                        entry."Document Type" := entry."Document Type"::" ";
                        entry."Document No." := Rec."Document No.";
                        entry."Sequence No." := wrkflow."Sequence No.";
                        entry."Approval Code" := 'MS-BNKAPW-01';
                        entry."Sender ID" := rec."Sender ID";
                        entry."Approver ID" := wrkflow."User Name";
                        entry.Status := entry.Status::Open;
                        entry."Date-Time Sent for Approval" := rec."Date-Time Sent for Approval";
                        entry."Record ID to Approve" := rec."Record ID to Approve";
                        entry1.Reset();
                        entry1.SetRange("Record ID to Approve", rec."Record ID to Approve");
                        entry1.SetRange(Status, entry1.Status::Open);
                        if not entry1.FindFirst() then begin
                            if entry.Insert() then
                                Message('Done');
                        end;
                    end
                    else begin
                        recr := rec."Record ID to Approve".GetRecord();
                        recr.SetTable(bnk);
                        bnk.Status := bnk.Status::Released;
                        bnk.Modify();
                    end;
                end;
            end;

        }

        /*
                    trigger OnAfterAction()
                    var
                        myInt: Integer;
                        entry: Record "Approval Entry";
                        entry1: Record "Approval Entry";
                        wrkflow: Record "Workflow User Group Member";
                        entryno: Integer;
                        batch: Record "Gen. Journal Batch";
                        bnk: Record "Vendor Bank Account";
                        recr: RecordRef;
                        faset: Record "FA Setup";
                        fabatch: Record "FA Reclass. Journal Batch";
                        genjnlsetup: Record "General Ledger Setup";
                        genjnlbatch: Record "Gen. Journal Batch";
                        item: Record Item;
                        postgenjnl: codeunit "Gen. Jnl.-Post Batch";
                        genjnlline: Record "Gen. Journal Line";
                        genjnlline1: Record "Gen. Journal Line";
                        vend: Record Vendor;
                        reverseentyr: page "Reverse Entries";
                        vend1: Record Vendor;
                        wht: Record "WHT Entry";
                        eft: Codeunit genjnlline;
                        gnjlline2: Record "Gen. Journal Line";
                        cod: Codeunit 50045;
                        vendbnk: Record "Vendor Bank Account";
                        genjnl1: Record "Gen. Journal Line" temporary;
                        EDMSLin1: DotNet PGP_EncryptionCode;
                        // wht: Record "WHT Entry";
                        genbatch: Record "Gen. Journal Batch";
                        // vend: Record Vendor;
                        data: Text[2000];
                        maindata: BigText;
                        TempFile: File;
                        NewStream: InsTream;
                        ToFileName: text[2000];
                        encr: Codeunit "Base64 Convert";
                        range: Integer;
                        log: Record "EFT Logs";
                        ent1: Integer;
                        eftsetup: Record "EFT Setup";
                        outStream: OutStream;
                        bnk1: Record "Bank Account";
                        zero: Text;
                        i: Integer;
                        coun: Integer;
                        vendbank: Record "Vendor Bank Account";
                        pymcode: Text;
                        excelbuff: Record "Excel Buffer" temporary;
                        name: Text;
                        emp: Record Employee;
                        zeroDate: text;
                        usersetup: Record "User Setup";
                        zeroMonth: text;
                        NoSeriesMgt: Codeunit NoSeriesManagement;
                        FilePath3: Text;
                        genledsetp: Record "General Ledger Setup";
                        noser: Code[20];
                        instr: InStream;
                        mailsend: Codeunit smtpmail;
                        attchmnt: Codeunit "Temp Blob";
                        outstr: OutStream;
                        GenJournalLine: Record 81;
                        TxtBuilder: TextBuilder;
                        WorkFlowUserGrou: Record "Workflow User Group Member";
                        SeqNo: Decimal;
                    begin
                        if rec."Table ID" = Database::Vendor then begin
                            recr := rec."Record ID to Approve".GetRecord();
                            recr.SetTable(vend);
                            vend1.Reset();
                            vend1.SetRange("No.", vend."No.");
                            if vend1.FindFirst() then begin
                                vend1.Status := vend1.Status::Approved;
                                if vend1.Modify() then begin
                                    vendbnk.Reset();
                                    vendbnk.SetRange("Vendor No.", vend."No.");
                                    if vendbnk.FindFirst() then
                                        repeat
                                            vendbnk.Status := vendbnk.Status::Released;
                                            vendbnk.Modify();
                                        until vendbnk.Next() = 0;
                                end;
                            end;
                        end;
                        if rec."Table ID" = 5623 then begin
                            faset.get();
                            // rec.Status := rec.Status::Approved;
                            // rec."Last Date-Time Modified" := CurrentDateTime;
                            // rec."Last Modified By User ID" := UserId;
                            // rec.Modify();
                            wrkflow.SetRange("Workflow User Group Code", faset."Reclassification User Group");
                            wrkflow.SetRange("Sequence No.", rec."Sequence No." + 1);
                            if wrkflow.FindFirst() then begin
                                entry.Reset();
                                if entry.FindLast() then
                                    entryno := entry."Entry No.";
                                entry.Reset();
                                entry.Init();
                                entry."Entry No." := entryno + 1;
                                entry."Table ID" := 5623;
                                entry."Document Type" := entry."Document Type"::Payment;
                                entry."Document No." := Rec."Document No.";
                                entry."Sequence No." := wrkflow."Sequence No.";
                                entry."Approval Code" := 'MS-FARCAPW-01';
                                entry."Sender ID" := rec."Sender ID";
                                entry."Approver ID" := wrkflow."User Name";
                                entry.Status := entry.Status::Open;
                                entry."Date-Time Sent for Approval" := rec."Date-Time Sent for Approval";
                                entry."Record ID to Approve" := rec."Record ID to Approve";
                                entry1.Reset();
                                entry1.SetRange("Record ID to Approve", rec."Record ID to Approve");
                                entry1.SetRange(Status, entry1.Status::Open);
                                if not entry1.FindFirst() then begin
                                    if entry.Insert() then
                                        Message('Done');
                                end;
                            end
                            else begin
                                recr := rec."Record ID to Approve".GetRecord();
                                recr.SetTable(fabatch);
                                fabatch.Status := fabatch.Status::Approved;
                                fabatch.Modify();
                            end;
                        end; //fareclass\
                        if rec."Table ID" = 232 then begin
                            genjnlsetup.get();
                            // rec.Status := rec.Status::Approved;
                            // rec."Last Date-Time Modified" := CurrentDateTime;
                            // rec."Last Modified By User ID" := UserId;
                            // rec.Modify();
                            //    wrkflow.SetRange("Workflow User Group Code", genjnlsetup."Gen. Batch. User Group");
                            //  wrkflow.SetRange("Sequence No.", rec."Sequence No." + 1);
                            //if wrkflow.FindFirst() then begin
                            // entry.Reset();
                            // if entry.FindLast() then
                            //     entryno := entry."Entry No.";
                            // entry.Reset();
                            // entry.Init();
                            // entry."Entry No." := entryno + 1;
                            // entry."Table ID" := 232;
                            // entry."Document Type" := entry."Document Type"::" ";
                            // entry."Document No." := Rec."Document No.";
                            // entry."Sequence No." := wrkflow."Sequence No.";
                            // entry."Approval Code" := 'MS-GENJNLAPW-01';
                            // entry."Sender ID" := rec."Sender ID";
                            // entry."Approver ID" := wrkflow."User Name";
                            // entry.Status := entry.Status::Open;
                            // entry."Date-Time Sent for Approval" := rec."Date-Time Sent for Approval";
                            // entry."Record ID to Approve" := rec."Record ID to Approve";
                            // entry1.Reset();
                            // entry1.SetRange("Record ID to Approve", rec."Record ID to Approve");
                            // entry1.SetRange(Status, entry1.Status::Open);
                            // if not entry1.FindFirst() then begin
                            //     if entry.Insert() then
                            //         Message('Done');
                            // end;
                            //end
                            // else begin
                            Clear(SeqNo);
                            WorkFlowUserGrou.RESET;
                            WorkFlowUserGrou.SETCURRENTKEY("Workflow User Group Code", "Sequence No.", "User Name");
                            WorkFlowUserGrou.ASCENDING;
                            WorkFlowUserGrou.SETRANGE("Workflow User Group Code", 'PAYMENT JOURNAL');
                            WorkFlowUserGrou.SETFILTER("Sequence No.", '<>%1', 0);
                            IF WorkFlowUserGrou.FINDLAST THEN;
                            SeqNo := WorkFlowUserGrou."Sequence No.";
                            //
                            IF UserId = WorkFlowUserGrou."User Name" THEN BEGIN
                                // Error('%1..%2', Rec."Sequence No.", SeqNo);
                                recr := rec."Record ID to Approve".GetRecord();
                                recr.SetTable(genjnlbatch);
                                batch.Reset();
                                batch.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                                batch.SetRange(Name, genjnlbatch.Name);
                                if batch.FindFirst() then begin
                                    batch.Status := batch.Status::Open;
                                    batch.Modify();
                                end;

                                recr.SetTable(genjnlbatch);

                                genjnlline.Reset();
                                genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                                genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
                                genjnlline.SetRange("Applies-to Doc. Type", genjnlline."Applies-to Doc. Type"::"WHT entry");
                                if genjnlline.FindFirst() then begin
                                    cod.createMultiplelineEFt(genjnlline);
                                END;
                                genjnlline.Reset();
                                genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                                genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
                                if genjnlline.FindFirst() then begin
                                    repeat
                                        if genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"WHT entry" then begin
                                            wht.Get(genjnlline.entryno);
                                            wht.TestField(Closed, false);
                                            wht.Closed := true;
                                            wht."Remaining Unrealized Amount" := 0;
                                            wht.Modify();

                                            genjnlline.Delete();
                                        end;
                                    until genjnlline.Next() = 0;

                                    Clear(genjnl1);
                                    genjnlline.Reset();
                                    genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
                                    genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
                                    if genjnlline.FindFirst() then
                                        repeat
                                            genjnl1.TransferFields(genjnlline);
                                            genjnl1.Insert();
                                        until genjnlline.Next() = 0;



        genjnlline.Reset();
        genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
        genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
        if genjnlline.FindFirst() then begin
            // gnjlline2 := genjnlline;
            //   cod.createMultiplelineEFt(genjnlline);
            // Commit();
            postgenjnl.Run(genjnlline);
        end;

        //
        if (Date2DMY(Today, 2)) < 10 then
            zeroDate := '0'
        else
            zeroDate := '';

        if (Date2DMY(Today, 1)) < 10 then
            zeroMonth := '0'
        else
            zeroMonth := '';


        // Message('in');
        genledsetp.Get();
        excelbuff.Reset();
        excelbuff.DeleteAll();
        excelbuff.NewRow();
        excelbuff.AddColumn('Effective Date', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Debit Account', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Debit Account Branch', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Debit Account Currency', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Debit Amount', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Debit Amount Currency', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Account', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Account currency', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Name', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Address', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary City', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Country', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Bank ID Code', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Beneficiary Country code', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Originator’s reference', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Payment Description 2', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Payment Description 3', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        excelbuff.AddColumn('Payment Code', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
        Clear(data);
        Clear(i);
        // coun := genjnl1.Count;
        if genjnl1.FindFirst() then
            repeat
                Clear(pymcode);

                // Error(Format(coun));
                i += 1;
                if genjnl1."Bal. Account Type" = genjnl1."Bal. Account Type"::"Bank Account" then
                    if bnk1.get(genjnl1."Bal. Account No.") then;

                Clear(name);
                vend.Reset();
                if vend.Get(genjnl1."Account No.") then
                    name := vend.Name;
                vend.Reset();
                if vend.Get(genjnl1."Account No.") then;
                if genjnl1."Account Type" = genjnl1."Account Type"::Employee then begin
                    if emp.get(genjnl1."Account No.") then;
                end;
                pymcode := '6000';
                vendbank.Reset();
                vendbank.SetRange("Vendor No.", vend."No.");
                if vendbank.FindFirst() then;
                // if i = 1 then
                //     data := '[';
                Clear(data);
                excelbuff.NewRow();
                excelbuff.AddColumn(format(Date2DMY(Today, 3)) + zeroDate + format(Date2DMY(Today, 2)) + zeroMonth + format(Date2DMY(Today, 1)), false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn(bnk1."Bank Account No.", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn(bnk1."Bank Branch No.", false, '', false, false, false, '', excelbuff."Cell Type"::Text);

                //         excelbuff.AddColumn(GenJournalLine."Currency Code", false, '', false, false, false, '', excelbuff."Cell Type"::Text);

                if genjnl1."Account Type" = genjnl1."Account Type"::Employee then begin
                    excelbuff.AddColumn('UGX', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(Format(Round(genjnl1."Amount", 1, '='), 0, '<Integer><Decimal>'), false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn('UGX', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(emp."Bank Account No.", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn('UGX', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(emp.FullName().Replace(',', ''), false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn('7083', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn('KAMPALA', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn('UGANDA', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(emp."Bank Code", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                end;

                if genjnl1."Account Type" = genjnl1."Account Type"::Vendor then begin
                    excelbuff.AddColumn(genjnl1."Currency Code", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(Format(Round(genjnl1."Amount", 1, '='), 0, '<Integer><Decimal>'), false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn('UGX', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(vendbank."Bank Account No.", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(Vend."Currency Code", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(name.Replace(',', ''), false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn('7083', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn('KAMPALA', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn('UGANDA', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                    excelbuff.AddColumn(vendbank.Code, false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                end;

                excelbuff.AddColumn('UG', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn(genjnl1."Document No.", false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn('Invoice payment', false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn('' + genjnl1.Description.Replace(',', ''), false, '', false, false, false, '', excelbuff."Cell Type"::Text);
                excelbuff.AddColumn(pymcode, false, '', false, false, false, '', excelbuff."Cell Type"::Text);

                Clear(data);
                data :=
        format(Date2DMY(Today, 3)) + zeroDate + format(Date2DMY(Today, 2)) + zeroMonth + format(Date2DMY(Today, 1)) + ',' +
              bnk1."Bank Account No." + ',' +
               bnk1."Bank Branch No." + ',' +
              'UGX,' +
             Format(genjnl1.Amount, 0, '<Integer,0><Filler Character,0>') + ',';

                if genjnl1."Account Type" = genjnl1."Account Type"::Employee then
                    data +=
                    'UGX,' +
                     emp."Bank Account No." + ',' +
                    'UGX,' +
                    DELCHR(emp.FullName().Replace(',', ''), '=', ',') + ',' +
                    '7083,' +
                    'KAMPALA,' +
                    'UGANDA,' +
                    emp."Bank Code" + ',' +
                    'UG,' +
                   genjnl1."Document No." + ',' +
                    'Invoice payment,' +
                     genjnl1.Description.Replace(',', '') + ',' +
                    pymcode;

                if genjnl1."Account Type" = genjnl1."Account Type"::Vendor then
                    data +=
                   genjnl1."Currency Code" + ',' +
                   vendbank."Bank Account No." + ',' +
                    'UGX,' +
                   vend.Name.Replace(',', '') + ',' +
                    '7083,' +
                    'KAMPALA,' +
                    'UGANDA,' +
                   vendbank.Code + ',' +
                    'UG,' +
                     genjnl1."Document No." + ',' +
                    'Invoice payment,' +
                   genjnl1.Description.Replace(',', '') + ',' +
                     pymcode;

                //  maindata.AddText(data, 100000000);
                TxtBuilder.AppendLine(data);
            // if coun <> i then
            //     data += ',';
            // if coun = i then
            //     data += ']';
            // excelbuff.AddColumn(data, false, '', false, false, false, '', excelbuff."Cell Type"::Text);
            until genjnl1.Next() = 0;



        Clear(noser);
        noser := NoSeriesMgt.GetNextNo(genledsetp."EFT No. Series", Today, true);

        FilePath3 := '8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                Format(Date2DMY(Today, 1)) + zeroDate +
                                                Format(Date2DMY(Today, 2)) + '.PAY.pgp';
        ToFileName := '8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                Format(Date2DMY(Today, 1)) + zeroDate +
                                                Format(Date2DMY(Today, 2)) + '.txt';
        ;
        if TempFile.Create('C:\PGP\PGP_FILE_OUTPUT\Input FIle\' + ToFileName) then begin
            TempFile.CreateOutStream(outStream);
            //maindata.Write(outStream);
            outStream.WriteText(TxtBuilder.ToText());
            TempFile.Close();
            EDMSLin1.EDML_PGPEncryptDecrypt.EncryptFile('C:\PGP\PGP_FILE_OUTPUT\Input FIle\', ToFileName, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\', 'C:\PGP\PGP_FILE_OUTPUT\PublicKey\publicKey.asc', false, true);
            Message('EFT File Generated');
        end else
            Error('Something wrong');


        cod.PostEFT2(genjnl1, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\' + FilePath3, FilePath3);


        // // TempFile.Close();
        // DownloadFromStream(NewStream, 'Export', 'D:\EFT', 'All Files (*.*)|*.*', ToFileName);

        Clear(ent1);
        log.Reset();
        if log.FindLast() then
            ent1 := log."Entry No.";

        log.Reset();
        log.Init();
        log."Entry No." := ent1 + 1;
        log."File Name" := ToFileName;
        log.Destination := 'D:/EFT';
        log.content := data;
        log."Created At" := CurrentDateTime;
        log.Insert();
        // // TempFile.Close();
        // DownloadFromStream(NewStream, 'Export', 'D:\EFT', 'All Files (*.*)|*.*', ToFileName);

        // Clear(entry);
        // log.Reset();
        // if log.FindLast() then
        //     entry := log."Entry No.";



        // TempFile.CreateTempFile();
        // TempFile.Write(data);
        // TempFile.CreateInStream(NewStream);
        // DownloadFromStream(NewStream, 'Export', '', 'All Files (*.*)|*.*', ToFileName);
        eftsetup.Get('EFT');
        excelbuff.CreateNewBook(ToFileName);
        excelbuff.WriteSheet(ToFileName, '', UserId);
        excelbuff.CloseBook();
        excelbuff.SetFriendlyFilename(ToFileName);
        excelbuff.OpenExcel();
        attchmnt.CreateOutStream(outstr);
        excelbuff.SaveToStream(outstr, true);
        attchmnt.CreateInStream(instr);
        usersetup.Reset();
        usersetup.SetRange("EFT E-Mail Notification", true);
        if usersetup.FindFirst() then
            repeat
                mailsend.EFTMail(usersetup."E-Mail", instr, ToFileName + '.xlsx');
            until UserSetup.Next() = 0;
    end;


    //cod.createMultiplelineEFt(genjnl1);
    //    end;
END;
end;  //payment journal

if rec."Table ID" = 288 then begin
// rec.Status := rec.Status::Approved;
// rec."Last Date-Time Modified" := CurrentDateTime;
// rec."Last Modified By User ID" := UserId;
// rec.Modify();
wrkflow.SetRange("Workflow User Group Code", 'VENDBANK');
wrkflow.SetRange("Sequence No.", rec."Sequence No." + 1);
if wrkflow.FindFirst() then begin
    entry.Reset();
    if entry.FindLast() then
        entryno := entry."Entry No.";
    entry.Reset();
    entry.Init();
    entry."Entry No." := entryno + 1;
    entry."Table ID" := 288;
    entry."Document Type" := entry."Document Type"::" ";
    entry."Document No." := Rec."Document No.";
    entry."Sequence No." := wrkflow."Sequence No.";
    entry."Approval Code" := 'MS-BNKAPW-01';
    entry."Sender ID" := rec."Sender ID";
    entry."Approver ID" := wrkflow."User Name";
    entry.Status := entry.Status::Open;
    entry."Date-Time Sent for Approval" := rec."Date-Time Sent for Approval";
    entry."Record ID to Approve" := rec."Record ID to Approve";
    entry1.Reset();
    entry1.SetRange("Record ID to Approve", rec."Record ID to Approve");
    entry1.SetRange(Status, entry1.Status::Open);
    if not entry1.FindFirst() then begin
        if entry.Insert() then
            Message('Done');
    end;
end
else begin
    recr := rec."Record ID to Approve".GetRecord();
    recr.SetTable(bnk);
    bnk.Status := bnk.Status::Released;
    bnk.Modify();
end;
end;
end;
}
*/
        modify(Record)
        {
            trigger OnAfterAction()
            var
                d: Page "Payment Journal";
                ph: Record "Purchase Header";
                vend: Record Vendor;
                item: Record Item;
                recr: RecordRef;
                pay: Record 81;
                genbatch: Record "Gen. Journal Batch";
                vendbank: Record 288;
                fabatch: Record "FA Reclass. Journal Batch";
                fareclasline: Record "FA Reclass. Journal Line";
                genjnlline: Record "Gen. Journal Line";

            begin
                vend.SetRange("No.", Rec."Document No.");
                if vend.FindFirst() then
                    page.run(page::"Vendor Card", vend);
                ph.SetRange("No.", Rec."Document No.");
                if ph.FindFirst() then
                    if ph."Document Type" = ph."Document Type"::Order then
                        page.run(page::"Purchase Order", ph)
                    else if ph."Document Type" = ph."Document Type"::Invoice then
                        page.run(page::"Purchase Invoice", ph);
                item.SetRange("No.", Rec."Document No.");

                if item.FindFirst() then
                    page.run(50, item);

                if Rec."Table ID" = 232 then begin
                    Clear(recr);
                    recr := Rec."Record ID to Approve".GetRecord();
                    recr.SetTable(genbatch);
                    genjnlline.Reset();
                    genjnlline.SetRange("Journal Template Name", genbatch."Journal Template Name");
                    genjnlline.SetRange("Journal Batch Name", genbatch.Name);
                    if genjnlline.FindFirst() then
                        page.Run(Page::"Payment Journal", genjnlline);
                end;
                if rec."Table ID" = 5623 then begin
                    Clear(recr);
                    recr := Rec."Record ID to Approve".GetRecord();
                    recr.SetTable(fabatch);
                    fareclasline.SetRange("Journal Template Name", fabatch."Journal Template Name");
                    fareclasline.SetRange("Journal Batch Name", fabatch.Name);
                    if fareclasline.FindFirst() then
                        page.Run(Page::"FA Reclass. Journal", fareclasline);
                end;
                if rec."Table ID" = 23 then begin
                    Clear(recr);
                    recr := Rec."Record ID to Approve".GetRecord();
                    recr.SetTable(vend);
                    page.Run(Page::"Vendor Card", vend);
                end;
                if rec."Table ID" = 27 then begin
                    recr := Rec."Record ID to Approve".GetRecord();
                    recr.SetTable(item);
                    page.Run(Page::"Item Card", item);
                end;
                if rec."Table ID" = 288 then begin
                    recr := rec."Record ID to Approve".GetRecord();
                    recr.SetTable(vendbank);
                    page.Run(Page::"Vendor Bank Account Card", vendbank);
                end;
            end;
        }
    }
    trigger OnOpenPage()
    begin
        // rec.SetRange(Status::Open);
    end;

}
