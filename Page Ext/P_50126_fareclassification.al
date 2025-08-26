pageextension 50126 fareclassification extends 5636
{
    layout
    {
        addafter(CurrentJnlBatchName)
        {
            field(Status; Rec.Status)
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }
    actions
    {
        modify(Reclassify)
        {
            trigger OnBeforeAction()
            var
                myInt: Integer;
                faled: record "FA Ledger Entry";
            begin
                rec.TestField(status, rec.Status::Approved);
                faled.Reset();
                faled.SetRange("FA No.", rec."FA No.");
                if faled.findfirst then
                    if faled.Amount = 0 then
                        Error('In Fa Ledger entry Amount is 0');
            end;

            trigger OnAfterAction()
            var
                myInt: Integer;
                fareclass: record "FA Reclass. Journal Batch";
                c: CODEUNIT "FA Reclass. Jnl.-Transfer";
            begin
                if fareclass.get(rec."Journal Template Name", rec."Journal Batch Name") then begin
                    fareclass.Status := fareclass.Status::Open;
                    fareclass.Modify();
                end;
                //if rec."Line No." = 10000 then
                //if rec."Document No." = '' then
                rec.Status := rec.Status::Open;
                rec.modify();

            end;
        }

        addafter(Reclassify)
        {

            group("Approvals")
            {

                action("Send For Approval")
                {
                    ApplicationArea = Suite;
                    Image = SendApprovalRequest;
                    // Promoted = true;
                    // PromotedCategory = Process;
                    // PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approval Management Custom";
                        entry: Record "Approval Entry";
                        entry1: Record "Approval Entry";
                        wrkflow: Record "Workflow User Group Member";
                        entryno: Integer;
                        fasetup: Record "FA Setup";
                        fareclass: Record "FA Reclass. Journal Batch";
                        line: Record "FA Reclass. Journal Line";
                        amount: Decimal;
                        user: record "User Setup";
                        smtp: Codeunit smtpmail;
                        notif: record "Notification Matrix";
                    begin
                        rec.TestField("New FA No.");
                        rec.TestField("FA No.");
                        Clear(amount);
                        line.Reset();
                        line.SetRange("Journal Template Name", Rec."Journal Template Name");
                        line.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        if line.FindFirst() then
                            repeat
                                amount += line."Reclassify Acq. Cost Amount";
                            until line.Next() = 0;

                        fasetup.Get();
                        fareclass.get(rec."Journal Template Name", rec."Journal Batch Name");
                        wrkflow.SetRange("Workflow User Group Code", fasetup."Reclassification User Group");
                        wrkflow.SetRange("Sequence No.", 1);
                        if wrkflow.FindFirst() then begin
                            entry.Reset();
                            if entry.FindLast() then
                                entryno := entry."Entry No.";
                            entry.Reset();
                            entry.Init();
                            entry."Entry No." := entryno + 1;
                            entry."Table ID" := fareclass.RecordId.TableNo;
                            entry."Document Type" := entry."Document Type"::FAReclass;
                            entry."Document No." := fareclass.Name;
                            entry."Sequence No." := wrkflow."Sequence No.";
                            entry."Approval Code" := 'MS-FARCAPW-01';
                            entry."Sender ID" := UserId;
                            entry."Approver ID" := wrkflow."User Name";
                            entry.Status := entry.Status::Open;
                            entry."Date-Time Sent for Approval" := CurrentDateTime;
                            entry."Record ID to Approve" := fareclass.RecordId;
                            entry.Amount := amount;
                            entry."Total Amount" := amount;
                            entry."Currency Code" := 'UGX';

                            entry1.Reset();
                            entry1.SetRange("Record ID to Approve", fareclass.RecordId);
                            entry1.SetRange(Status, entry1.Status::Open);
                            if not entry1.FindFirst() then begin
                                if entry.Insert() then begin
                                    entry1.Comment := false;
                                    fareclass.Status := fareclass.Status::"Pending For Approval";
                                    fareclass.Modify();
                                end;
                                user.Reset();
                                if user.get(entry."Approver ID") then
                                    smtp.sendforapprover(userid, Format(entry."Document Type"), Rec."FA No.", entry."Approver ID", user."E-Mail", 'http://10.0.0.3:8080/BCDEV/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0');
                                Message('%1 usersetup mail', user."E-Mail");
                                if notif.get then;
                                if notif."FA Reclass To1" <> '' then
                                    smtp.sendforapprover(userid, Format(entry."Document Type"), rec."FA No.", entry."Approver ID", notif."FA Reclass To1", 'http://10.0.0.3:8080/BCDEV/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0');
                                Message('%1 To1', notif."FA Reclass To1");
                                if notif."FA Reclass cc1" <> '' then
                                    smtp.sendforapprover(userid, Format(entry."Document Type"), rec."FA No.", entry."Approver ID", notif."FA Reclass cc1", 'http://10.0.0.3:8080/BCDEV/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0');
                                Message('%1 cc1', notif."FA Reclass cc1");
                                if notif."FA Reclass cc2" <> '' then
                                    smtp.sendforapprover(userid, Format(entry."Document Type"), rec."FA No.", entry."Approver ID", notif."FA Reclass cc2", 'http://10.0.0.3:8080/BCDEV/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0');
                                Message('%1 cc2', notif."FA Reclass cc2");
                                if notif."FA Reclass cc3" <> '' then
                                    smtp.sendforapprover(userid, Format(entry."Document Type"), rec."FA No.", entry."Approver ID", notif."FA Reclass cc3", 'http://10.0.0.3:8080/BCDEV/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Dev&dc=0');
                                Message('%1 cc31', notif."FA Reclass CC3");
                                Message('Sent');
                                CurrPage.Editable(false);
                            end
                            else begin
                                fareclass.Status := fareclass.Status::"Pending For Approval";
                                fareclass.Modify();
                            end;
                        end;

                    end;
                }
                action("Cancel Approval")
                {
                    ApplicationArea = all;
                    Image = CancelApprovalRequest;
                    trigger OnAction()
                    var
                        entry1: Record "Approval Entry";
                        fareclass: Record "FA Reclass. Journal Batch";
                    begin
                        fareclass.get(rec."Journal Template Name", rec."Journal Batch Name");
                        entry1.Reset();
                        entry1.SetRange("Record ID to Approve", fareclass.RecordId);
                        entry1.SetRange(Status, entry1.Status::Open);
                        if entry1.FindFirst() then begin
                            entry1.Status := entry1.Status::Canceled;
                            entry1.Modify();
                            CurrPage.Editable(true);
                        end;
                        if fareclass.Status <> fareclass.Status::Open then begin
                            fareclass.Status := fareclass.Status::Open;
                            fareclass.Modify();
                        end;

                    end;
                }
            }
        }
    }
    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        entry1: Record "Approval Entry";
        fareclass: Record "FA Reclass. Journal Batch";
    begin
        if fareclass.get(rec."Journal Template Name", rec."Journal Batch Name") then
            if fareclass.Status <> fareclass.Status::Open then
                Error('Status should be Open');
    end;

    trigger OnModifyRecord(): Boolean
    var
        entry1: Record "Approval Entry";
        fareclass: Record "FA Reclass. Journal Batch";
    begin
        if fareclass.get(rec."Journal Template Name", rec."Journal Batch Name") then
            if fareclass.Status <> fareclass.Status::Open then
                Error('Status should be Open');
    end;

    trigger OnDeleteRecord(): Boolean
    var
        entry1: Record "Approval Entry";
        fareclass: Record "FA Reclass. Journal Batch";
    begin
        if fareclass.get(rec."Journal Template Name", rec."Journal Batch Name") then
            if fareclass.Status <> fareclass.Status::Open then
                Error('Status should be Open');
    end;
}