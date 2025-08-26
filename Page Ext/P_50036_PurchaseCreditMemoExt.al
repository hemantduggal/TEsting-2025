pageextension 50036 PurchaseCreditMemoExt extends "Purchase Credit Memo"
{
    layout
    {
        addafter("Buy-from Vendor Name")
        {
            field("Vendor Type"; Rec."Vendor Type")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }

    actions
    {
        modify(SendApprovalRequest)
        {
            trigger OnAfterAction()
            var
                myInt: Integer;
                apprvalentry: record "Approval Entry";
                user: record "User Setup";
                smtp: codeunit smtpmail;
                notif: record "Notification Matrix";
            begin
                apprvalentry.Reset();
                apprvalentry.SetRange("Record ID to Approve", Rec.RecordId);
                //apprvalentry.SetFilter(Status, '%1|%2', apprvalentry.Status::Open, apprvalentry.Status::Created);
                if apprvalentry.FindFirst() then begin
                    user.Reset();
                    if user.get(apprvalentry."Approver ID") then
                        smtp.sendforapprover(userid, Format(apprvalentry."Document Type"), rec."No.", apprvalentry."Approver ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    ////Message('%1 usersetup mail', user."E-Mail");
                    notif.Reset();
                    if notif.get(notif."Entry No.") then;
                    if notif."Credit memo To1" <> '' then
                        smtp.sendforapprover(userid, Format(apprvalentry."Document Type"), rec."No.", apprvalentry."Approver ID", notif."Credit memo To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 To1', notif."Credit Memo To1");
                    if notif."Credit memo cc1" <> '' then
                        smtp.sendforapprover(userid, Format(apprvalentry."Document Type"), rec."No.", apprvalentry."Approver ID", notif."Credit Memo cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc1', notif."Credit Memo cc1");
                    if notif."Credit memo cc2" <> '' then
                        smtp.sendforapprover(userid, Format(apprvalentry."Document Type"), rec."No.", apprvalentry."Approver ID", notif."Credit Memo cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc21', notif."Credit Memo cc2");
                    if notif."Credit memo CC3" <> '' then
                        smtp.sendforapprover(userid, Format(apprvalentry."Document Type"), rec."No.", apprvalentry."Approver ID", notif."Credit Memo cc3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 cc31', notif."Credit Memo cc3");
                end;
            end;
        }
        modify(Post)
        {
            trigger OnBeforeAction()
            begin
                rec.TestField("Currency Code");
                UserSetup.RESET;
                UserSetup.SETRANGE("User ID", USERID);
                UserSetup.SETFILTER(UserSetup."Access Purchase Credit Memo", '<>%1', UserSetup."Access Purchase Credit Memo"::Post);
                IF UserSetup.FINDFIRST THEN
                    ERROR('You do not have permission to post Purchase Credit Memo')
            end;
        }
    }

    trigger OnDeleteRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Credit Memo", '%1', UserSetup."Access Purchase Credit Memo"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You can not delete the Puchase Credit Memo');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Credit Memo", '%1', UserSetup."Access Purchase Credit Memo"::Post);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open Purchase Credit Memo');
        //ERROR('You do not have Permission to Delete Purchase Quote');
        //PRU_DD 1.10
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Credit Memo", '%1', UserSetup."Access Purchase Credit Memo"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //  ERROR('You do not have Permission to Change Purchase Quote Details');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Credit Memo", '%1', UserSetup."Access Purchase Credit Memo"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //    ERROR('You do not have Permission to Change Purchase Quote Details');
        //PRU_DD 1.10
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Credit Memo", '%1', UserSetup."Access Purchase Credit Memo"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);


        //   ERROR('You do not have Permission to add new Purchase Quote Details');
        //PRU_DD 1.10
    end;

    trigger OnAfterGetRecord()
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Credit Memo", '%1', UserSetup."Access Purchase Credit Memo"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
    end;

    trigger OnOpenPage()
    begin

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Credit Memo", '%1', UserSetup."Access Purchase Credit Memo"::" ");
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open Purchase Credit Memo');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Credit Memo", '%1', UserSetup."Access Purchase Credit Memo"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
    end;





    var
        myInt: Integer;
        UserSetup: Record 91;
        TextPartial: Label 'Document Short Closed, If require create new order for remaining Qty.  ';
        GSTLocRegNo: Boolean;
        IsRateChangeEnabled: Boolean;
        ReferenceInvoiceNoErr: Label 'You cannot select Non GST document to GST Docment.';
        PL: Record 39;
        ILE: Record 32;
        RemQty: Decimal;
        PurchaseHeader: Record 38;
        PostingDate: Date;
        PurchPostYesNo: Codeunit "Purch.-Post (Yes/No)";
        Location: Record 14;
        PurchLine: Record "Purchase Line";
}