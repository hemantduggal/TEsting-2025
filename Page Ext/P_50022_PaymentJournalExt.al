
pageextension 50022 PaymentJournalExt extends "Payment Journal"
{
    // DeleteAllowed= 

    layout
    {
        modify("Bal. Account No.")
        {
            trigger OnAfterValidate()
            begin

            end;
        }
        modify(AppliesToDocNo)
        {

            trigger OnAfterValidate()
            var
                pih: record "Purch. Inv. Header";
            begin
                //     pih.Reset();
                //     if pih.get(rec."Applies-to Doc. No.") then;
                //     rec.Description := pih."Subject of Procurement";
                //     rec.Modify();

            end;




            // trigger OnAfterAfterLookup(Selected: RecordRef)
            // var
            //     pih: record "Purch. Inv. Header";

            // begin
            //     pih.Reset();
            //     if pih.get(rec."Applies-to Doc. No.") then;
            //     // Selected.SetTable(pih);
            //     message('Des..%1', pih."Subject of Procurement");
            //     rec.Description := pih."Subject of Procurement";
            //     // rec.Validate(Description, pih."Subject of Procurement");
            //     rec.Modify();

            // end;


        }

        // moveafter("Account No."; accname)
        addafter("Account No.")
        {
            field(AccName1; AccName1)
            {
                Caption = 'Account Name';
                ApplicationArea = all;
            }
            field("Preview posting"; Rec."Preview posting")
            {
                ApplicationArea = all;
                Editable = false;

            }
        }
        /*
        modify("Shortcut Dimension 1 Code")
        {
            Editable = (Rec."Applies-to Doc. No." = '') or (Rec."Journal Template Name" = 'CASH PAYME');
        }
        modify("Shortcut Dimension 2 Code")
        {
            Editable = (Rec."Applies-to Doc. No." = '') or (Rec."Journal Template Name" = 'CASH PAYME');
        }
        modify(ShortcutDimCode3)
        {
            Editable = (Rec."Applies-to Doc. No." = '') or (Rec."Journal Template Name" = 'CASH PAYME');
        }
        modify(ShortcutDimCode4)
        {
            Editable = (Rec."Applies-to Doc. No." = '') or (Rec."Journal Template Name" = 'CASH PAYME');
        }
        modify(ShortcutDimCode5)
        {
            Editable = (Rec."Applies-to Doc. No." = '') or (Rec."Journal Template Name" = 'CASH PAYME');
        }
        modify(ShortcutDimCode6)
        {
            Editable = (Rec."Applies-to Doc. No." = '') or (Rec."Journal Template Name" = 'CASH PAYME');
        }
        modify(ShortcutDimCode8)
        {
            Editable = (Rec."Applies-to Doc. No." = '') or (Rec."Journal Template Name" = 'CASH PAYME');
        }
        modify(ShortcutDimCode7)
        {
            Editable = (Rec."Applies-to Doc. No." = '') or (Rec."Journal Template Name" = 'CASH PAYME');
        }
*/
        addafter("Has Payment Export Error")
        {
            field(SD92; Rec.SD92)
            {
                ApplicationArea = all;
                Visible = false;
            }
            field(SD102; Rec.SD102)
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("Shortcut dimension 9"; Rec."Shortcut dimension 9")
            {
                ApplicationArea = all;
                CaptionClass = dim9;
                Editable = (Rec."Applies-to Doc. No." = '') or (Rec."Journal Template Name" = 'CASH PAYME');
            }
            field("Shortcut dimension 10"; Rec."Shortcut dimension 10")
            {
                ApplicationArea = all;
                CaptionClass = dim10;
                Editable = (Rec."Applies-to Doc. No." = '') or (Rec."Journal Template Name" = 'CASH PAYME');
            }

        }
        addafter(CurrentJnlBatchName)
        {
            field(Status; Rec.Status)
            {
                ApplicationArea = all;
            }
        }
        modify(Amount)
        {
            // Editable = Rec."Applies-to Doc. No." = '';
            Editable = false;
        }
        modify("Amount (LCY)")
        {
            // Editable = Rec."Applies-to Doc. No." = '';
            Editable = true;
        }
        // modify(AppliesToDocNo)
        // {
        //     trigger OnLookup(var Text: Text): Boolean
        //     var
        //         PaymentToleranceMgt: Codeunit "Payment Tolerance Management";
        //         AccType: Enum "Gen. Journal Account Type";
        //         AccNo: Code[20];
        //         IsHandled: Boolean;
        //         wht: Record "WHT Entry";
        //         vat: Record "VAT Entry";
        //     begin
        //         wht.SetRange(Closed, false);
        //         if wht.FindFirst() then
        //             if rec."Applies-to Doc. Type" = rec."Applies-to Doc. Type"::"WHT entry" then
        //                 if Page.RunModal(Page::"WHT Entry", wht) = Action::LookupOK then begin
        //                     Rec."Applies-to Doc. No." := wht."Document No.";
        //                     Rec.Amount := wht.Amount;
        //                     rec.entryno := wht."Entry No.";
        //                 end;
        //         if rec."Applies-to Doc. Type" = rec."Applies-to Doc. Type"::"Vat entry" then
        //             if Page.RunModal(Page::"VAT Entries", vat) = Action::LookupOK then begin
        //                 Rec."Applies-to Doc. No." := vat."Document No.";
        //                 rec.Amount := vat.Amount;
        //                 Rec.entryno := vat."Entry No.";
        //             end;
        //     end;
        // }
        addafter("Amount (LCY)")
        {
            field(transactionID; Rec.transactionID)
            {
                ApplicationArea = all;
            }
            field("WHT Business Posting Group"; Rec."WHT Business Posting Group")
            {
                Caption = 'WHT Bus. Posting Group';
                ApplicationArea = all;
            }
            field("WHT Product Posting Group"; Rec."WHT Product Posting Group")
            {
                Caption = 'WHT Prod. Posting Group';
                // ApplicationArea = all;
            }
            field("Dimension Set ID"; Rec."Dimension Set ID")
            {
                ApplicationArea = all;
                Editable = true;
            }
        }
        addbefore("Account Type")
        {
            field(bankaccount; Rec.bankaccount)
            {
                ApplicationArea = all;
            }
            field("EFT/Document No."; Rec."EFT/Document No.")
            {
                ApplicationArea = all;
            }
        }
        modify("Recipient Bank Account")
        {
            trigger OnBeforeValidate()
            var
                VendBanA: Record "Vendor Bank Account";
            begin
                if VendBanA.Get(rec."Recipient Bank Account") then begin
                    if VendBanA.Status <> VendBanA.Status::Released then
                        Error('Status must be released');
                end;
            end;
        }
        modify("Account No.")
        {
            trigger OnLookup(var Text: Text): Boolean
            var
                vend: Record Vendor;
                emp: Record Employee;
                def: Record "Default Dimension";
                genledsetup: Record "General Ledger Setup";
                glacc: record "G/L Account";
                cust: record Customer;
                bnk: record "Bank Account";
                fixedasset: record "Fixed Asset";
                ic: record "IC Partner";

            begin
                if Rec."Account Type" = Rec."Account Type"::Vendor then begin
                    vend.Reset();
                    vend.SetRange(status, vend.status::Approved);
                    if Page.RunModal(page::"Vendor List", vend) = Action::LookupOK then begin
                        vend.TestField(status, vend.status::Approved);
                        AccName1 := vend.Name;
                        Rec.Validate("Account No.", vend."No.");
                    end;
                end else
                    if rec."Account Type" = rec."Account Type"::Employee then begin
                        emp.Reset();
                        emp.SetRange(Status, emp.Status::Active);
                        if Page.RunModal(Page::"Employee List", emp) = Action::LookupOK then begin
                            Rec.Validate("Account No.", emp."No.");
                            AccName1 := emp.FullName();
                        end;

                        genledsetup.Get();
                        def.Reset();
                        def.SetRange("Table ID", Database::Employee);
                        def.SetRange("No.", emp."No.");
                        def.SetRange("Dimension Code", genledsetup."Shortcut Dimension 9");
                        if def.FindFirst() then
                            Rec."Shortcut dimension 9" := def."Dimension Value Code";
                        def.Reset();
                        def.SetRange("Table ID", Database::Employee);
                        def.SetRange("No.", emp."No.");
                        def.SetRange("Dimension Code", genledsetup."Shortcut Dimension 10");
                        if def.FindFirst() then
                            Rec."Shortcut dimension 10" := def."Dimension Value Code";

                    end
                    else
                        if rec."Account Type" = rec."Account Type"::"G/L Account" then begin
                            glacc.Reset();

                            if Page.RunModal(Page::"G/L Account List", glacc) = Action::LookupOK then begin
                                Rec.Validate("Account No.", glacc."No.");
                                AccName1 := glacc.Name;
                            end;


                        end
                        else
                            if rec."Account Type" = rec."Account Type"::"Bank Account" then begin
                                bnk.Reset();

                                if Page.RunModal(Page::"Bank Account List", bnk) = Action::LookupOK then begin
                                    Rec.Validate("Account No.", bnk."No.");
                                    AccName1 := bnk.Name;
                                end;


                            end
                            else
                                if rec."Account Type" = rec."Account Type"::Customer then begin
                                    cust.Reset();

                                    if Page.RunModal(Page::"Customer List", cust) = Action::LookupOK then begin
                                        Rec.Validate("Account No.", cust."No.");
                                        AccName1 := cust.Name;
                                    end;

                                end
                                else
                                    if rec."Account Type" = rec."Account Type"::"Fixed Asset" then begin
                                        fixedasset.Reset();

                                        if Page.RunModal(Page::"Fixed Asset List", fixedasset) = Action::LookupOK then begin
                                            Rec.Validate("Account No.", fixedasset."No.");
                                            AccName1 := fixedasset.Description;
                                        end;

                                    end
                                    else
                                        if rec."Account Type" = rec."Account Type"::"IC Partner" then begin
                                            ic.Reset();

                                            if Page.RunModal(Page::"IC Partner List", ic) = Action::LookupOK then begin
                                                Rec.Validate("Account No.", ic.code);
                                                AccName1 := ic.name;
                                            end;
                                        end



            end;

            trigger OnAfterValidate()
            var
                VendBanA: Record "Vendor Bank Account";
                payjrnl: Record "Gen. Journal Line";
                bank: Record "Bank Account";
                vend: Record Vendor;
            begin
                rec.SD9 := glsetup."Shortcut Dimension 9";
                rec.SD10 := glsetup."Shortcut Dimension 10";
                rec.Modify();
                if Rec."Account Type" = Rec."Account Type"::Vendor then begin
                    if vend.get(Rec."Account No.") then;
                    AccName1 := vend.Name;
                    // Error('Vendor Must be Approved');
                end;
                // VendBanA.Reset();
                // VendBanA.SetRange("Vendor No.", payjrnl."Account No.");
                // if VendBanA.FindFirst() then begin
                //     if payjrnl."Bal. Account Type" = payjrnl."Bal. Account Type"::"Bank Account" then
                //         if (VendBanA.Status = VendBanA.Status::open) or (VendBanA.Status = VendBanA.Status::rejected) then;
                //     Error('Status of Account No. should be released from Vendor Bank Account');
                // end;

            end;
        }
    }
    actions
    {
        modify(Preview)
        {
            Visible = false;
            trigger OnBeforeAction()
            begin
                rec."Preview posting" := true;
                rec.Modify();
                Message('Ok');
                Commit();
            end;
        }

        addafter(Preview)
        {
            action(Preview1)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Preview Posting';
                Image = ViewPostedOrder;
                Promoted = true;
                PromotedCategory = Category8;
                ShortCutKey = 'Ctrl+Alt+F9';
                ToolTip = 'Review the different types of entries that will be created when you post the document or journal.';

                trigger OnAction()
                var
                    //  GenJnlPost: Codeunit "Gen. Jnl.-Post";
                    genjnlline: Record "Gen. Journal Line";
                    genjnlline1: record "Gen. Journal Line";
                    // GenJnlPost: Codeunit "Gen. Jnl.-Post";
                    wht: Record "WHT Entry";
                    WHTPostingSetup: Record "WHT Posting Setup";
                    WHTPos: Record "WHT Posting Setup";
                    GenLine1: Record 81;
                    VenodrRec: Record Vendor;
                    VenPostGr: Record "Vendor Posting Group";
                    GenLine: Record "Gen. Journal Line";
                    Genledset: Record "General Ledger Setup";
                    GenJnlPost: Codeunit "Gen. Jnl.-Post";
                    // GenJnlPost: Codeunit "Gen Jnl Post Preview";
                    GenLine2: Record "Gen. Journal Line";
                    batch: record "Gen. Journal Batch";
                    NoSeries: Record "No. Series Line";
                    NoSer: Code[20];

                    user: Record "User Setup";
                    smtp: Codeunit smtpmail;
                    // Batch: Record "Gen. Journal Batch";
                    apprvalentry: Record "Approval Entry";
                    line: Record "Gen. Journal Line";
                    line1: Record "Gen. Journal Line";
                    amount: Decimal;
                    vat: Decimal;
                    DimMgt: Codeunit DimensionManagement;
                    ShortcutDimensionCode: array[8] of Code[20];
                    i: Integer;
                    l1: label 'All dimension must have value';
                    notif: record "Notification Matrix";
                    total: Decimal;
                    accperiod: Record "Accounting Period";
                    year: code[20];
                    available: Decimal;
                    PaymetJournBuffer: Record PaymentJournalBuffer;
                    PaymetJournBuffer1: Record PaymentJournalBuffer;
                    PaymetJournBuffer2: Record PaymentJournalBuffer;
                    DimmeSetId: Integer;
                    line11: Record 81;
                    AnnulCheckBudget: Codeunit AnnulCheckBudget11;
                    apprvlmgt: codeunit "Approvals Mgmt.";
                begin
                    batch.Reset();
                    batch.SetRange("Journal Template Name", rec."Journal Template Name");
                    batch.SetRange(Name, rec."Journal Batch Name");
                    if batch.findfirst then;
                    batch.TestField("BOU Transaction Type");
                    NoSeries.Reset();
                    NoSeries.SetRange("Series Code", batch."No. Series");
                    if NoSeries.FindFirst() then begin
                        NoSer := NoSeries."Last No. Used";
                    end;


                    genjnlline.Reset();
                    genjnlline.SetRange("Journal Template Name", Rec."Journal Template Name");
                    genjnlline.SetRange("Journal Batch Name", rec."Journal Batch Name");
                    if genjnlline.FindFirst() then
                        repeat
                            NoSer := IncStr(NoSer);
                            if batch."No. Series" <> '' then
                                if genjnlline."Document No." <> NoSer then
                                    Error('Gap is not allowed in Document No in line no   %1', genjnlline."Line No.");
                        until genjnlline.Next() = 0;


                    line.Reset();
                    line.SetRange("Journal Template Name", Rec."Journal Template Name");
                    line.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    if line.FindFirst() then begin
                        repeat
                            Clear(ShortcutDimensionCode);
                            DimMgt.GetShortcutDimensions(line."Dimension Set ID", ShortcutDimensionCode);
                            Clear(i);
                            for i := 1 to 8 do begin
                                if ShortcutDimensionCode[i] = '' then
                                    Error(l1);
                            end;
                            line.TestField("Shortcut dimension 9");
                            line.TestField("Shortcut dimension 10");
                            Clear(available);
                            Clear(total);
                            available += line."Available Amount";
                            //  until line11.Next() = 0;
                            //  END;
                            total += line."Amount (LCY)";
                            // Message(' fund check');
                            if Rec."Account Type" = Rec."Account Type"::Employee then
                                if total > available then
                                    Error('Funds Available is %1, trying to post %2..Dimension Set Id %3', available, total, line."Dimension Set ID");
                        until line.Next() = 0;
                    end;

                    genjnlline.Reset();
                    genjnlline.SetRange("Journal Template Name", Rec."Journal Template Name");
                    genjnlline.SetRange("Journal Batch Name", 'Test');
                    if genjnlline.FindFirst() then
                        repeat
                            // genjnlline."Preview posting" := false;
                            genjnlline.Delete();
                        until genjnlline.Next() = 0;
                    Commit();
                    batch.Reset();
                    batch.SetRange("Journal Template Name", rec."Journal Template Name");
                    batch.SetRange("Name", Rec."Journal Batch Name");
                    if batch.FindFirst() then;


                    Commit();
                    genjnlline.Reset();
                    genjnlline.SetRange("Journal Template Name", Rec."Journal Template Name");
                    genjnlline.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    genjnlline.SetRange("Account Type", genjnlline."Account Type"::Vendor);
                    genjnlline.setfilter("Applies-to Doc. Type", '%1|%2', genjnlline."Applies-to Doc. Type"::"WHT entry", genjnlline."Applies-to Doc. Type"::"Vat WHT entry");
                    if genjnlline.FindFirst() then
                        repeat
                            wht.Reset();
                            wht.Get(genjnlline.entryno);
                            // Message('%1..%2', wht."Entry No.", genjnlline.entryno);
                            wht.TestField(Closed, false);
                        until genjnlline.Next() = 0;

                    genjnlline.Reset();
                    genjnlline.SetRange("Journal Template Name", Rec."Journal Template Name");
                    genjnlline.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    genjnlline.SetRange("Account Type", genjnlline."Account Type"::Vendor);
                    if genjnlline.FindFirst() then begin
                        repeat
                            if genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"WHT entry" then begin
                                wht.Reset();
                                wht.Get(genjnlline.entryno);
                                wht.TestField(Closed, false);

                                WHTPos.Reset();
                                WHTPos.SetRange("WHT Business Posting Group", wht."WHT Bus. Posting Group");
                                WHTPos.SetRange("WHT Product Posting Group", wht."WHT Prod. Posting Group");
                                if WHTPos.FindFirst() then;

                                GenLine1.Reset();
                                GenLine1.SetRange("Journal Template Name", genjnlline."Journal Template Name");
                                GenLine1.SetRange("Journal Batch Name", 'Test');
                                if GenLine1.FindLast() then;
                                VenodrRec.Reset();
                                if VenodrRec.get(genjnlline."Account No.") then;
                                VenPostGr.Reset();
                                VenPostGr.SetRange(Code, VenodrRec."Vendor Posting Group");
                                if VenPostGr.FindFirst() then;

                                GenLine.Init();
                                GenLine.TransferFields(genjnlline);
                                GenLine."Journal Batch Name" := 'Test';

                                GenLine."Line No." := GenLine1."Line No." + 10000;
                                GenLine."Account Type" := GenLine."Account Type"::"G/L Account";
                                GenLine."Account No." := WHTPos."Payable WHT Account Code";
                                GenLine.Status := GenLine.Status::Approved;
                                // GenLine."Preview posting" := true;

                                GenLine.Insert();
                                // Commit();
                                // genjnlline."Preview posting" := true;
                                // genjnlline.Modify();
                                // rec.Modify();
                                Commit();
                                //  GenJnlPost.Preview(GenLine);
                                //      GenLine.Delete();
                            END else if genjnlline."Applies-to Doc. Type" = genjnlline."Applies-to Doc. Type"::"Vat WHT entry" then begin//S.M
                                Genledset.Reset();
                                wht.Reset();
                                wht.Get(genjnlline.entryno);
                                wht.TestField(Closed, false);
                                Genledset.Get();
                                GenLine1.Reset();
                                GenLine1.SetRange("Journal Template Name", genjnlline."Journal Template Name");
                                GenLine1.SetRange("Journal Batch Name", 'Test');
                                if GenLine1.FindLast() then;
                                VenodrRec.Reset();
                                if VenodrRec.get(genjnlline."Account No.") then;
                                VenPostGr.Reset();
                                VenPostGr.SetRange(Code, VenodrRec."Vendor Posting Group");
                                if VenPostGr.FindFirst() then;
                                GenLine.Init();
                                GenLine.TransferFields(genjnlline);
                                GenLine."Journal Batch Name" := 'Test';
                                //   GenLine."Document No." := '***';
                                GenLine."Line No." := GenLine1."Line No." + 10000;
                                GenLine."Account Type" := GenLine."Account Type"::"G/L Account";
                                GenLine."Account No." := Genledset."Vat Account";
                                GenLine.Status := GenLine.Status::Approved;
                                // GenLine."Preview posting" := true;
                                // GenLine."Preview posting" := true
                                GenLine.Insert();
                                // genjnlline."Preview posting" := true;
                                // genjnlline.Modify();
                                // genjnlline."Preview posting" := true;
                                // rec.Modify();
                                //     Commit();
                                // Commit();
                                //       GenJnlPost.Preview(GenLine);
                                //    GenLine.Delete();
                            END ELSE begin
                                // rec."Preview posting" := true;
                                // rec.Modify();
                                // genline2.Reset();
                                // genline2.SetRange("Journal Template Name", Rec."Journal Template Name");
                                // genline2.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                                // if genline2.FindFirst() then
                                //     repeat
                                //         genline2."Preview posting" := true;
                                //         genline2.Modify();
                                //     until genline2.Next() = 0;
                                Commit();

                                GenJnlPost.Preview(rec);
                            end;
                        Until genjnlline.Next() = 0;

                        genjnlline.Reset();
                        genjnlline.SetRange("Journal Template Name", Rec."Journal Template Name");
                        genjnlline.SetRange("Journal Batch Name", 'Test');
                        if genjnlline.FindFirst() then
                            GenJnlPost.Preview(genjnlline);
                    end
                    else begin
                        // genline2.Reset();
                        // genline2.SetRange("Journal Template Name", Rec."Journal Template Name");
                        // genline2.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        // if genline2.FindFirst() then
                        //     repeat
                        //         genline2."Preview posting" := true;
                        //         genline2.Modify();
                        //     until genline2.Next() = 0;
                        // Commit();
                        GenJnlPost.Preview(rec);



                    end;

                    // genjnlline1.Reset();
                    // genjnlline1.SetRange("Journal Template Name", Rec."Journal Template Name");
                    // genjnlline1.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    // if genjnlline1.FindFirst() then
                    //     repeat
                    //         Message('ok');
                    //         genjnlline1."Preview posting" := true;
                    //         genjnlline1.Modify();
                    //     until genjnlline1.Next() = 0;
                    // Message('%1', genjnlline1."Preview posting");
                    if Dialog.Confirm('Do you want to confirm the preview posting ?') then begin
                        genjnlline1.Reset();
                        genjnlline1.SetRange("Journal Template Name", Rec."Journal Template Name");
                        genjnlline1.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        if genjnlline1.FindFirst() then
                            repeat
                                Message('ok');
                                genjnlline1."Preview posting" := true;
                                genjnlline1.Modify();
                            until genjnlline1.Next() = 0;
                    end
                    else
                        Message('First Resolve all the errors');

                end;

            }
        }

        modify(SendApprovalRequestJournalLine)
        {
            Visible = false;
        }
        modify(CancelApprovalRequestJournalLine)
        {
            Visible = false;
        }
        addafter(SendApprovalRequestJournalBatch)
        {
            action(check)
            {
                Image = SendApprovalRequest;
                ApplicationArea = all;
                Promoted = true;
                // Visible = false;
                trigger OnAction()
                var
                    // fe: Codeunit genjnlpreview;
                    genline: Record "Gen. Journal Line";
                    dimset: Integer;
                begin
                    // fe.Preview(Rec);
                    CurrPage.Activate();
                    genline.Reset();
                    genline.SetRange("Journal Template Name", Rec."Journal Template Name");
                    genline.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    if genline.FindFirst() then
                        repeat
                            Clear(dimset);
                            // genline.Validate("Account Type");
                            // genline.Validate("Account No.");
                            // dimset := genline."Dimension Set ID";
                            genline.Validate(Amount);
                            genline."Bal. Account Type" := genline."Bal. Account Type"::"Bank Account";
                            genline.Validate("Bal. Account No.");
                            // genline.Validate("Dimension Set ID", dimset);
                            genline.Validate("Shortcut dimension 9");
                            genline.Validate("Shortcut dimension 10");
                            genline.Modify(true);
                        until genline.Next() = 0;
                    CurrPage.SaveRecord();
                    CurrPage.Update(false);
                end;
            }
            // action(sendapproval)
            // {
            //     Image = SendApprovalRequest;
            //     ApplicationArea = all;
            //     Promoted = true;
            //     Caption = 'Send for Approval';
            //     trigger OnAction()
            //     var
            //         ApprovalsMgmt: Codeunit "Approval Management Custom";
            //         entry: Record "Approval Entry";
            //         entry1: Record "Approval Entry";
            //         wrkflow: Record "Workflow User Group Member";
            //         entryno: Integer;
            //         fasetup:  Record "General Ledger Setup";
            //         fareclass: Record "Gen. Journal Batch";
            //         genjnlline: Record "Gen. Journal Line";
            //         totalamt: Decimal;
            //         amtlcy: Decimal;
            //         vend: Record Vendor;
            //         vat: Decimal;
            //     begin
            //         Clear(totalamt);
            //         Clear(amtlcy);
            //         Clear(vat);
            //         genjnlline.Reset();
            //         genjnlline.SetRange("Journal Template Name", rec."Journal Template Name");
            //         genjnlline.SetRange("Journal Batch Name", rec."Journal Batch Name");
            //         if genjnlline.FindFirst() then
            //             repeat
            //                 totalamt += genjnlline.Amount;
            //                 amtlcy += genjnlline."Amount (LCY)";
            //                 vat += genjnlline."VAT Amount";
            //             until genjnlline.Next() = 0;
            //         fasetup.Get();
            //         fareclass.get(rec."Journal Template Name", rec."Journal Batch Name");
            //         wrkflow.SetRange("Workflow User Group Code", fasetup."Gen. Batch. User Group");
            //         wrkflow.SetRange("Sequence No.", 1);
            //         if wrkflow.FindFirst() then begin
            //             entry.Reset();
            //             if entry.FindLast() then
            //                 entryno := entry."Entry No.";
            //             entry.Reset();
            //             entry.Init();
            //             entry."Entry No." := entryno + 1;
            //             entry."Table ID" := fareclass.RecordId.TableNo;
            //             entry."Document Type" := entry."Document Type"::Payment;
            //             entry."Document No." := fareclass.Name;
            //             entry."Sequence No." := wrkflow."Sequence No.";
            //             entry."Approval Code" := 'MS-GENJNLAPW-01';
            //             entry."Sender ID" := UserId;
            //             entry."Approver ID" := wrkflow."User Name";
            //             if vend.get(Rec."Account No.") then
            //                 entry."Vendor Name" := vend.Name;
            //             entry."Vat Amount" := vat;
            //             entry."Total Amount (Inc. Vat)" := totalamt + vat;
            //             entry."Total Amount" := totalamt;
            //             entry.Status := entry.Status::Open;
            //             entry."Date-Time Sent for Approval" := CurrentDateTime;
            //             entry."Record ID to Approve" := fareclass.RecordId;
            //             entry.Amount := totalamt;
            //             entry."Amount (LCY)" := amtlcy;
            //             entry1.Reset();
            //             entry1.SetRange("Record ID to Approve", fareclass.RecordId);
            //             entry1.SetRange(Status, entry1.Status::Open);
            //             if not entry1.FindFirst() then begin
            //                 if entry.Insert() then begin
            //                     fareclass.Status := fareclass.Status::"Pending For Approval";
            //                     fareclass.Modify();
            //                 end;
            //                 Message('Sent');
            //                 CurrPage.Editable(false);
            //             end
            //             else begin
            //                 fareclass.Status := fareclass.Status::"Pending For Approval";
            //                 fareclass.Modify();
            //             end;
            //         end;
            //     end;
            // }
            // action("Cancel Approval")
            // {
            //     ApplicationArea = all;
            //     Image = CancelApprovalRequest;
            //     Promoted = true;
            //     trigger OnAction()
            //     var
            //         entry1: Record "Approval Entry";
            //         fareclass: Record "Gen. Journal Batch";
            //     begin
            //         fareclass.get(rec."Journal Template Name", rec."Journal Batch Name");
            //         if fareclass.Status <> fareclass.Status::Open then begin
            //             fareclass.Status := fareclass.Status::Open;
            //             fareclass.Modify();
            //         end;

            //         entry1.Reset();
            //         entry1.SetRange("Record ID to Approve", fareclass.RecordId);
            //         entry1.SetRange(Status, entry1.Status::Open);
            //         if entry1.FindFirst() then begin
            //             entry1.Status := entry1.Status::Canceled;
            //             entry1.Modify();
            //             CurrPage.Editable(true);
            //         end;
            //     end;
            // }

            action("Reopen")
            {
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                // Visible = false;
                trigger OnAction()
                var
                    genbatch: Record "Gen. Journal Batch";
                begin
                    genbatch.get(rec."Journal Template Name", rec."Journal Batch Name");
                    if genbatch.Status <> genbatch.Status::open then begin
                        genbatch.Status := genbatch.Status::Open;
                        genbatch.Modify();
                    end;
                end;
            }

            action("EFT")
            {
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                Visible = false;
                trigger OnAction()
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
                    //    vs // EDMSLin1: DotNet PGP_EncryptionCode;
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
                // cod: Codeunit 50045;
                //FilePath3: Text;
                begin
                    FilePath3 := '8876042240611.PAY.pgp';
                    // cod.PostEFT2(Rec, 'C:\PGP\PGP_FILE_OUTPUT\OutputFile\' + FilePath3, FilePath3);
                    /*
                      if (Date2DMY(Today, 2)) < 10 then
                          zeroDate := '0'
                      else
                          zeroDate := '';

                      if (Date2DMY(Today, 1)) < 10 then
                          zeroMonth := '0'
                      else
                          zeroMonth := '';

                      i += 1;
                      if Rec."Bal. Account Type" = Rec."Bal. Account Type"::"Bank Account" then
                          if bnk1.get(Rec."Bal. Account No.") then;

                      Clear(name);
                      vend.Reset();
                      if vend.Get(Rec."Account No.") then
                          name := vend.Name;
                      vend.Reset();
                      if vend.Get(Rec."Account No.") then;
                      if Rec."Account Type" = Rec."Account Type"::Employee then begin
                          if emp.get(Rec."Account No.") then;
                      end;
                      pymcode := '6000';

                      vendbank.Reset();
                      vendbank.SetRange("Vendor No.", vend."No.");
                      if vendbank.FindFirst() then;
                      data :=
                                 format(Date2DMY(Today, 3)) + zeroDate + format(Date2DMY(Today, 2)) + zeroMonth + format(Date2DMY(Today, 1)) + ',' +
                                       bnk1."Bank Account No." + ',' +
                                        bnk1."Bank Branch No." + ',' +
                                       'UGX,' +
                                      Format(Rec.Amount, 0, '<Integer,0><Filler Character,0>') + ',';

                      if Rec."Account Type" = Rec."Account Type"::Employee then
                          data +=
                          'UGX,' +
                           emp."Bank Account No." + ',' +
                          'UGX,' +
                          DELCHR(emp.FullName(), '=', ',') + ',' +
                          '7083,' +
                          'KAMPALA,' +
                          'UGANDA,' +
                          emp."Bank Code" + ',' +
                          'UG,' +
                         Rec."Document No." + ',' +
                          'Invoice payment,' +
                           Rec.Description + ',' +
                          pymcode;

                      if Rec."Account Type" = Rec."Account Type"::Vendor then
                          data +=
                         Rec."Currency Code" + ',' +
                         vendbank."Bank Account No." + ',' +
                          'UGX,' +
                         vend.Name + ',' +
                          '7083,' +
                          'KAMPALA,' +
                          'UGANDA,' +
                         vendbank.Code + ',' +
                          'UG,' +
                           Rec."Document No." + ',' +
                          'Invoice payment,' +
                         Rec.Description + ',' +
                           pymcode;

                      Clear(noser);
                      genledsetp.get;
                      noser := NoSeriesMgt.GetNextNo(genledsetp."EFT No. Series", Today, true);

                      FilePath3 := '8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                              Format(Date2DMY(Today, 1)) + zeroDate +
                                                              Format(Date2DMY(Today, 2)) + '.PAY.pgp';
                      ToFileName := '8876' + noser + Format(Date2DMY(Today, 3) - 2000) + zeroMonth +
                                                              Format(Date2DMY(Today, 1)) + zeroDate +
                                                              Format(Date2DMY(Today, 2)) + '.txt';

                      TempFile.CreateTempFile();
                      TempFile.Write(data);
                      TempFile.CreateInStream(NewStream);
                      DownloadFromStream(NewStream, 'Export', '', 'All Files (*.*)|*.*', ToFileName);
                 */
                end;
            }
            // action("Approve1")
            // {
            //     ApplicationArea = all;
            //     Caption = 'Approve';
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     Visible = false;
            //     trigger OnAction()
            //     var
            //         myInt: Integer;
            //         entry: Record "Approval Entry";
            //         entry1: Record "Approval Entry";
            //         wrkflow: Record "Workflow User Group Member";
            //         entryno: Integer;
            //         bnk: Record "Vendor Bank Account";
            //         recr: RecordRef;
            //         faset: Record "FA Setup";
            //         fabatch: Record "FA Reclass. Journal Batch";
            //         genjnlsetup: Record "General Ledger Setup";
            //         genjnlbatch: Record "Gen. Journal Batch";
            //         item: Record Item;
            //         postgenjnl: Codeunit "Gen. Jnl.-Post";
            //         genjnlline: Record "Gen. Journal Line";
            //         apprvlentry: Record "Approval Entry";
            //     begin
            //         faset.get();


            //         genjnlbatch.SetRange("Journal Template Name", Rec."Journal Template Name");
            //         genjnlbatch.SetRange(Name, Rec."Journal Batch Name");
            //         if genjnlbatch.FindFirst() then;


            //         apprvlentry.Reset();
            //         apprvlentry.SetRange("Record ID to Approve", genjnlbatch.RecordId);
            //         if apprvlentry.FindFirst() then;

            //         genjnlsetup.get();
            //         // rec.Status := rec.Status::Approved;
            //         // rec."Last Date-Time Modified" := CurrentDateTime;
            //         // rec."Last Modified By User ID" := UserId;
            //         // rec.Modify();
            //         wrkflow.SetRange("Workflow User Group Code", genjnlsetup."Gen. Batch. User Group");
            //         wrkflow.SetRange("Sequence No.", apprvlentry."Sequence No." + 1);
            //         if wrkflow.FindFirst() then begin
            //             entry.Reset();
            //             if entry.FindLast() then
            //                 entryno := entry."Entry No.";
            //             entry.Reset();
            //             entry.Init();
            //             entry."Entry No." := entryno + 1;
            //             entry."Table ID" := 232;
            //             entry."Document Type" := entry."Document Type"::Payment;
            //             entry."Document No." := Rec."Document No.";
            //             entry."Sequence No." := wrkflow."Sequence No.";
            //             entry."Approval Code" := 'MS-GENJNLAPW-01';
            //             entry."Sender ID" := apprvlentry."Sender ID";
            //             entry."Approver ID" := wrkflow."User Name";
            //             entry.Status := entry.Status::Open;
            //             entry."Date-Time Sent for Approval" := apprvlentry."Date-Time Sent for Approval";
            //             entry."Record ID to Approve" := apprvlentry."Record ID to Approve";
            //             entry1.Reset();
            //             entry1.SetRange("Record ID to Approve", apprvlentry."Record ID to Approve");
            //             entry1.SetRange(Status, entry1.Status::Open);
            //             if not entry1.FindFirst() then begin
            //                 if entry.Insert() then
            //                     Message('Done');
            //             end;
            //         end
            //         else begin
            //             recr := apprvlentry."Record ID to Approve".GetRecord();
            //             recr.SetTable(genjnlbatch);
            //             genjnlbatch.Status := genjnlbatch.Status::Approved;
            //             genjnlbatch.Modify();
            //             genjnlline.SetRange("Journal Template Name", genjnlbatch."Journal Template Name");
            //             genjnlline.SetRange("Journal Batch Name", genjnlbatch.Name);
            //             if genjnlline.FindFirst() then
            //                 postgenjnl.Run(genjnlline);
            //         end;


            //     end;
            // }
        }
        modify(Approve)
        {
            Visible = false;
        }
        modify(Reject)
        {
            Visible = false;
        }


        modify(SendApprovalRequestJournalBatch)
        {
            // Visible = false;
            Enabled = true;
            trigger OnBeforeAction()
            var
                user: Record "User Setup";
                smtp: Codeunit smtpmail;
                Batch: Record "Gen. Journal Batch";
                apprvalentry: Record "Approval Entry";
                line: Record "Gen. Journal Line";
                line1: Record "Gen. Journal Line";
                amount: Decimal;
                vat: Decimal;
                DimMgt: Codeunit DimensionManagement;
                ShortcutDimensionCode: array[8] of Code[20];
                i: Integer;
                l1: label 'All dimension must have value';
                notif: record "Notification Matrix";
                total: Decimal;
                accperiod: Record "Accounting Period";
                year: code[20];
                available: Decimal;
                PaymetJournBuffer: Record PaymentJournalBuffer;
                PaymetJournBuffer1: Record PaymentJournalBuffer;
                PaymetJournBuffer2: Record PaymentJournalBuffer;
                DimmeSetId: Integer;
                line11: Record 81;
                AnnulCheckBudget: Codeunit AnnulCheckBudget11;
                apprvlmgt: codeunit "Approvals Mgmt.";
                genjnl: record "Gen. Journal Line";
            begin


                Batch.Reset();
                Batch.SetRange("Journal Template Name", Rec."Journal Template Name");
                Batch.SetRange(Name, Rec."Journal Batch Name");
                if Batch.FindFirst() then begin
                    batch.TestField("BOU Transaction Type");
                end;//h.d batch12
                // apprvlmgt.
                clear(total);
                clear(available);
                if Rec."Journal Batch Name" <> 'OPENING' then begin
                    // Clear(total);
                    line11.Reset();
                    line11.SetRange("Journal Template Name", Rec."Journal Template Name");
                    line11.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    if line11.FindFirst() then
                        repeat
                        // if line11."Applies-to Doc. Type" = line11."Applies-to Doc. Type"::Invoice then
                        // if line11."Preview posting" = false then
                        //     Error('Preview posting is mandatory first before sending approval ');


                        // Clear(ShortcutDimensionCode);
                        // DimMgt.GetShortcutDimensions(line."Dimension Set ID", ShortcutDimensionCode);
                        // Clear(i);
                        // for i := 1 to 8 do begin
                        //     if ShortcutDimensionCode[i] = '' then
                        //         Error(l1);
                        // end;

                        until line11.Next() = 0;


                    PaymetJournBuffer.Reset();
                    PaymetJournBuffer.SetRange("Journal Template Name", Rec."Journal Template Name");
                    PaymetJournBuffer.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    if PaymetJournBuffer.FindFirst() then
                        PaymetJournBuffer.DeleteAll();


                    line1.Reset();
                    line1.SetRange("Journal Template Name", Rec."Journal Template Name");
                    line1.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    if line1.FindFirst() then begin
                        repeat
                            PaymetJournBuffer1.Init();
                            PaymetJournBuffer1."Journal Template Name" := line1."Journal Template Name";
                            PaymetJournBuffer1."Journal Batch Name" := line1."Journal Batch Name";
                            PaymetJournBuffer1."Line No." := line1."Line No.";
                            PaymetJournBuffer1.Insert();
                            PaymetJournBuffer1."Document No." := line1."Document No.";
                            PaymetJournBuffer1."Dimension Set ID" := line1."Dimension Set ID";
                            PaymetJournBuffer1.Modify();
                        until line1.Next() = 0;

                        line11.Reset();
                        line11.SetRange("Journal Template Name", Rec."Journal Template Name");
                        line11.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        if line11.FindFirst() then
                            repeat
                                AnnulCheckBudget.checkbudget(line11);
                            until line11.Next() = 0;



                        PaymetJournBuffer2.Reset();
                        PaymetJournBuffer2.SetCurrentKey("Dimension Set ID");
                        PaymetJournBuffer2.Ascending;
                        PaymetJournBuffer2.SetRange("Journal Template Name", Rec."Journal Template Name");
                        PaymetJournBuffer2.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        if PaymetJournBuffer2.FindFirst() then
                            repeat
                                if DimmeSetId <> PaymetJournBuffer2."Dimension Set ID" then begin
                                    Clear(available);
                                    Clear(total);

                                    line.Reset();
                                    line.SetRange("Journal Template Name", Rec."Journal Template Name");
                                    line.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                                    line.SetRange("Dimension Set ID", PaymetJournBuffer2."Dimension Set ID");
                                    if line.FindFirst() then begin
                                        repeat
                                            //if available = 0 then begin
                                            // line11.Reset();
                                            // line11.SetRange("Journal Template Name", Rec."Journal Template Name");
                                            // line11.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                                            // line11.SetRange("Dimension Set ID", PaymetJournBuffer2."Dimension Set ID");
                                            //  if line11.FindFirst() then
                                            //    repeat
                                            // line.checkbudget(line);
                                            available += line."Available Amount";
                                            //  until line11.Next() = 0;
                                            //  END;
                                            total += line."Amount (LCY)";
                                            line.TestField(Amount);
                                            line.TestField("Payment Method Code");
                                            Clear(ShortcutDimensionCode);
                                            DimMgt.GetShortcutDimensions(line."Dimension Set ID", ShortcutDimensionCode);
                                            Clear(i);
                                            for i := 1 to 8 do begin
                                                if ShortcutDimensionCode[i] = '' then
                                                    Error(l1);
                                            end;
                                            line.TestField("Shortcut dimension 9");
                                            line.TestField("Shortcut dimension 10");
                                        until line.Next() = 0;
                                    end;

                                    if Rec."Account Type" = Rec."Account Type"::Employee then
                                        if total > available then
                                            Error('Funds Available is %1, trying to post %2..Dimension Set Id %3', available, total, PaymetJournBuffer2."Dimension Set ID");
                                    DimmeSetId := PaymetJournBuffer2."Dimension Set ID";
                                END;
                            // valdiation();
                            until PaymetJournBuffer2.Next() = 0;
                    end;

                end;
            end;

            trigger OnAfterAction()
            var
                user: Record "User Setup";
                smtp: Codeunit smtpmail;
                Batch: Record "Gen. Journal Batch";
                apprvalentry: Record "Approval Entry";
                line: Record "Gen. Journal Line";
                amount: Decimal;
                vat: Decimal;
                DimMgt: Codeunit DimensionManagement;
                ShortcutDimensionCode: array[8] of Code[20];
                i: Integer;
                l1: label 'All dimension must have value';
                notif: record "Notification Matrix";
                GenJnlPost: Codeunit "Gen. Jnl.-Post";
            begin
                //    Error('chec');
                Commit();
                Clear(amount);
                Clear(vat);

                // GenJnlPost.Preview(Rec);


                // line.Reset();
                // line.SetRange("Journal Template Name", Rec."Journal Template Name");
                // line.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                // if line.FindFirst() then begin
                //     repeat
                //         Clear(ShortcutDimensionCode);
                //         DimMgt.GetShortcutDimensions(line."Dimension Set ID", ShortcutDimensionCode);
                //         Clear(i);
                //         for i := 1 to 8 do begin
                //             if ShortcutDimensionCode[i] = '' then
                //                 Error(l1);
                //         end;
                //         amount += line.Amount;
                //         vat += line."VAT Amount";
                //     until line.Next() = 0;
                // end;
                Batch.Reset();
                Batch.SetRange("Journal Template Name", Rec."Journal Template Name");
                Batch.SetRange(Name, Rec."Journal Batch Name");
                if Batch.FindFirst() then begin
                    apprvalentry.Reset();
                    apprvalentry.SetFilter(Status, '%1|%2', apprvalentry.Status::Open, apprvalentry.Status::Created);
                    apprvalentry.SetRange("Record ID to Approve", Batch.RecordId);
                    if apprvalentry.FindFirst() then begin
                        repeat
                            apprvalentry."Document No." := rec."Document No.";//h.d 13-01-2025
                            apprvalentry."Document Type" := apprvalentry."Document Type"::Payment;//h.d batch 1
                            Message('doc no,doc type then rec. doc no,doc type..%1..%2..%3..%4', apprvalentry."Document No.", apprvalentry."Document Type", rec."Document No.", rec."Document Type");//h.d batch 1
                            apprvalentry.Amount := rec.Amount;
                            apprvalentry."Amount (LCY)" := rec."Amount (LCY)";

                            apprvalentry."Vat Amount" := vat;
                            apprvalentry."Total Amount" := rec.amount;

                            apprvalentry."Vat Amount" := rec."VAT Amount";
                            apprvalentry."Bou Transaction Type" := Batch."BOU Transaction Type";
                            // apprvalentry."WHT Amount":= rec.wht
                            if Rec."Applies-to Doc. Type" = Rec."Applies-to Doc. Type"::"WHT entry" then
                                apprvalentry."WHT Amount" := amount
                            else
                                apprvalentry."Total Amount (Inc. Vat)" := amount + vat;
                            apprvalentry."Currency Code" := Rec."Currency Code";
                            Message('appvl..%1', apprvalentry."Record ID to Approve");
                            apprvalentry.Modify();
                        until apprvalentry.Next() = 0;
                        Batch.Status := Batch.Status::"Pending For Approval";
                        flag := true;
                        Batch.Modify();
                    end;

                end;
                apprvalentry.Reset();
                apprvalentry.SetRange("Record ID to Approve", Batch.RecordId);
                if apprvalentry.FindFirst() then begin

                    // Message('app..%1', apprvalentry."Record ID to Approve");
                    // apprvalentry."PaymentJournal ENtry" := true;
                    user.Reset();
                    if user.get(apprvalentry."Approver ID") then
                        smtp.sendforapprover(userid, 'Payment Journal', rec."Document No.", apprvalentry."Approver ID", user."E-Mail", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 usersetup mail', user."E-Mail");
                    notif.Reset();
                    if notif.get(notif."Entry No.") then;
                    if notif."Payment Journal To1" <> '' then
                        // if usersetup."E-Mail" <> '' then
                        smtp.sendforapprover(apprvalentry."Sender ID", 'Payment Journal', rec."Document No.", apprvalentry."Approver ID", notif."Payment Journal To1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 payment journal to1', notif."Payment Journal To1");

                    if notif."Payment Journal cc1" <> '' then
                        smtp.sendforapprover(apprvalentry."Sender ID", 'Payment Journal', rec."Document No.", apprvalentry."Approver ID", notif."Payment Journal cc1", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 payment journal cc1', notif."Payment Journal cc1");

                    if notif."payment journal cc2" <> '' then
                        smtp.sendforapprover(apprvalentry."Sender ID", 'Payment Journal', rec."Document No.", apprvalentry."Approver ID", notif."Payment Journal cc2", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 payment journal cc2', notif."Payment Journal cc2");
                    if notif."Payment Journal CC3" <> '' then
                        smtp.sendforapprover(apprvalentry."Sender ID", 'Payment Journal', rec."Document No.", apprvalentry."Approver ID", notif."Payment Journal cc3", 'https://bclive.oag.go.ug/BCLIVE/?page=654&filter=%27Approval%20Entry%27.Status%20IS%20%271%27&company=OAG%20Live&dc=0');
                    //Message('%1 payment journal cc3', notif."Payment Journal cc3");
                    // apprvalentry.Modify();
                    ////Message(notif."Payment Journal To1");
                end;
                //   end;

                // if user.get(Rec."User") then
                //     smtp.sendmail('Approved : ', rec."Journal Batch Name", UserId, '', '', user."E-Mail", 'Catering Requisition approved :' + Rec."Journal Batch Name");

                Message('Sent for approval');
            end;
        }


        modify(CancelApprovalRequestJournalBatch)
        {
            // Visible = false;
            Enabled = true;
            trigger OnAfterAction()
            var
                RestrictedRecord: Record "Restricted Record";
                RecRef: RecordRef;
                post: Codeunit "Gen. Jnl.-Post Batch";
                Batch: Record "Gen. Journal Batch";
                recid: RecordId;
                apprvalentry: record "Approval Entry";

            begin
                Batch.Reset();
                Batch.SetRange("Journal Template Name", Rec."Journal Template Name");
                Batch.SetRange(Name, Rec."Journal Batch Name");
                if Batch.FindFirst() then begin
                    recid := Batch.RecordId;

                    apprvalentry.Reset();
                    apprvalentry.SetRange("Record ID to Approve", Batch.RecordId);
                    if apprvalentry.FindFirst() then begin
                        Message('ok. apprvl entry.%1', apprvalentry."Record ID to Approve");
                        apprvalentry.Delete();
                    end;
                end;

                RestrictedRecord.Reset();
                RestrictedRecord.LockTable(true);
                RestrictedRecord.SetRange("Record ID", recid);
                if RestrictedRecord.FindFirst() then
                    RestrictedRecord.DeleteAll(true);
                Commit();
                Batch.Reset();
                Batch.SetRange("Journal Template Name", Rec."Journal Template Name");
                Batch.SetRange(Name, Rec."Journal Batch Name");
                if Batch.FindFirst() then begin
                    Batch.Status := Batch.Status::Open;
                    flag := false;
                    Batch.Modify();
                end;
            end;
        }
        modify(SuggestVendorPayments)
        {
            Visible = false;
        }
        modify(Post)
        {
            trigger OnBeforeAction()
            var
                genbatch: Record "Gen. Journal Batch";
            begin
                genbatch.get(rec."Journal Template Name", rec."Journal Batch Name");
                if genbatch.Status <> genbatch.Status::Approved then
                    Error('Status must be approved');
                // if Rec."Applies-to Doc. No." = '' then
                //     Error('Applies-to Doc. No. must have a value');
                UserSetup.RESET;
                UserSetup.SETRANGE("User ID", USERID);
                UserSetup.SETFILTER(UserSetup."Access Payment Journal", '<>%1', UserSetup."Access Payment Journal"::Post);
                IF UserSetup.FINDFIRST THEN
                    ERROR('You do not have permission to post Payment Journal')
            end;

            trigger onafteraction()
            var
                wht: Record "WHT Entry";
                genbatch: Record "Gen. Journal Batch";
            begin
                // genbatch.get(rec."Journal Template Name", rec."Journal Batch Name");
                // if genbatch.Status <> genbatch.Status::Open then begin
                //     genbatch.Status := genbatch.Status::Open;
                //     genbatch.Modify();
                // end;
                // if rec."Applies-to Doc. Type" = rec."Applies-to Doc. Type"::"WHT entry" then begin
                //     wht.get(rec.entryno);
                //     wht.Closed := true;
                //     wht.Modify();
                // end;
            end;
        }
    }


    trigger OnAfterGetCurrRecord()
    var
        GenJnlManagement: codeunit GenJnlManagement;
    begin
        GenJnlManagement.GetAccounts(Rec, AccName1, BalAccName1);
        // CurrPage.SaveRecord();
        // rec.SD9 := glsetup."Shortcut Dimension 9";
        // rec.SD10 := glsetup."Shortcut Dimension 10";
        // rec.Modify();
        // CurrPage.Update(false);

    end;

    trigger OnDeleteRecord(): Boolean
    var
        genbatch: Record "Gen. Journal Batch";
    begin
        genbatch.get(rec."Journal Template Name", rec."Journal Batch Name");
        if genbatch.Status <> genbatch.Status::Open then
            Error('Status must be Open');
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Payment Journal", '%1', UserSetup."Access Payment Journal"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You can not delete the Payment Journal');

        // UserSetup.RESET;
        // UserSetup.SETRANGE("User ID", USERID);
        // UserSetup.SETFILTER(UserSetup."Access Payment Journal", '%1', UserSetup."Access Payment Journal"::Post);
        // IF UserSetup.FINDFIRST THEN
        //     ERROR('You do not have permission to open Payment Journal');
        //ERROR('You do not have Permission to Delete Purchase Quote');
        //PRU_DD 1.10
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        genbatch: Record "Gen. Journal Batch";
        GenSetup: Record "General Ledger Setup";
    begin
        GenSetup.Get();
        Rec.SD9 := GenSetup."Shortcut Dimension 9";
        Rec.SD10 := GenSetup."Shortcut Dimension 10";
        genbatch.get(rec."Journal Template Name", rec."Journal Batch Name");
        if genbatch.Status <> genbatch.Status::Open then
            Error('Status must be Open');
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Payment Journal", '%1', UserSetup."Access Payment Journal"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        // if rec."Preview posting" = true then begin
        //     rec."Preview posting" := false;
        //     rec.Modify();
        //     Commit();
        // end;
        // Rec.TestField("Applies-to Doc. No.");
        //  ERROR('You do not have Permission to Change Purchase Quote Details');
        // Rec."Applies-to Doc. Type" := Rec."Applies-to Doc. Type"::Invoice;
    end;

    trigger OnModifyRecord(): Boolean
    var
        genbatch: Record "Gen. Journal Batch";
    begin
        genbatch.get(rec."Journal Template Name", rec."Journal Batch Name");
        if rec."Preview posting" = true then begin
            rec."Preview posting" := false;
            Message('Preview posting..%1', rec."Preview posting");
            // rec.Modify();
            // Commit();
        end;

        // if genbatch.Status <> genbatch.Status::Open then
        //     Error('Status must be Open');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Payment Journal", '%1', UserSetup."Access Payment Journal"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //    ERROR('You do not have Permission to Change Purchase Quote Details');
        //PRU_DD 1.10
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        genbatch: Record "Gen. Journal Batch";
        GenSetup: Record "General Ledger Setup";
    begin
        GenSetup.Get();
        Rec.SD9 := GenSetup."Shortcut Dimension 9";
        Rec.SD10 := GenSetup."Shortcut Dimension 10";
        // genbatch.get(rec."Journal Template Name", rec."Journal Batch Name");
        // if genbatch.Status <> genbatch.Status::Open then
        //     Error('Status must be Open');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Payment Journal", '%1', UserSetup."Access Payment Journal"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //   ERROR('You do not have Permission to add new Purchase Quote Details');
        //PRU_DD 1.10
    end;

    trigger OnAfterGetRecord()
    var
        genbatch: Record "Gen. Journal Batch";

        GenJnlManagement: codeunit GenJnlManagement;
    begin
        if rec."Journal Batch Name" = 'TEST' then
            error('You can not open this batch');

        GenJnlManagement.GetAccounts(Rec, AccName1, BalAccName1);
        //  Rec.checkbudget(Rec);
        // rec.SD9 := glsetup."Shortcut Dimension 9";
        // // rec.SD10 := glsetup."Shortcut Dimension 10";
        // if rec."Preview posting" = true then
        //     if rec.Status = rec.Status::Open then begin
        //         rec."Preview posting" := false;
        //         rec.Modify();
        //     end;
        // rec.Modify();
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Payment Journal", '%1', UserSetup."Access Payment Journal"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);

    end;

    procedure valdiation()
    var
        // fe: Codeunit genjnlpreview;
        genline: Record "Gen. Journal Line";
    begin
        // fe.Preview(Rec);
        CurrPage.Activate();
        genline.Reset();
        genline.SetRange("Journal Template Name", 'BANK PAY');
        genline.SetRange("Journal Batch Name", 'PAYROLL');
        if genline.FindFirst() then
            repeat
                // genline.Validate("Account Type");
                // genline.Validate("Account No.");
                genline.Validate(Amount);
                genline.Validate("Bal. Account No.");
                // genline.Validate("Dimension Set ID", 879);
                genline.Validate("Shortcut dimension 9");
                genline.Validate("Shortcut dimension 10");
                genline.Modify(true);
            until genline.Next() = 0;
        CurrPage.SaveRecord();
        CurrPage.Update(false);
    end;


    trigger OnOpenPage()
    var
        genbatch: Record "Gen. Journal Batch";
        dimval: record "Dimension Value";
        genledset: Record "General Ledger Setup";
        b: record "Gen. Journal Batch";
    begin
        glsetup.get();
        genledset.get();
        dim9 := genledset."Shortcut Dimension 9";
        dim10 := genledset."Shortcut Dimension 10";
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Payment Journal", '%1', UserSetup."Access Payment Journal"::" ");
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open Payment Journal');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Payment Journal", '%1', UserSetup."Access Payment Journal"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
    end;


    var
        myInt: Integer;
        UserSetup: Record 91;
        EnableBankChargePage: Boolean;
        glsetup: Record "General Ledger Setup";

        dim9, dim10 : text[50];
        AccName1: Text[100];
        BalAccName1: Text[100];
        flag: boolean;
}
