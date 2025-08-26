pageextension 50038 PurchaseInvoiceExt extends "Purchase Invoice"
{

    layout
    {
        modify("No.")
        {
            trigger OnAssistEdit()
            begin
                exit;
            end;
        }
        modify("Vendor Invoice No.")
        {
            Visible = false;
        }
        modify("Prices Including VAT")
        {
            Visible = hide;
        }

        addafter(Status)
        {
            field("Preview 1"; Rec."Preview 1")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("GRN NO"; Rec."GRN NO")
            {
                ApplicationArea = all;
                visible = hide = true;
                Editable = false;
            }
            field("PO NO"; Rec."PO NO")
            {
                ApplicationArea = all;
                visible = hide = true;
                Editable = false;
            }
            field("Preview FA"; Rec."Preview FA")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Sender ID"; Rec."Sender ID")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Subject of Procurement"; Rec."Subject of Procurement")
            {
                ApplicationArea = all;//h.d batch1
                editable = hide = false;
                //  ApplicationArea = all;

                caption = 'Document Narration';
                // visible = hide = true;

            }
            field("Attachment Link"; Rec."Attachment Link")
            {
                ApplicationArea = all;
                Visible = hide = false;
            }
            field("Process Flow Document"; Rec."Process Flow Document")
            {
                Caption = 'Process Flow ID';
                ApplicationArea = all;
                Visible = hide = false;
            }
        }
        modify("Posting Date")
        {
            trigger OnAfterValidate()
            begin
                if not curdate(Rec."Posting Date") then
                    Error('Posting Date Not Within Current Financial Year');
            end;
        }
        modify("Document Date")
        {
            trigger OnAfterValidate()
            begin
                if not curdate(Rec."Document Date") then
                    Error('Document Date Not Within Current Financial Year');
            end;
        }
        modify("Buy-from Vendor Name")
        {
            trigger OnLookup(var Text: Text): Boolean
            var
                vend: Record Vendor;
                vendlist: page "Vendor Lookup";
                pursetup: Record "Purchases & Payables Setup";
            begin
                pursetup.Get();
                if (ventype = 'Staff') and (direct = false) then begin
                    vend.Reset();
                    vend.SetRange(status, vend.status::Approved);
                    vend.SetRange("Vendor Type", vend."Vendor Type"::Staff);
                    if vend.FindFirst() then begin
                        if page.RunModal(page::"Vendor Lookup", vend) = action::LookupOK then begin
                            if vend."Currency Code" <> 'UGX' then
                                Error('Vendor can not be selected as its currency is not UGX');//h.d batch 1
                            rec.Validate("Buy-from Vendor No.", vend."No.");
                            Rec.Validate("Posting No. Series", pursetup."Posted Staff Invoice");
                        end;
                    end;
                end else if direct = true then begin
                    vend.Reset();
                    vend.SetRange(status, vend.status::Approved);
                    // vend.SetFilter("Vendor Type", '<>%1', vend."Vendor Type"::Staff);
                    if vend.FindFirst() then begin
                        if page.RunModal(page::"Vendor Lookup", vend) = action::LookupOK then begin
                            rec.Validate("Buy-from Vendor No.", vend."No.");
                            Rec.Validate("Posting No. Series", pursetup."Posted Direct Invoice");
                        end;
                    end;
                end
                else if cash = true then begin
                    vend.Reset();
                    vend.SetRange(status, vend.status::Approved);
                    if vend.FindFirst() then begin
                        if page.RunModal(page::"Vendor Lookup", vend) = action::LookupOK then begin
                            rec.Validate("Buy-from Vendor No.", vend."No.");//cash
                            Rec.Validate("Posting No. Series", pursetup."Posted cash Invoice");
                        end;
                    end;
                end
                else begin
                    vend.Reset();
                    vend.SetRange(status, vend.status::Approved);
                    vend.SetFilter("Vendor Type", '<>%1', vend."Vendor Type"::Staff);
                    if vend.FindFirst() then begin
                        if page.RunModal(page::"Vendor Lookup", vend) = action::LookupOK then begin
                            if vend."Currency Code" <> 'UGX' then
                                Error('Vendor can not be selected as its currency is not UGX');//h.d batch 1
                            rec.Validate("Buy-from Vendor No.", vend."No.");
                        end;
                    end;
                end
            end;
        }
        modify("VAT Bus. Posting Group")
        {
            Visible = hide;
        }
        modify("Buy-from Vendor No.")
        {
            trigger OnAfterValidate()
            var
                vend: Record Vendor;
            begin

            end;

            trigger OnLookup(var Text: Text): Boolean
            var
                vend: Record Vendor;
                vendlist: page "Vendor Lookup";
                pursetup: Record "Purchases & Payables Setup";
            begin
                pursetup.Get();
                if (ventype = 'Staff') and (direct = false) then begin
                    vend.Reset();
                    vend.SetRange(status, vend.status::Approved);
                    vend.SetRange("Vendor Type", vend."Vendor Type"::Staff);
                    if vend.FindFirst() then begin
                        if page.RunModal(page::"Vendor Lookup", vend) = action::LookupOK then begin
                            if vend."Currency Code" <> 'UGX' then
                                Error('Vendor can not be selected as its currency is not UGX');//h.d batch 1
                            rec.Validate("Buy-from Vendor No.", vend."No.");
                            Rec.Validate("Posting No. Series", pursetup."Posted Staff Invoice");
                        end;
                    end;
                end else if direct = true then begin
                    vend.Reset();
                    vend.SetRange(status, vend.status::Approved);
                    // vend.SetRange("Vendor Type", vend."Vendor Type"::Staff);
                    if vend.FindFirst() then begin
                        if page.RunModal(page::"Vendor Lookup", vend) = action::LookupOK then begin
                            rec.Validate("Buy-from Vendor No.", vend."No.");
                            Rec.Validate("Posting No. Series", pursetup."Posted Direct Invoice");
                        end;
                    end;
                end

                else if cash = true then begin
                    vend.Reset();
                    vend.SetRange(status, vend.status::Approved);
                    if vend.FindFirst() then begin
                        if page.RunModal(page::"Vendor Lookup", vend) = action::LookupOK then begin
                            rec.Validate("Buy-from Vendor No.", vend."No.");//cash
                            Rec.Validate("Posting No. Series", pursetup."Posted cash Invoice");
                        end;
                    end;
                end

                else begin
                    vend.Reset();
                    vend.SetRange(status, vend.status::Approved);
                    vend.SetFilter("Vendor Type", '<>%1', vend."Vendor Type"::Staff);
                    if vend.FindFirst() then begin
                        if page.RunModal(page::"Vendor Lookup", vend) = action::LookupOK then begin
                            rec.Validate("Buy-from Vendor No.", vend."No.");
                            if vend."Currency Code" <> 'UGX' then
                                Error('Vendor can not be selected as its currency is not UGX');//h.d batch 1
                            // Rec.Validate("Posting No. Series", pursetup."Posted Staff Invoice");
                        end;
                    end;
                end;
            end;
        }
        modify("Buy-from Address")
        {
            Editable = false;
        }
        modify("Buy-from City")
        {
            Editable = false;
        }
        modify("Buy-from Post Code")
        {
            Editable = false;
        }
        modify("Buy-from Country/Region Code")
        {
            Editable = false;
        }
        addafter("Buy-from Vendor Name")
        {
            field("Vendor Type"; Rec."Vendor Type")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
        addafter(status)
        {
            field("WHT Business Posting Group"; Rec."WHT Business Posting Group")
            {
                ApplicationArea = all;
                Visible = hide;
            }
        }
        modify("Currency Code")
        {
            Editable = false;
        }
    }


    actions
    {
        modify(SendApprovalRequest)
        {
            trigger OnBeforeAction()
            var
                line: Record "Purchase Line";
                head: Record "Purchase Header";
                attchment: Record 1173;
                vend: Record Vendor;
            begin
                // line.Reset();
                // line.SetRange("Document No.", Rec."No.");
                // line.setfilter(type, '<>%1', line.Type::"Fixed Asset");
                // if line.FindFirst() then
                //     repeat

                //     until line.Next() = 0;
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
                if (Rec."Vendor Type" = Rec."Vendor Type"::Staff) and (direct = false) then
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
                            if (Rec."Vendor Type" <> Rec."Vendor Type"::Staff) and (direct <> true) then
                                line.TestField("WHT Business Posting Group");
                            if (Rec."Vendor Type" <> Rec."Vendor Type"::Staff) and (direct <> true) then
                                line.TestField("VAT Prod. Posting Group");
                        until line.Next() = 0;
                    end;
                end;
                Rec."Sender ID" := UserId;
                rec.encumdate := CurrentDateTime;
                Rec."Preview 1" := false;
                Rec."Preview fa" := false;
                refrh();
                rec.Modify();
            end;

            trigger OnAfterAction()
            var
                apprvalentry: Record "Approval Entry";
                line: Record "Purchase Line";
                whtamt: Decimal;
                user: record "User Setup";
                smtp: Codeunit smtpmail;
                notif: record "Notification Matrix";
                PurchLine: Record "Purchase Line";
                itemrec: Record item;
                invepostset: Record "General Posting Setup";
                farec: Record "FA Depreciation Book";
                fapostset: Record "FA Posting Group";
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
                apprvalentry.SetFilter(Status, '%1|%2', apprvalentry.Status::Open, apprvalentry.Status::Created);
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
                    apprvalentry.Reset();
                    apprvalentry.SetRange("Record ID to Approve", Rec.RecordId);
                    if apprvalentry.FindFirst() then;
                    if rec."Vendor Type" <> rec."Vendor Type"::staff then
                        if rec.Direct = false then begin
                            user.Reset();
                            if user.get(apprvalentry."Approver ID") then
                                smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 usersetup mail', user."E-Mail");
                            if notif.get then;
                            if apprvalentry."Sequence No." = 1 then begin
                                if notif."Purchase invoice To1" <> '' then
                                    smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."Purchase invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                                //Message('%1 approval entry me se purchinv to 1', notif."Purchase invoice To1");
                            end;
                            //  else
                            //     if apprvalentry."Sequence No." = 2 then begin
                            //         if notif."Purchase invoice To2" <> '' then
                            //             smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."Purchase invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //         //Message('%1 approval entry me se purchinv to 2 jb seq 2 hoga jb aaegi', notif."Purchase invoice To2");
                            //     end;
                            if notif."Purchase invoice cc1" <> '' then
                                smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."Purchase invoice cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 approval entry me se purchinv cc1', notif."Purchase invoice cc1");
                            if notif."Purchase invoice cc2" <> '' then
                                smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."Purchase invoice cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 approval entry me se purchinv cc2', notif."Purchase invoice cc2");
                            if notif."Purchase invoiceCC3" <> '' then
                                smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."Purchase invoiceCC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 approval entry me se purchinv cc3', notif."Purchase invoicecc3");

                        end;
                    if rec.Direct = true then begin
                        //if notif.get then;
                        user.Reset();
                        if user.get(apprvalentry."Approver ID") then
                            smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        if notif.get then;
                        if apprvalentry."Sequence No." = 1 then begin
                            if notif."direct invoice To1" <> '' then
                                smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."direct invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 drect inv to1  purchinc ke page se', notif."direct invoice To1");
                        end;
                        // else
                        //     if apprvalentry."Sequence No." = 2 then begin
                        //         if notif."direct invoice To2" <> '' then
                        //             smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."direct invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //         //Message('%1 drect to2  purchinc ke page se', notif."direct invoice To2");

                        //     end;
                        if notif."direct invoice cc1" <> '' then
                            smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."direct invoice cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 drect cc1  purchinc ke page se', notif."direct invoice cc1");
                        if notif."direct invoice cc2" <> '' then
                            smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."direct invoice cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 drect cc1  purchinc ke page se', notif."direct invoice cc2");
                        if notif."direct invoiceCC3" <> '' then
                            smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."direct invoiceCC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                        //Message('%1 drect cc3  purchinc ke page se', notif."direct invoicecc3");
                        //                         //        
                    end;

                    if rec."Vendor Type" = rec."Vendor Type"::Staff then
                        if rec.Direct = false then begin
                            user.Reset();
                            if user.get(apprvalentry."Approver ID") then
                                smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            if notif.get then;
                            if apprvalentry."Sequence No." = 1 then begin
                                if notif."staff invoice To1" <> '' then
                                    smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."staff invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                                //Message('%1 staff inv to1  purchinc ke page se', notif."staff invoice To1");
                            end;
                            // else
                            //     if apprvalentry."Sequence No." = 2 then begin
                            //         if notif."staff invoice To2" <> '' then
                            //             smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."staff invoice To2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //         //Message('%1 staff to2  purchinc ke page se', notif."staff invoice To2");
                            //     end;
                            if notif."staff invoice cc1" <> '' then
                                smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."staff invoice cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 staff cc1  purchinc ke page se', notif."staff invoice cc1");
                            if notif."staff invoice cc2" <> '' then
                                smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."staff invoice cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 staff cc2  purchinc ke page se', notif."staff invoice cc2");
                            if notif."staff invoiceCC3" <> '' then
                                smtp.sendforapprover(rec."Sender ID", 'Invoice', rec."No.", apprvalentry."Approver ID", notif."staff invoiceCC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                            //Message('%1 staff cc3  purchinc ke page se', notif."staff invoicecc3");
                            //        
                        end



                end;


                PurchLine.Reset();
                PurchLine.SetRange("Document No.", PurchaseHeader."No.");
                PurchLine.SetRange("Document Type", PurchLine."Document Type"::Invoice);
                if PurchLine.FindFirst() then
                    repeat
                        if PurchLine.Type = PurchLine.Type::Item then begin
                            if itemrec.get(PurchLine."No.") then
                                if invepostset.get(PurchLine."Gen. Bus. Posting Group", PurchLine."Gen. Prod. Posting Group") then begin
                                    PurchLine.postingaccountno := invepostset."Purch. Account";
                                    PurchLine.Modify();
                                END;
                        end else if PurchLine.type = PurchLine.type::"G/L Account" then begin
                            PurchLine.postingaccountno := PurchLine."No.";
                            PurchLine.Modify();
                        END else
                            if PurchLine.Type = PurchLine.Type::"Fixed Asset" then begin
                                farec.setrange("FA No.", PurchLine."No.");
                                if farec.FindFirst() then begin
                                    fapostset.SetRange(Code, FARec."FA Posting Group");
                                    if fapostset.FindFirst() then begin
                                        PurchLine.postingaccountno := fapostset."Acquisition Cost Account";
                                        PurchLine.Modify();
                                    END;
                                end;
                            end;

                    until PurchLine.Next() = 0;






                // user.Reset();
                // if user.get(apprvalentry."Approver ID") then
                //     smtp.sendforapprover(userid, Format(apprvalentry."Document Type"), rec."No.", apprvalentry."Approver ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                // Message('%1 usersetup mail', user."E-Mail");
                // if notif.get then;
                // if notif."Purchase invoice To1" <> '' then
                //     smtp.sendforapprover(UserId, 'Invoice', rec."No.", apprvalentry."Sender ID", notif."Purchase invoice To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                // Message('%1 To1', notif."Purchase invoice To1");
                // if notif."Purchase invoice cc1" <> '' then
                //     smtp.sendforapprover(UserId, 'Invoice', rec."No.", apprvalentry."Sender ID", notif."Purchase invoice cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                // Message('%1 To2', notif."Purchase invoice cc1");
                // if notif."Purchase invoice cc2" <> '' then
                //     smtp.sendforapprover(UserId, 'Invoice', rec."No.", apprvalentry."Sender ID", notif."Purchase invoice cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                // Message('%1 To2', notif."Purchase invoice cc2");
                // if notif."Purchase invoiceCC3" <> '' then
                //     smtp.sendforapprover(UserId, 'Invoice', rec."No.", apprvalentry."Sender ID", notif."Purchase invoiceCC3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                // Message('%1 To2', notif."Purchase invoicecc3");
            end;

            // end;
        }
        addafter(Post)
        {
            action(Refresh)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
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
        }
        modify(Preview)
        {
            Visible = false;

        }
        addafter(Preview)
        {
            action(Preview1)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Preview Posting';
                Image = ViewPostedOrder;
                Promoted = true;
                PromotedCategory = Category6;
                ShortCutKey = 'Ctrl+Alt+F9';
                ToolTip = 'Review the different types of entries that will be created when you post the document or journal.';

                trigger OnAction()
                var
                    PurchPostYesNo: Codeunit "Purch.-Post (Yes/No)";
                    PH: Record "Purchase Header";
                begin
                    Rec."Preview 1" := true;
                    Rec.Modify();
                    Commit();
                    PurchPostYesNo.Preview(Rec);


                end;
            }
            action(PreviewFA)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Preview Posting FA Ledger Entry';
                Image = ViewPostedOrder;
                Promoted = true;
                PromotedCategory = Category6;
                ShortCutKey = 'Ctrl+Alt+F9';
                ToolTip = 'Review the different types of entries that will be created when you post the document or journal.';

                trigger OnAction()
                var
                    PurchPostYesNo: Codeunit "Purch.-Post (Yes/No)";
                    PH: Record "Purchase Header";
                    PurchPost: Codeunit 50001;
                    Pl: Record "Purchase Line";
                    FAPage: Page "FA Ledger Entries Copy";
                    FATable: record "FA Ledger Entry Copy";

                begin


                    pl.Reset();
                    Pl.SetRange("Document No.", rec."No.");
                    Pl.SetRange(Type, purchline.Type::"Fixed Asset");
                    if Pl.FindSet() then
                        // repeat
                        PurchPost.POSTFALedgerCopy(Rec, Pl);//H.d 04042025
                    Rec."Preview fa" := true;
                    Rec.Modify();
                    Commit();
                    FATable.Reset();
                    FATable.SetRange("Document No.", rec."No.");
                    if FATable.FindFirst() then
                        page.Runmodal(50079, FATable);
                end;
            }

        }
        modify(PostAndNew)
        {
            Visible = false;
        }
        modify(PostAndPrint)
        {
            Visible = false;
        }
        modify(PostBatch)
        {
            Visible = false;
        }
        modify(Post)
        {
            Visible = false;
            trigger OnBeforeAction()
            var
                attchment: Record 1173;
                vend: Record Vendor;
                line: Record "Purchase Line";
            begin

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

                line.Reset();
                line.SetRange("Document Type", Rec."Document Type");
                line.SetRange("Document No.", Rec."No.");
                line.SetFilter(Type, '<>%1', line.Type::" ");
                if line.FindFirst() then
                    repeat
                        line.TestField("Shortcut dimension 9");
                        line.TestField("Shortcut dimension 10");
                    until line.Next() = 0;
                if (Rec."Vendor Type" = Rec."Vendor Type"::Staff) and (Rec.Direct = false) then begin
                    Rec.TestField("Attachment Link");
                end else begin
                    // attchment.Reset();
                    // attchment.SetRange("Table ID", 38);
                    // attchment.SetRange("Document Type", attchment."Document Type"::Invoice);
                    // attchment.SetRange("No.", rec."No.");
                    // if not attchment.FindFirst() then
                    //     if rec."Vendor Type" = rec."Vendor Type"::Staff then
                    //         Error('There should an file attached with the invoice');
                end;
                rec.TestField("Currency Code");
                UserSetup.RESET;
                UserSetup.SETRANGE("User ID", USERID);
                UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '<>%1', UserSetup."Access Purchase invoice"::Post);
                IF UserSetup.FINDFIRST THEN
                    ERROR('You do not have permission to post Purchase invoice')
            end;
        }
        addafter(Post)
        {
            action(FindIncosistency)
            {
                // ApplicationArea = all;
                // Promoted = true;
                // PromotedCategory = Process;
                RunObject = codeunit 50050;
            }
        }
        modify(Release)
        {
            Visible = false;
        }
        // modify(Reopen)
        // {
        //     Visible = false;
        // }
    }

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

    trigger OnDeleteRecord(): Boolean
    begin
        ERROR('You can not delete the Puchase Order');
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You can not delete the Puchase invoice');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::Post);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open Purchase invoice');
        //ERROR('You do not have Permission to Delete Purchase Quote');
        //PRU_DD 1.10
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        purhead: Record "Purchase Header";
        pursetp: Record "Purchases & Payables Setup";
    begin
        pursetp.get();
        // if direct = true then
        //     Rec.Direct := true;

        if (ventype = 'Staff') and (direct = false) and (cash = false) then begin
            rec."Vendor Type" := rec."Vendor Type"::Staff;
            rec."Posting No. Series" := pursetp."Posted Staff Invoice";
        end;


        if direct = true then begin
            Rec.Direct := true;
            Rec."Posting No. Series" := pursetp."Posted Direct Invoice";
        end;
        if cash = true then begin
            Rec.cash := true;
            Rec."Posting No. Series" := pursetp."Posted cash Invoice";
        end;
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //  ERROR('You do not have Permission to Change Purchase Quote Details');
    end;

    trigger OnModifyRecord(): Boolean
    var
        purpay: Record "Purchases & Payables Setup";
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        purpay.Get();
        if (Rec."Vendor Type" = Rec."Vendor Type"::Staff) and (Rec.Direct = false) and (cash = false) then begin
            Rec."Posting No. Series" := purpay."Posted Staff Invoice";
            Rec.Modify();
        end
        else if Rec.cash = true then begin
            Rec."Posting No. Series" := purpay."Posted cash Invoice";
            Rec.Modify();
        end
        else if Rec.Direct = true then begin
            Rec."Posting No. Series" := purpay."Posted Direct Invoice";
            Rec.Modify();
        end;

        //    ERROR('You do not have Permission to Change Purchase Quote Details');
        //PRU_DD 1.10
    end;



    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);


        //   ERROR('You do not have Permission to add new Purchase Quote Details');
        //PRU_DD 1.10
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
            // rec."GRN NO" := pl."Receipt No.";
            // rec."PO NO" := pl.

        end;
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase invoice", '%1', UserSetup."Access Purchase invoice"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
    end;



    trigger OnOpenPage()
    begin
        if Rec."Vendor Type" = rec."Vendor Type"::Staff then begin
            if cash = false then begin
                captiontext := 'Staff Invoice';
                hide := false;
                ventype := 'Staff';
                edit := true;
            end;
        end
        else begin
            edit := false;
            hide := true;
            captiontext := 'Purchase Invoice';
        end;

        if Rec.Direct = true then begin
            direct := true;
            edit := true;
            hide := false;
            captiontext := 'Direct Invoice';
        end
        else
            direct := false;

        if Rec.cash = true then begin
            cash := true;
            edit := true;
            hide := false;
            captiontext := 'cash Management Invoice';
        end
        else
            cash := false;

        CurrPage.PurchLines.Page.openvalidation();
        CurrPage.PurchLines.Page.new(hide);
        CurrPage.PurchLines.Page.new2(edit);

        CurrPage.Caption := captiontext;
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
    end;

    procedure curdate(dt: date): Boolean
    var
        mnth: Integer;
        year: Integer;
        startdate: Date;
        enddate: Date;
    begin
        mnth := Date2DMY(Today, 2);
        year := Date2DMY(Today, 3);
        if mnth < 7 then begin
            startdate := DMY2Date(1, 7, year - 1);
            enddate := DMY2Date(30, 6, year);
        end else begin
            startdate := DMY2Date(1, 7, year);
            enddate := DMY2Date(30, 6, year + 1);
        end;
        if dt < startdate then
            exit(false);
        if dt > enddate then
            exit(false);

        exit(true);
    end;

    var
        myInt: Integer;
        hide: Boolean;
        PurchLine: Record "Purchase Line";
        UserSetup: Record 91;
        GSTLocRegNo: Boolean;
        IsRateChangeEnabled: Boolean;
        PurchaseHeader: Record 38;
        PostingDate: Date;
        PurchaseOrder: Page 50;
        PurchSetup: Record 312;
        Location: Record 14;
        captiontext: Text;
        ventype: text;
        direct, edit : Boolean;
        cash: Boolean;
}