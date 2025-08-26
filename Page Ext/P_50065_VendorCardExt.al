pageextension 50065 VendorCardEx extends "Vendor Card"
{

    layout
    {
        modify(General)
        {
            Editable = Rec.status = Rec.status::Open;
        }
        modify("Address & Contact")
        {
            Editable = Rec.status = Rec.status::Open;
        }
        modify(Invoicing)
        {
            Editable = Rec.status = Rec.status::Open;
        }
        modify(Payments)
        {
            Editable = Rec.status = Rec.status::Open;
        }
        modify(Receiving)
        {
            Editable = Rec.status = Rec.status::Open;
        }
        modify("Currency Code")
        {
            ShowMandatory = true;
        }
        modify("VAT Registration No.")
        {
            ShowMandatory = true;
            Caption = 'TIN';
            trigger OnAfterValidate()
            begin

            end;
        }
        addafter(Name)
        {
            field(status; Rec.status)
            {
                Visible = true;
                ApplicationArea = all;
                Editable = false;
            }
            field("Vendor Type"; Rec."Vendor Type")
            {
                Visible = true;
                ApplicationArea = all;
                ShowMandatory = true;
            }

        }
        addafter("Vendor Posting Group")
        {
            field("WHT Business Posting Group"; rec."WHT Business Posting Group")
            {
                Applicationarea = All;
                trigger OnValidate()
                begin
                    checkstoreusers();
                end;
            }
            field("WHT Payable Amount (LCY)"; rec."WHT Payable Amount (LCY)")
            {
                Applicationarea = All;
                trigger OnValidate()
                begin
                    checkstoreusers();
                end;
            }
            field("WHT Registration ID"; rec."WHT Registration ID")
            {
                Applicationarea = All;
                trigger OnValidate()
                begin
                    checkstoreusers();
                end;
            }
            field("WHT Exempt Vendor"; rec."WHT Exempt Vendor")
            {
                Applicationarea = All;
                trigger OnValidate()
                begin
                    checkstoreusers();
                end;
            }
            field("Tax Authority"; Rec."Tax Authority")
            {
                ApplicationArea = all;
            }
        }
    }
    actions
    {
        addafter("Vendor - Summary Aging")
        {
            action(Reopen)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    res: Record "Restricted Record";
                begin
                    res.SetRange("Record ID", rec.RecordId);
                    if res.FindFirst() then
                        res.Delete();
                    Rec.status := Rec.status::Open;
                    Rec.Modify();
                end;
            }
        }
        modify(SendApprovalRequest)
        {
            trigger OnBeforeAction()
            var
                iban: Record "Vendor Bank Account";
            begin
                Rec.TestField(status, Rec.status::Open);
                // Rec.TestField(b);
                Rec.TestField("Currency Code");
                rec.testfield("Vendor Type");
                // if rec."Vendor Posting Group" = 'FOREIGN' then begin
                iban.SetRange("Vendor No.", rec."No.");
                if iban.FindFirst() then begin
                    repeat
                        iban.TestField("Bank Account No.");
                        iban.TestField("Currency Code");
                        iban.TestField(name);
                        iban.TestField(code);
                    until iban.Next() = 0;
                end else
                    Error('There are no Vendor Bank Account');
                // end;
                if Rec."VAT Registration No." = '' then
                    Error('Tin No. must have a value in vendor card');
            end;

            trigger OnAfterAction()
            var
                apprvalentry: Record "Approval Entry";
            begin
                Rec.status := Rec.status::"Pending for Approval";
                Rec.Modify();
                Commit();
                apprvalentry.Reset();
                apprvalentry.SetRange("Record ID to Approve", Rec.RecordId);
                apprvalentry.SetRange(Status, apprvalentry.Status::Open);
                if apprvalentry.FindFirst() then begin
                    apprvalentry."Document Type" := apprvalentry."Document Type"::Vendor;
                    apprvalentry.Modify(true);
                end;
            end;
        }
        modify(CancelApprovalRequest)
        {
            trigger OnAfterAction()
            var
                myInt: Integer;
            begin
                Rec.status := Rec.status::"Open";
                Rec.Modify();
            end;
        }
        modify(Approve)
        {
            trigger OnAfterAction()
            var
                myInt: Integer;
                vend: Record Vendor;
                vendbnk: Record "Vendor Bank Account";
            begin
                Commit();
                CurrPage.SaveRecord();
                vend.SetRange("No.", Rec."No.");
                if vend.FindFirst() then begin
                    vend.status := vend.status::Approved;
                    if vend.Modify() then begin
                        vendbnk.Reset();
                        vendbnk.SetRange("Vendor No.", vend."No.");
                        if vendbnk.FindFirst() then
                            repeat
                                vendbnk.Status := vendbnk.Status::Released;
                                vendbnk.Modify();
                            until vendbnk.Next() = 0;
                    end;
                end;
                CurrPage.Update(false);
            end;
        }
        modify(Reject)
        {
            trigger OnAfterAction()
            var
                myInt: Integer;
            begin
                Rec.status := Rec.status::Open;
                Rec.Modify();
            end;
        }
    }
    procedure checkstoreusers()
    var
        user: Record "user setup";
    begin
        If user.get(UserId) then;
        if user.storeuser = False then
            error('Only store user have the access');
    end;

    trigger OnClosePage()
    var
        iban: Record "Vendor Bank Account";
    begin
        rec.testfield("Vendor Type");
        if rec."Vendor Posting Group" = 'FOREIGN' then begin
            iban.SetRange("Vendor No.", rec."No.");
            if not iban.FindFirst() then begin
                Error('IBAN needs to be entered');
            end;
        end;
    end;

    trigger OnQueryClosePage(closeaction: action): Boolean
    var
        iban: Record "Vendor Bank Account";
    begin
        Rec.TestField("Currency Code");
        rec.testfield("Vendor Type");
        if rec."Vendor Posting Group" = 'FOREIGN' then begin
            iban.SetRange("Vendor No.", rec."No.");
            if not iban.FindFirst() then begin
                Error('IBAN needs to be entered');
            end;
        end;
        if Rec."VAT Registration No." = '' then
            Error('Tin No. must have a value in vendor card');
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Vendor Master", '%1', UserSetup."Access Vendor Master"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You can not delete the Vendor Master');

    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Vendor Master", '%1', UserSetup."Access Vendor Master"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        rec.status := rec.status::Open;
        // rec.Modify();
        // Message('1');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Vendor Master", '%1', UserSetup."Access Vendor Master"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);

        if Rec.status = Rec.status::"Pending for Approval" then
            Error('There is a pending approval entry for this Vendor');
        rec.status := rec.status::Open;
        rec.Modify();
        //  // Message('2');
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Vendor Master", '%1', UserSetup."Access Vendor Master"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        rec.status := rec.status::Open;
        //    rec.Modify();
        // Message('3');
    end;

    trigger OnAfterGetRecord()
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Vendor Master", '%1', UserSetup."Access Vendor Master"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        If Rec.status = Rec.status::Approved then
            CurrPage.Editable := false;
    end;

    trigger OnOpenPage()
    var
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Vendor Master", '%1', UserSetup."Access Vendor Master"::" ");
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open Vendor Master');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Vendor Master", '%1', UserSetup."Access Vendor Master"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);

        If Rec.status = Rec.status::Approved then
            CurrPage.Editable := false;

    end;



    var
        myInt: Integer;
        UserSetup: Record 91;
        MSMEEditable: Boolean;
        EDITN: Boolean;
        HasIncomingDocument: Boolean;

        Vendor: Record 23;

}