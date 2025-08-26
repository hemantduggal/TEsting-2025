pageextension 50041 PurchaseOrderListExt extends "Purchase Order List"
{
    layout
    {
        addafter("No.")
        {
            field("Subject of Procurement"; Rec."Subject of Procurement")
            {
                ApplicationArea = all;
            }
            field("SystemCreatedAt"; Rec.SystemCreatedAt)
            {
                ApplicationArea = all;
            }


        }
    }
    actions
    {
        modify(SendApprovalRequest)
        {
            trigger OnBeforeAction()
            var
                smtp: Codeunit smtpmail;
                user: Record "User Setup";
                noti: Record Notifications;
                attchment: Record 1173;
                purcline: Record "Purchase Line";
                line: Record "Purchase Line";
            begin
                line.Reset();
                line.SetRange("Document No.", Rec."No.");
                line.SetFilter("No.", '<>%1', '');
                if line.FindFirst() then begin
                    repeat
                        if line.Type <> line.Type::"Fixed Asset" then
                            line.TestField("Gen. Prod. Posting Group");
                        line.TestField("WHT Business Posting Group");
                        line.TestField("VAT Prod. Posting Group");
                    until line.Next() = 0;
                end;

                rec.TestField("Location Code");
                rec.TestField("Document Date");
                rec.TestField("Purchase Type");
                rec.TestField("Currency Code");

                line.reset();
                line.SetRange("Document No.", Rec."No.");
                if line.FindSet() then
                    repeat
                        if line.Type = line.Type::Item then begin
                            // Rec.TestField(Store_Accepted, true);
                            rec.TestField(StoreApprover);
                        end;
                        line.TestField("Shortcut Dimension 1 Code");
                        line.TestField("Shortcut Dimension 2 Code");
                    // line.TestField("WHT Business Posting Group");
                    // line.TestField("WHT Product Posting Group");
                    // line.TestField();
                    until line.Next() = 0;
                rec.TestField(ContractorApprover);
                // rec.TestField(InternalApprover);
                rec.encumdate := CurrentDateTime;
                Rec."Sender ID" := UserId;
                rec.Modify();
                attchment.Reset();
                attchment.SetRange("Table ID", 38);
                // attchment.SetRange("Document Type", attchment."Document Type"::Invoice);
                attchment.SetRange("No.", rec."No.");
                if not attchment.FindFirst() then
                    Error('There should an file attached with the invoice');
                user.Reset();
                if user.get(Rec.StoreApprover) then
                    smtp.sendmail('approval: ', Rec."No.", UserId, '', '', user."E-Mail", 'Approval request for PO no. :' + Rec."No." + 'has been initiated by :' + UserId);
                user.Reset();
                if user.get(Rec.ContractorApprover) then
                    smtp.sendmail('approval: ', Rec."No.", UserId, '', '', user."E-Mail", 'Approval request for PO no. :' + Rec."No." + 'has been initiated by :' + UserId);
                user.Reset();
                if user.get(Rec.InternalApprover) then
                    smtp.sendmail('approval require : ', Rec."No.", UserId, '', '', user."E-Mail", 'Approval request for PO no. :' + Rec."No." + 'has been initiated by :' + UserId);
                Rec.TestField("Buy-from Vendor No.");
                purcline.SetRange("Document Type", rec."Document Type");
                purcline.SetRange("Document No.", rec."No.");
                if purcline.FindFirst() then
                    repeat
                        purcline.TestField("Shortcut Dimension 1 Code");
                        purcline.TestField("Shortcut Dimension 2 Code");
                    until purcline.Next() = 0;
            end;

            trigger OnAfterAction()
            var
                apprvalentry: Record "Approval Entry";
                line: Record "Purchase Line";
                whtamt: Decimal;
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
                // apprvalentry.SetFilter(Status, '%1|%2', apprvalentry.Status::Open, apprvalentry.Status::Created);
                apprvalentry.SetRange("Record ID to Approve", Rec.RecordId);
                if apprvalentry.FindFirst() then begin
                    repeat
                        Rec.CalcFields(Amount, "Amount Including VAT");
                        apprvalentry."Vendor Name" := Rec."Buy-from Vendor Name";
                        apprvalentry.Amount := Rec.Amount;
                        apprvalentry."Total Amount (Inc. Vat)" := Rec."Amount Including VAT";
                        apprvalentry."Vat Amount" := Rec."Amount Including VAT" - Rec.Amount;
                        apprvalentry."WHT Amount" := whtamt;
                        apprvalentry.Modify(true);
                    until apprvalentry.Next() = 0;
                end;

            end;
        }

    }

    trigger OnAfterGetRecord()
    var
        purchinv: record "Purch. Inv. Header";
        wht: record "WHT Entry";
        c: integer;
        c1: integer;

    begin
        Rec.SetRange("Short Close", false);


        purchinv.Reset();
        purchinv.SetFilter("Prepayment Order No.", Rec."No.");
        if purchinv.FindFirst() then begin
            clear(c);
            clear(c1);
            wht.Reset();
            wht.SetRange("Document No.", purchinv."No.");
            wht.SetFilter(Amount, '<>%1', 0);
            if wht.findset then begin
                repeat
                    c := wht.Count;
                until wht.Next() = 0;
            end;

            wht.Reset();
            // wht.SetAutoCalcFields(Closed);
            wht.SetRange("Document No.", purchinv."No.");
            wht.SetRange(Closed, true);
            wht.SetFilter(Amount, '<>%1', 0);
            if wht.findset then begin
                repeat
                    c1 := wht.Count;
                until wht.Next() = 0;

            end;

            if c = c1 then begin
                rec.Status := rec.Status::Released;//Prepay
                // rec.Modify();
            end;                                  // rec.modify;

        end;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        ERROR('You can not delete the Puchase Order');
    end;

    trigger OnOpenPage()
    var
        purchinv: record "Purch. Inv. Header";
        wht: record "WHT Entry";
        c: integer;
        c1: integer;
    begin
        rec.SetRange("No. Series", 'P-ORD');
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::" ");
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open Purchase Order');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);


        purchinv.Reset();
        purchinv.SetFilter("Prepayment Order No.", Rec."No.");
        if purchinv.FindFirst() then begin
            clear(c);
            clear(c1);
            wht.Reset();
            wht.SetRange("Document No.", purchinv."No.");
            wht.SetFilter(Amount, '<>%1', 0);
            if wht.findset then begin
                repeat
                    c := wht.Count;
                until wht.Next() = 0;
            end;

            wht.Reset();
            // wht.SetAutoCalcFields(Closed);
            wht.SetRange("Document No.", purchinv."No.");
            wht.SetRange(Closed, true);
            wht.SetFilter(Amount, '<>%1', 0);
            if wht.findset then begin
                repeat
                    c1 := wht.Count;
                until wht.Next() = 0;

            end;

            if c = c1 then begin
                rec.Status := rec.Status::Released;//Prepay
                // rec.Modify();
            end;                                  // rec.modify;

        end;
    end;


    trigger OnModifyRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have Permission to Change Purchase Order Details');
        //PRU_DD 1.10
    end;


    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //PRU_DD 1.10
    end;


    var
        myInt: Integer;
        UserSetup: Record 91;
        PurchaseHeader: Record 38;
}