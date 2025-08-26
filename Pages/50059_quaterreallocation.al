page 50059 BudgetReallocationquater
{
    PageType = Worksheet;
    Caption = 'Quarter Budget Reallocation';
    // UsageCategory = Administration;
    // ApplicationArea = all;
    SourceTable = reallocationquater;
    UsageCategory = Documents;
    ApplicationArea = all;
    AutoSplitKey = true;
    SaveValues = true;

    layout
    {
        area(content)
        {
            field("Batch Name"; BatchName1)
            {
                ApplicationArea = all;
                Lookup = true;
                // Lookup = true;

                trigger OnLookup(var Text: Text): Boolean
                var
                    BatchRec: Record "Reallocation Batch";
                begin
                    batchrec.Reset();
                    // batchrec.SetRange(BatchName, BatchRec.BatchName);
                    if batchrec.findfirst then;
                    if PAGE.RunModal(PAGE::"Reallocation Batch", BatchRec) = ACTION::LookupOK then begin
                        BatchName1 := BatchRec.BatchName;
                        rec.SetRange("Batch Name", BatchName1);
                        // rec.Status := BatchRec.Status;
                        CurrPage.Update(true);


                    end;
                end;

                trigger OnValidate()
                begin

                end;
            }
            field(Status; Rec.Status)
            {
                ApplicationArea = all;

            }
            repeater(GroupName)
            {
                Editable = edi = true;
                // field()
                // {
                //     ApplicationArea = all;
                // }
                field("line No."; Rec."line No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(BudgetName; Rec.BudgetName)
                {
                    ApplicationArea = all;
                }
                field(BudgetStatus; Rec.BudgetStatus)
                {
                    ApplicationArea = all;
                }
                field(Quater; Rec.Quater)
                {
                    ApplicationArea = all;
                }
                field(glacc; Rec.glacc)
                {
                    Caption = 'G/L Account';
                    ApplicationArea = all;
                    ShowMandatory = true;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        line: Record BudgetLines;
                    begin
                        line.Reset();
                        line.SetRange("Budget name", rec.BudgetName);
                        //  line.SetFilter(code, '<>%1', rec.newglacc);
                        if line.FindFirst() then
                            if page.RunModal(page::"Budget lines all", line) = Action::LookupOK then begin
                                rec.glacc := line.code;
                                if rec.glacc <> '' then
                                    if rec.newglacc = rec.glacc then
                                        error('Both the GL cannot be same');
                            end;
                    end;

                    trigger OnValidate()
                    begin
                        if rec.glacc <> '' then
                            if rec.glacc = rec.newglacc then
                                error('Both the GL cannot be same');

                    end;
                }
                field(OldSd1; Rec.OldSd1)
                {
                    ApplicationArea = all;
                }
                field(OldSd2; Rec.OldSd2)
                {
                    ApplicationArea = all;
                }
                field(OldSd3; Rec.OldSd3)
                {
                    ApplicationArea = all;
                }
                field(OldSd4; Rec.OldSd4)
                {
                    ApplicationArea = all;
                }
                field(OldSd5; Rec.OldSd5)
                {
                    ApplicationArea = all;
                }
                field(OldSd6; Rec.OldSd6)
                {
                    ApplicationArea = all;
                }
                field(OldSd7; Rec.OldSd7)
                {
                    ApplicationArea = all;
                }
                field(OldSd8; Rec.OldSd8)
                {
                    ApplicationArea = all;
                }
                field(OldSd9; Rec.OldSd9)
                {
                    ApplicationArea = all;
                }
                field(OldSd10; Rec.OldSd10)
                {
                    ApplicationArea = all;
                }
                field(amount; Rec.amount)
                {
                    Caption = 'Amount';
                    ApplicationArea = all;
                    ShowMandatory = true;
                    trigger OnValidate()
                    var
                        line: Record BudgetQuater;
                        // amt: Decimal;
                        bud: record BudgetLines;
                        a: Decimal;
                    begin
                        CurrPage.SaveRecord();
                        // rec.TestField(glacc);
                        if rec.glacc = '' then
                            Error('Enter G/L account first');
                        CurrPage.Update();
                        Clear(a);//h.d
                        bud.Reset();
                        bud.SetRange("Budget name", rec.BudgetName);
                        bud.SetRange(code, rec.glacc);
                        if bud.FindFirst() then begin
                            Amtcal();
                            // Message('%1 1st ', Amt);
                            // Message('%1 bud amt line ka ', Amt); 
                            a := bud.revisedbudget - bud.warrents;
                            if Amt > a then
                                Error('Amount is Greater then Avaialable amount');
                        end;

                        // Clear(amt);//h.d
                        // bud.Reset();
                        // bud.SetRange("Budget name", rec.BudgetName);
                        // bud.SetRange(code, rec.glacc);
                        // if bud.FindFirst() then begin
                        //     if bud.revisedbudget = bud.warrents then begin
                        //         //     amt := bud.revisedbudget - bud.warrents;
                        //         // if rec.amount < amt then
                        //         Error('Amount is not valid');
                        //         Message('%1..%2.....When same, revised amt, warrent', bud.revisedbudget, bud.warrents);
                        //     end;
                        //     // else
                        //     //     amt := bud.revisedbudget - bud.warrents;
                        //     // Message('%1..%2..%3... Amt, revised amt, warrent', amt, bud.revisedbudget, bud.warrents);

                        // end;

                        // Clear(amt);

                        // if amt < rec.amount then;
                        //         error('Amount is not valid')

                    end;
                }
                field(newglacc; Rec.newglacc)
                {
                    caption = 'New G/L Account';
                    ApplicationArea = all;
                    ShowMandatory = true;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        line: Record BudgetLines;
                    begin

                        line.Reset();
                        line.SetRange("Budget name", rec.BudgetName);
                        //  line.SetFilter(code, '<>%1', rec.glacc);
                        if line.FindFirst() then
                            if page.RunModal(page::"Budget lines all", line) = Action::LookupOK then
                                rec.newglacc := line.code;
                        if rec.newglacc <> '' then
                            if rec.newglacc = rec.glacc then
                                error('Both the GL cannot be same');
                    end;

                    trigger OnValidate()
                    begin
                        if rec.newglacc <> '' then
                            if rec.glacc = rec.newglacc then
                                error('Old And New GL cannot be same');

                    end;
                }
                field(NewSd1; Rec.NewSd1)
                {
                    ApplicationArea = all;
                }
                field(NewSd2; Rec.NewSd2)
                {
                    ApplicationArea = all;
                }
                field(NewSd3; Rec.NewSd3)
                {
                    ApplicationArea = all;
                }
                field(NewSd4; Rec.NewSd4)
                {
                    ApplicationArea = all;
                }
                field(NewSd5; Rec.NewSd5)
                {
                    ApplicationArea = all;
                }
                field(NewSd6; Rec.NewSd6)
                {
                    ApplicationArea = all;
                }
                field(NewSd7; Rec.NewSd7)
                {
                    ApplicationArea = all;
                }
                field(NewSd8; Rec.NewSd8)
                {
                    ApplicationArea = all;
                }
                field(NewSd9; Rec.NewSd9)
                {
                    ApplicationArea = all;
                }
                field(NewSd10; Rec.NewSd10)
                {
                    ApplicationArea = all;
                }

                field(newquater; Rec.newquater)
                {
                    caption = 'New Quarter';
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        //              if rec.Quater = rec.newquater then
                        //                Error('Quaters can not be same');
                    end;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = all;

                    Editable = false;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group("Approvals")
            {
                action("Send For Approval")
                {
                    // Promoted = true;
                    //  PromotedCategory = Process;
                    // PromotedIsBig = true;
                    Caption = 'Send For Approval';
                    Image = Process;
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approval Management Custom";
                        apprval: Record "Approval Entry requistion";
                        noti: Notification;
                        tabl: Record 50;
                        smtp: Codeunit smtpmail;
                        user: Record "User Setup";
                        line: record reallocationquater;
                        // line: Record Requisition_Line;
                        notif: record "Notification Matrix";
                        apprvalentry: record "Approval Entry";
                        entry: record "Approval Entry";
                        batch: record "Reallocation Batch";
                        amt: decimal;

                    begin
                        // batch.Reset();
                        // batch.SetRange(batch.BatchName, rec."Batch Name");
                        // if batch.FindFirst() then;

                        // if rec."Batch Name" <> '' then
                        //     if batch."Status" <> batch."Status"::Approved then
                        //         error('You can not post as its status is not approved');

                        batch.Reset();
                        batch.SetRange(batch.BatchName, rec."Batch Name");
                        if batch.FindFirst() then;
                        line.Reset();
                        line.setrange("Batch Name", batch.BatchName);
                        if line.FindFirst() then
                            repeat
                                // amt += line.amount;
                                line.TestField(amount);
                                line.TestField(glacc);
                                line.TestField(newglacc);
                                line.TestField(Quater);
                                line.TestField(newquater);
                            until line.next = 0;

                        if rec."Batch Name" <> '' then
                            if batch."Status" <> batch."Status"::Open then
                                Error('Status is not open');

                        if ApprovalsMgmt.CheckBUDBATCHApprovalsWorkflowEnabled(batch) then begin
                            ApprovalsMgmt.OnSendBUDBATCHForApproval(batch);
                            Batch.Reset();
                            // Batch.SetRange("Journal Template Name", Rec."Journal Template Name");

                            notif.Reset();

                            if notif.get then;
                            Message('notif entry..%1', notif."Entry No.");
                            if notif."Budget Reallocation To1" <> '' then
                                smtp.sendforapproverBudget(userid, rec."BudgetName", batch."batchname", entry."Approver ID", notif."Budget Reallocation To1", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', rec.glacc, amt, rec.newglacc, rec.programcode);
                            Message('%1 To1', notif."Budget Reallocation To1");
                            if notif."Budget Reallocation cc1" <> '' then
                                smtp.sendforapproverBudget(userid, rec."BudgetName", batch."batchname", entry."Approver ID", notif."Budget Reallocation cc1", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', rec.glacc, amt, rec.newglacc, rec.programcode);
                            Message('%1 cc1', notif."Budget Reallocation cc1");
                            if notif."Budget Reallocation cc2" <> '' then
                                smtp.sendforapproverBudget(userid, rec."BudgetName", batch."batchname", entry."Approver ID", notif."Budget Reallocation cc2", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', rec.glacc, amt, rec.newglacc, rec.programcode);
                            Message('%1 cc2', notif."Budget Reallocation cc2");
                            if notif."Budget Reallocation cc3" <> '' then
                                smtp.sendforapproverBudget(userid, rec."BudgetName", batch."batchname", entry."Approver ID", notif."Budget Reallocation cc3", 'http://10.0.0.3:8080/BC200/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0', rec.glacc, amt, rec.newglacc, rec.programcode);
                            Message('%1 cc31', notif."Budget Reallocation CC3");
                            Message('Sent');
                            clear(amt);
                            line.Reset();
                            line.setrange("Batch Name", batch.BatchName);
                            if line.FindFirst() then
                                repeat
                                    amt += line.amount;
                                    line.TestField(amount);
                                    line.TestField(glacc);
                                    line.TestField(newglacc);
                                    line.TestField(Quater);
                                    line.TestField(newquater);
                                until line.next = 0;
                            // Message('%1 line ', amt);
                            Batch.Reset();
                            // Batch.SetRange("Journal Template Name", Rec."Journal Template Name");
                            Batch.SetRange(BatchName, Rec."Batch Name");
                            if Batch.FindFirst() then begin
                                apprvalentry.Reset();
                                apprvalentry.SetFilter(Status, '%1|%2', apprvalentry.Status::Open, apprvalentry.Status::Created);
                                apprvalentry.SetRange("Record ID to Approve", Batch.RecordId);
                                if apprvalentry.FindFirst() then begin
                                    // repeat
                                    // repeat
                                    Message('%1..Approval entry amt going  ', amt);
                                    apprvalentry.Amount := amt;
                                    apprvalentry."Amount (LCY)" := amt;

                                    apprvalentry."Document Type" := apprvalentry."Document Type"::REALLOCATION;
                                    // Message('%1 apprv', apprvalentry."Document Type");
                                    apprvalentry."Total Amount" := amt;
                                    // until apprvalentry.Next() = 0;
                                    message('%1', apprvalentry."Document No.");
                                    apprvalentry.Modify();
                                    // until apprvalentry.Next() = 0;
                                end;
                            end;
                            CurrPage.Editable(false);
                            // batch.Status := batch.Status::"Pending For Approval";
                            // batch.Modify();
                            Message('Approval request sent');
                        end;

                        // if Rec."Approval Status" = Rec."Approval Status"::Open then begin
                        //     apprval.description := Rec.Description;
                        //     apprval."Record ID to Approve" := rec.RecordId;
                        //     apprval."Document No." := Rec.BudgetName;

                        //     apprval."Date-Time Sent for Approval" := CurrentDateTime;
                        //     apprval."Sender ID" := UserId;
                        //     apprval.Status := 'Open';
                        //     apprval.Insert();
                        //     Rec."Approval Status" := Rec."Approval Status"::"Pending for Approval";

                        //     Rec.Modify();
                        // end else
                        //     Error('Status should be open');
                    end;
                }
                action("Cancel Approval")
                {
                    //Promoted = true;
                    //  PromotedCategory = Process;
                    // PromotedIsBig = true;
                    Caption = 'Cancel Approval';
                    Image = Process;
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approval Management Custom";//"Approvals Mgmt.";
                        recotoapp: Record "Approval Entry";
                        batch: record "Reallocation Batch";
                    begin
                        // Batch.Reset();
                        // Batch.SetRange("Journal Template Name", Rec."Journal Template Name");
                        // Batch.SetRange(Name, Rec."Journal Batch Name");
                        // if Batch.FindFirst() then begin
                        batch.Reset();
                        batch.SetRange(batch.BatchName, rec."Batch Name");
                        if batch.FindFirst() then;

                        recotoapp.RESET;
                        recotoapp.SETRANGE("Record ID to Approve", batch.RECORDID);
                        recotoapp.SETFILTER(Status, '%1|%2', recotoapp.Status::Open, recotoapp.Status::Created);
                        IF recotoapp.FINDFIRST THEN
                            REPEAT
                                Message('ok');
                                recotoapp.Status := recotoapp.Status::Canceled;
                                recotoapp.MODIFY;
                            // edi := true;
                            UNTIL recotoapp.NEXT = 0;
                        batch.Status := batch.Status::Open;
                        batch.MODIFY;
                        Message('Approval request cancelled');

                    end;
                }
            }

            action(Post)
            {
                Image = Post;
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                enabled = edi = true;
                trigger OnAction()
                var
                    batch: record "Reallocation Batch";
                begin
                    batch.Reset();
                    batch.SetRange(batch.BatchName, rec."Batch Name");
                    if batch.FindFirst() then;

                    if rec."Batch Name" <> '' then
                        if batch."Status" <> batch."Status"::Approved then
                            error('You can not post as its status is not approved');
                    rec.TestField(amount);
                    Rec.TestField(glacc);
                    rec.TestField(newglacc);
                    rec.TestField(Quater);
                    rec.TestField(newquater);

                    posting(Rec);
                end;
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        edi := true;
        rec.SetRange("Batch Name", rec."Batch Name");
    end;

    trigger OnOpenPage()
    begin
        rec.SetRange("Batch Name", BatchName1);
        //  // rec.status := batch.Status;
    end;

    trigger OnAfterGetRecord()
    var
        line: Record BudgetQuater;
        // amt: Decimal;
        bud: record BudgetLines;
        a: Decimal;
        batch: record "Reallocation Batch";
    begin
        batch.Reset();
        batch.SetRange(batch.BatchName, rec."Batch Name");
        if batch.FindFirst() then;
        // // rec.status := batch.Status;

        if rec."Batch Name" <> '' then
            if batch."Status" <> batch."Status"::Open then
                edi := false
            else
                edi := true;
        rec.SetRange("Batch Name", BatchName1);





    end;



    trigger OnModifyRecord(): Boolean
    var
        line: Record BudgetQuater;
        // amt: Decimal;
        bud: record BudgetLines;
        a: Decimal;
        batch: record "Reallocation Batch";
    begin
        batch.Reset();
        batch.SetRange(batch.BatchName, rec."Batch Name");
        if batch.FindFirst() then;
        // rec.status := batch.Status;
        if rec."Batch Name" <> '' then
            if batch."Status" <> batch."Status"::Open then
                edi := false
            else
                edi := true;
        // Amtcal();
        // Message('%1 modify', Amt);
        // rec.Modify();
        // rec.SetRange("Batch Name", rec."Batch Name");
    end;



    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        Qr: record reallocationquater;
        Lnno: Integer;
        batch: record "Reallocation Batch";
    begin
        batch.Reset();
        batch.SetRange(batch.BatchName, rec."Batch Name");
        if batch.FindFirst() then;
        // rec.status := batch.Status;

        if rec."Batch Name" <> '' then
            if batch."Status" <> batch."Status"::Open then
                edi := false
            else
                edi := true;

        rec."Batch Name" := BatchName1;
        Qr.Reset();
        Qr.SetRange("Batch Name", rec."Batch Name");
        if Qr.FindLast() then
            rec."line No." := Qr."line No." + 10000;

    end;



    procedure posting(var lines: Record reallocationquater)
    var
        annual: Record AnnualBudgetQuater;
        head: Record "OAG Budget Header";
        lineno: Integer;
    begin
        if lines.FindSet() then begin
            repeat
                head.Reset();
                head.SetRange("Budget Name", rec.BudgetName);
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
                annual.BudgetName := lines.BudgetName;
                annual.BudgetStatus := annual.BudgetStatus::"Revised Budget";
                annual.glacc := lines.glacc;
                annual.Quater := lines.Quater;
                annual.amount := -lines.amount;
                annual.isreallocated := true;
                annual.Is_Supplementry := annual.Is_Supplementry::Y;
                //old Shor 1 to 19
                //
                annual.sd1 := lines.OldSd1;
                annual.sd2 := lines.OldSd2;
                annual.sd3 := lines.OldSd3;
                annual.sd4 := lines.OldSd4;
                annual.sd5 := lines.OldSd5;
                annual.sd6 := lines.OldSd6;
                annual.sd7 := lines.OldSd7;
                annual.sd8 := lines.OldSd8;
                annual.sd9 := lines.OldSd9;
                annual.sd10 := lines.OldSd10;
                annual.Insert();
                annual.Reset();
                annual."Entry No." := lineno + 2;
                annual.BudgetName := lines.BudgetName;
                annual.BudgetStatus := annual.BudgetStatus::"Revised Budget";
                annual.glacc := lines.newglacc;
                annual.Quater := lines.newquater;
                annual.amount := lines.amount;
                annual.isreallocated := true;
                annual.Is_Supplementry := annual.Is_Supplementry::Y;
                //NEW Shor 1 to 19
                //
                annual.sd1 := lines.NewSd1;
                annual.sd2 := lines.NewSd2;
                annual.sd3 := lines.NewSd3;
                annual.sd4 := lines.NewSd4;
                annual.sd5 := lines.NewSd5;
                annual.sd6 := lines.NewSd6;
                annual.sd7 := lines.NewSd7;
                annual.sd8 := lines.NewSd8;
                annual.sd9 := lines.NewSd9;
                annual.sd10 := lines.NewSd10;
                annual.Insert();
                rec.Delete();
            until lines.Next() = 0;

            Message('Done');
        end;
    end;



    procedure Amtcal()
    var
        // Amt: Decimal;
        Line: record reallocationquater;
    begin
        Clear(amt);
        line.Reset();
        line.SetRange(BudgetName, rec.BudgetName);
        line.SetRange(glacc, rec.glacc);
        if line.FindSet() then
            repeat
                amt += line.amount;
            until line.Next() = 0;
    end;

    var
        Amt: Decimal;
        BatchName1: code[20];
        edi: Boolean;
}