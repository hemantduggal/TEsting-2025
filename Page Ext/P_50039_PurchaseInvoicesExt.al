pageextension 50039 PurchaseInvoicesExt extends "Purchase Invoices"
{
    layout
    {
        addafter("No.")
        {
            field("GRN NO"; Rec."GRN NO")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("PO NO"; Rec."PO NO")
            {
                ApplicationArea = all;
                Editable = false;
            }


        }
        modify("Assigned User ID")
        {
            Visible = false;
        }
    }
    actions
    {

        modify(PostAndPrint)
        {
            Visible = false;
        }
        modify(PostBatch)
        {
            Visible = false;
        }
        modify(Preview)
        {
            Visible = false;
        }
        modify(PostSelected)
        {
            Visible = false;
        }
        modify("P&osting")
        {
            Visible = false;
        }
        modify(SendApprovalRequest)
        {
            trigger OnBeforeAction()
            var
                line: Record "Purchase Line";
                head: Record "Purchase Header";
                attchment: Record 1173;
                vend: Record Vendor;
            begin

                // if rec."Preview 1" = false then
                //     Error('You have to preview entry first');
                line.Reset();
                line.SetRange("Document No.", Rec."No.");
                line.SetRange(Type, line.Type::"Fixed Asset");
                if line.FindFirst() then begin
                    repeat
                        if rec."Preview FA" = false then
                            Error('You have to preview FA entry first');

                    until line.Next() = 0;
                end
                else
                    if rec."Preview 1" = false then
                        Error('You have to preview entry first');
                Rec.TestField("Vendor Invoice No.");
                if (Rec."Vendor Type" = Rec."Vendor Type"::Staff) and (Rec.Direct = false) then
                    Rec.TestField("Process Flow Document");
                if (Rec."Vendor Type" = Rec."Vendor Type"::Staff) and (Rec.Direct = false) then
                    Rec.TestField("Attachment Link");
                // attchment.Reset();
                // attchment.SetRange("Table ID", 38);
                // attchment.SetRange("Document Type", attchment."Document Type"::Invoice);
                // attchment.SetRange("No.", rec."No.");
                // if not attchment.FindFirst() then
                //     if rec."Vendor Type" = rec."Vendor Type"::Staff then
                //         Error('There should an file attached with the invoice');
                rec.TestField("Currency Code");
                UserSetup.RESET;
                UserSetup.SETRANGE("User ID", USERID);
                UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '<>%1', UserSetup."Access Purchase invoice"::Post);
                IF UserSetup.FINDFIRST THEN
                    ERROR('You do not have permission to post Purchase invoice');
                if rec.Cash <> true then begin
                    line.Reset();
                    line.SetRange("Document No.", Rec."No.");
                    line.SetFilter("No.", '<>%1', '');
                    if line.FindFirst() then begin
                        repeat
                            line.TestField("Gen. Prod. Posting Group");
                            if (Rec."Vendor Type" <> Rec."Vendor Type"::Staff) and (Rec.direct <> true) then
                                line.TestField("WHT Business Posting Group");
                            if (Rec."Vendor Type" <> Rec."Vendor Type"::Staff) and (Rec.direct <> true) then
                                line.TestField("VAT Prod. Posting Group");
                        until line.Next() = 0;
                    end;
                end;
                Rec."Sender ID" := UserId;
                rec.encumdate := CurrentDateTime;
                Rec."Preview 1" := false;
                rec."Preview FA" := false;
                refrh();
                rec.Modify();
            end;

            trigger OnAfterAction()
            var
                apprvalentry: Record "Approval Entry";
                line: Record "Purchase Line";
                whtamt: Decimal;
                notif: record "Notification Matrix";
            begin
                Commit();

                Clear(whtamt);

                line.Reset();
                line.SetRange("Document No.", Rec."No.");
                if line.FindFirst() then
                    repeat
                        whtamt += line."WHT Amount";
                    until line.Next() = 0;
                apprvalentry.Reset();
                apprvalentry.SetRange("Record ID to Approve", Rec.RecordId);
                // apprvalentry.SetFilter(Status, '%1|%2', apprvalentry.Status::Open, apprvalentry.Status::Created);
                if apprvalentry.FindFirst() then begin
                    repeat
                        Rec.CalcFields(Amount, "Amount Including VAT");
                        apprvalentry."Vendor Name" := Rec."Buy-from Vendor Name";
                        apprvalentry.Amount := Rec.Amount;
                        apprvalentry."Total Amount (Inc. Vat)" := Rec."Amount Including VAT";
                        apprvalentry."Vat Amount" := Rec."Amount Including VAT" - Rec.Amount;
                        apprvalentry."WHT Amount" := whtamt;
                        apprvalentry.Modify();
                    until apprvalentry.Next() = 0;
                end;

            end;

        }
    }
    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        ERROR('You can not delete the Puchase Order');
    end;

    trigger OnAfterGetRecord()
    var
        pl: record "Purchase Line";
        pr: record "Purch. Rcpt. Header";
    begin

        pl.Reset();
        pl.SetRange("Document No.", rec."No.");
        pl.SetRange("Document Type", rec."Document Type");
        pl.SetFilter(Type, '<>%1', pl.Type::" ");
        if pl.FindFirst() then begin
            pr.Reset();
            pr.SetRange("No.", pl."Receipt No.");
            if pr.FindFirst() then begin
                rec."PO NO" := pr."Order No.";
                rec."Subject of Procurement" := pr."Subject of Procurement";
                rec."GRN NO" := pr."No.";
                rec.Modify();
            end;
            pl."Order No." := pr."Order No.";
            pl."Subject of Procurement" := pr."Subject of Procurement";
            pl.Modify();
        end;
    end;

    trigger OnOpenPage()
    begin
        rec.SetRange("No. Series", 'P-Inv');
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::" ");
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open Purchase invoice');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        rec.SetFilter("Vendor Type", '<>%1', rec."Vendor Type"::Staff
        );
    end;

    trigger OnModifyRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have Permission to Change Purchase invoice Details');
        //PRU_DD 1.10
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //PRU_DD 1.10
    end;

    var
        myInt: Integer;
        UserSetup: Record 91;

    procedure refrh()
    var
        myInt: Integer;
        line: Record "Purchase Line";
    begin
        line.reset();
        line.SetRange("Document No.", Rec."No.");
        line.SetFilter(Type, '<>%1', line.Type::" ");
        if line.FindFirst() then begin
            Rec."Dimension Set ID" := line."Dimension Set ID";
            Rec.Modify(true);
        end;
    end;
}