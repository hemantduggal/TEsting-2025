pageextension 50010 GeneralJournalExt extends "General Journal"
{
    layout
    {
        addbefore("Document Type")
        {
            field("EFT/Document No."; Rec."EFT/Document No.")
            {
                ApplicationArea = all;
            }
        }
        addafter(Comment)
        {
            field("WHT Business Posting Group"; rec."WHT Business Posting Group")
            {
                ApplicationArea = all;
            }
            field("WHT Product Posting Group"; rec."WHT Product Posting Group")
            {
                // ApplicationArea = all;
            }
            field("WHT Absorb Base"; rec."WHT Absorb Base")
            {
                // ApplicationArea = all;
            }
            field("WHT Entry No."; rec."WHT Entry No.")
            {
                // ApplicationArea = all;
            }
            field("WHT Report Line No."; rec."WHT Report Line No.")
            {
                // ApplicationArea = all;
            }
            field("Skip WHT"; rec."Skip WHT")
            {
                // ApplicationArea = all;
            }
            field("Certificate Printed"; rec."Certificate Printed")
            {
                ApplicationArea = all;
            }
            field("WHT Payment"; rec."WHT Payment")
            {
                // ApplicationArea = all;
            }
            /*  field("Actual Vendor No."; rec."Actual Vendor No.")
              {
                  ApplicationArea = all;
              }*/
            field("Is WHT"; rec."Is WHT")
            {
                // ApplicationArea = all;
            }
            field("Interest Amount"; rec."Interest Amount")
            {
                ApplicationArea = all;
            }
            field("Interest Amount (LCY)"; rec."Interest Amount (LCY)")
            {
                ApplicationArea = all;
            }
        }
    }


    actions
    {

        modify(SendApprovalRequestJournalBatch)
        {
            trigger OnAfterAction()
            var
                myInt: Integer;
                apprvalentry: record "Approval Entry";
                user: record "User Setup";
                smtp: codeunit smtpmail;
                notif: record "Notification Matrix";
                GenJournalBatch: Record "Gen. Journal Batch";
                GenJournalBatch1: Record "Gen. Journal Batch";

            begin
                if not GenJournalBatch.Get(rec."Journal Template Name", rec."Journal Batch Name") then
                    GenJournalBatch.Get(rec.GetFilter("Journal Template Name"), rec.GetFilter("Journal Batch Name"));
                // //Message(format(GenJournalBatch.RecordId));
                GenJournalBatch1.Reset();
                GenJournalBatch1.SetRange(name, rec."Journal Batch Name");
                GenJournalBatch1.SetRange("Journal Template Name", rec."Journal Template Name");
                if GenJournalBatch1.FindFirst() then;

                // Message('%1 genbatch1', format(GenJournalBatch.RecordId));
                //Message('Notification mails id will come click on Ok');

                apprvalentry.Reset();
                apprvalentry.SetRange("Record ID to Approve", GenJournalBatch.RecordId);
                apprvalentry.SetRange("Record ID to Approve", GenJournalBatch1.RecordId);
                //apprvalentry.SetFilter(Status, '%1|%2', apprvalentry.Status::Open, apprvalentry.Status::Created);
                if apprvalentry.FindFirst() then begin
                    // apprvalentry.newdocumentfield:='GenJournal'

                    //Message(rec."Document No.");
                    user.Reset();
                    if user.get(apprvalentry."Approver ID") then
                        smtp.sendforapprover(userid, 'General Journals', rec."Document No.", apprvalentry."Approver ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 usersetup mail', user."E-Mail");
                    if notif.get then;
                    if notif."General journal To1" <> '' then
                        smtp.sendforapprover(userid, 'General Journals', rec."Document No.", apprvalentry."Sender ID", notif."General journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 To1', notif."General journal To1");
                    if notif."General journal cc1" <> '' then
                        smtp.sendforapprover(userid, 'General Journals', rec."Document No.", apprvalentry."Sender ID", notif."General journal cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc1', notif."General journal cc1");
                    if notif."General journal cc2" <> '' then
                        smtp.sendforapprover(userid, 'General Journals', rec."Document No.", apprvalentry."Sender ID", notif."General journal cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc2', notif."General journal cc2");
                    if notif."General CC3" <> '' then
                        smtp.sendforapprover(userid, 'General Journals', rec."Document No.", apprvalentry."Sender ID", notif."General CC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc3', notif."General cc3");
                end;
            end;

        }
        modify(SendApprovalRequestJournalLine)
        {
            trigger OnafterAction()
            var
                myInt: Integer;
                apprvalentry: record "Approval Entry";
                user: record "User Setup";
                smtp: codeunit smtpmail;
                notif: record "Notification Matrix";
                GenJournalBatch: Record "Gen. Journal Batch";
                GenJournalBatch1: Record "Gen. Journal Batch";
            begin
                if not GenJournalBatch.Get(rec."Journal Template Name", rec."Journal Batch Name") then
                    GenJournalBatch.Get(rec.GetFilter("Journal Template Name"), rec.GetFilter("Journal Batch Name"));
                // //Message(format(GenJournalBatch.RecordId));
                GenJournalBatch1.Reset();
                GenJournalBatch1.SetRange(name, rec."Journal Batch Name");
                GenJournalBatch1.SetRange("Journal Template Name", rec."Journal Template Name");
                if GenJournalBatch1.FindFirst() then;
                // //Message('%1 genbatch1', format(GenJournalBatch.RecordId));
                //Message('Notification mails id will come click on Ok');

                apprvalentry.Reset();
                apprvalentry.SetRange("Record ID to Approve", GenJournalBatch.RecordId);
                apprvalentry.SetRange("Record ID to Approve", GenJournalBatch1.RecordId);
                //apprvalentry.SetFilter(Status, '%1|%2', apprvalentry.Status::Open, apprvalentry.Status::Created);
                if apprvalentry.FindFirst() then begin
                    //Message(rec."Document No.");
                    user.Reset();
                    if user.get(apprvalentry."Approver ID") then
                        smtp.sendforapprover(userid, 'General Journals', rec."Document No.", apprvalentry."Approver ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 usersetup mail', user."E-Mail");
                    if notif.get then;
                    if notif."General journal To1" <> '' then
                        smtp.sendforapprover(userid, 'General Journals', rec."Document No.", apprvalentry."Sender ID", notif."General journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 To1', notif."General journal To1");
                    if notif."General journal cc1" <> '' then
                        smtp.sendforapprover(userid, 'General Journals', rec."Document No.", apprvalentry."Sender ID", notif."General journal cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc1', notif."General journal cc1");
                    if notif."General journal cc2" <> '' then
                        smtp.sendforapprover(userid, 'General Journals', rec."Document No.", apprvalentry."Sender ID", notif."General journal cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc2', notif."General journal cc2");
                    if notif."General CC3" <> '' then
                        smtp.sendforapprover(userid, 'General Journals', rec."Document No.", apprvalentry."Sender ID", notif."General CC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc3', notif."General cc3");
                end;
            end;

        }

        modify(Post)
        {
            trigger OnBeforeAction()
            var
                smtp: Codeunit smtpmail;
                user: Record "User Setup";
            begin
                UserSetup.RESET;
                UserSetup.SETRANGE("User ID", USERID);
                UserSetup.SETFILTER(UserSetup."Access General Journals", '<>%1', UserSetup."Access General Journals"::Post);
                IF UserSetup.FINDFIRST THEN
                    ERROR('You do not have permission to post General Journals');
                /*  user.Reset();
                  if user.get(Rec."User") then
                      smtp.sendmail('Approved : ', rec."No.", UserId, '', '', user."E-Mail", 'Catering Requisition approved :' + Rec."No.");
                  //Message('Done');
  */

            end;
        }
    }

    trigger OnDeleteRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access General Journals", '%1', UserSetup."Access General Journals"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You can not delete the General Journals');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access General Journals", '%1', UserSetup."Access General Journals"::Post);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open General Journals');
        //ERROR('You do not have Permission to Delete Purchase Quote');
        //PRU_DD 1.10
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access General Journals", '%1', UserSetup."Access General Journals"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //  ERROR('You do not have Permission to Change Purchase Quote Details');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access General Journals", '%1', UserSetup."Access General Journals"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //    ERROR('You do not have Permission to Change Purchase Quote Details');
        //PRU_DD 1.10
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access General Journals", '%1', UserSetup."Access General Journals"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);


        //   ERROR('You do not have Permission to add new Purchase Quote Details');
        //PRU_DD 1.10
    end;

    trigger OnAfterGetRecord()
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access General Journals", '%1', UserSetup."Access General Journals"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
    end;

    trigger OnOpenPage()
    begin

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access General Journals", '%1', UserSetup."Access General Journals"::" ");
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open General Journals');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access General Journals", '%1', UserSetup."Access General Journals"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
    end;

    var
        myInt: Integer;
        UserSetup: Record 91;
        IsRateChangeEnabled: Boolean;
        GLAccount: Record 15;
        GenJournal1: Record 81;
        CurrentJnlBatchName: Code[10];
}
