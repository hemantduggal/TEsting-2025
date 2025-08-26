codeunit 50011 "Purchase Invoice Handler"
{


    procedure UpdateInvoiceFields(var PurchInvHeader: Record "Purch. Inv. Header")
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchHeader: Record "Purchase Header";
        prcpt: record "Purch. Rcpt. Header";
    begin
        if PurchInvHeader."Order No." = '' then begin
            PurchRcptLine.SetRange("Document No.", PurchInvHeader."No.");
            if PurchRcptLine.FindFirst() then begin
                prcpt.Reset();
                prcpt.SetRange("No.", PurchRcptLine."Document No.");
                if prcpt.FindFirst() then;
                if PurchHeader.Get(PurchHeader."Document Type"::Order, PurchRcptLine."Order No.") then;
                PurchInvHeader."Order No." := PurchRcptLine."Order No.";
                PurchInvHeader."GRN NO" := PurchRcptLine."Document No.";
                PurchInvHeader."Subject of Procurement" := prcpt."Subject of Procurement";
                PurchInvHeader.Modify();
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Inv. Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterPurchaseInvoiceInsert(var Rec: Record "Purch. Inv. Header")
    begin
        UpdateInvoiceFields(Rec);
        // UpdateProcurementFields(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Inv. Header", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterPurchaseInvoiceModify(var Rec: Record "Purch. Inv. Header")
    begin
        UpdateInvoiceFields(Rec);
        // UpdateProcurementFields(Rec);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostPurchaseDoc', '', false, false)]
    local procedure OnBeforePostPurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; CommitIsSupressed: Boolean; var HideProgressWindow: Boolean; var ItemJnlPostLine: Codeunit "Item Jnl.-Post Line"; var IsHandled: Boolean)
    var
        PurchInvHeader: record "Purch. Inv. Header";
        VendLedgEntry: Record "Vendor Ledger Entry";
        WHTEntry: record "WHT Entry";

    begin
        if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Invoice then begin
            if PurchInvHeader.Get(PurchaseHeader."No.") then;

            // Copy Document Description to WHT Entry
            // WHTEntry.SetRange("Document No.", PurchaseHeader."No.");
            // if WHTEntry.FindSet() then
            //     repeat
            //         WHTEntry."Document narration" := PurchInvHeader."Subject of Procurement";
            //         WHTEntry.Modify();
            //     until WHTEntry.Next() = 0;
            // end;
            if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Invoice then begin
                if PurchInvHeader.Get(PurchaseHeader."No.") then;
                VendLedgEntry.SetRange("Document No.", PurchaseHeader."No.");
                if VendLedgEntry.FindFirst() then begin
                    VendLedgEntry."Order No." := PurchInvHeader."Order No.";
                    VendLedgEntry."GRN No." := PurchInvHeader."GRN NO";
                    VendLedgEntry."Document Narration" := PurchInvHeader."Subject of Procurement";
                    // VendLedgEntry.d
                    VendLedgEntry.Modify();
                end;
            end;
            //     UpdateVendorLedgerEntries(PurchaseHeader);
            //     UpdateBankLedgerEntries(PurchaseHeader);
            //     UpdateFALedgerEntries(PurchaseHeader);
        end;
    end;
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterPostGenJnlLine', '', false, false)]
    // local procedure OnAfterPostGenJnlLine(var GenJournalLine: Record "Gen. Journal Line"; Balancing: Boolean)
    // var
    //     BudgetPayment: Record "Budget Payment List";
    //     VendLedgEntry: Record "Vendor Ledger Entry";
    //     PurchRcptLine: Record "Purch. Rcpt. Line";
    //     PurchHeader: Record "Purchase Header";
    // begin
    //     if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Vendor then begin
    //         // Find related vendor ledger entry
    //         VendLedgEntry.SetRange("Document No.", GenJournalLine."Document No.");
    //         if VendLedgEntry.FindFirst() then begin

    //             // Find related budget payment
    //             BudgetPayment.SetRange("Document No.", GenJournalLine."Document No.");
    //             if BudgetPayment.FindFirst() then begin

    //                 // Copy payment journal description
    //                 BudgetPayment."Document Narration" := GenJournalLine.Description;

    //                 // Get GRN and PO numbers from vendor ledger entry
    //                 if VendLedgEntry."Order No." <> '' then begin
    //                     if PurchHeader.Get(PurchHeader."Document Type"::Order, VendLedgEntry."Order No.") then;
    //                     BudgetPayment."PO No" := VendLedgEntry."Order No.";

    //                     // Find GRN from purchase receipt line
    //                     PurchRcptLine.SetRange("Order No.", VendLedgEntry."Order No.");
    //                     PurchRcptLine.SetRange("Document No.", VendLedgEntry."Document No.");
    //                     if PurchRcptLine.FindFirst() then
    //                         BudgetPayment."GRN No" := PurchRcptLine."Document No.";
    //                 end;

    //                 BudgetPayment.Modify();
    //             end;
    //         end;
    //     end;
    // end;

    procedure NavigateToPurchaseOrder(PurchInvHeader: Record "Purch. Inv. Header")
    var
        PurchHeader: Record "Purchase Header";
    begin
        if PurchInvHeader."Order No." <> '' then begin
            if PurchHeader.Get(PurchHeader."Document Type"::Order, PurchInvHeader."Order No.") then;
            Page.Run(Page::"Purchase Order", PurchHeader);
        end;
    end;

    procedure NavigateToGRN(PurchInvHeader: Record "Purch. Inv. Header")
    var
        PurchRcptHeader: Record "Purch. Rcpt. Header";
    begin
        if PurchInvHeader."GRN No" <> '' then begin
            if PurchRcptHeader.Get(PurchInvHeader."GRN No") then;
            Page.Run(Page::"Posted Purchase Receipt", PurchRcptHeader);
        end;
    end;

    // procedure UpdateProcurementFields(var PurchInvHeader: Record "Purch. Inv. Header")
    // var
    //     PurchRcptLine: Record "Purch. Rcpt. Line";
    //     PurchHeader: Record "Purchase Header";
    //     PurchLine: Record "Purchase Line";
    //     PurchInvLine: Record "Purch. Inv. Line";
    //     PurchRcptHeader: Record "Purch. Rcpt. Header";
    // begin
    //     if PurchInvHeader."Order No." = '' then begin
    //         PurchRcptLine.SetRange("Document No.", PurchInvHeader."No.");
    //         if PurchRcptLine.FindFirst() then begin
    //             if PurchHeader.Get(PurchHeader."Document Type"::Order, PurchRcptLine."Order No.") then;
    //             PurchInvHeader."Order No." := PurchRcptLine."Order No.";
    //             PurchInvHeader."GRN No" := PurchRcptLine."Document No.";

    //             // Copy Subject to Procurement from purchase order to invoice header
    //             PurchInvHeader."Subject of Procurement" := PurchHeader."Subject of Procurement";
    //             PurchInvHeader.Modify();
    //             // Copy Subject to Procurement from purchase order to invoice lines
    //             PurchLine.SetRange("Document Type", PurchHeader."Document Type");
    //             PurchLine.SetRange("Document No.", PurchHeader."No.");
    //             if PurchLine.FindSet() then
    //                 repeat
    //                     PurchInvLine.SetRange("Document No.", PurchInvHeader."No.");
    //                     PurchInvLine.SetRange("Line No.", PurchLine."Line No.");
    //                     if PurchInvLine.FindFirst() then begin
    //                         PurchInvLine."Subject of Procurement" := PurchLine."Subject of Procurement";
    //                         PurchInvLine.Modify();
    //                     end;
    //                 until PurchLine.Next() = 0;

    //             // Update posted purchase receipt with Subject to Procurement
    //             if PurchRcptHeader.Get(PurchRcptLine."Document No.") then;
    //             PurchRcptHeader."Subject of Procurement" := PurchHeader."Subject of Procurement";
    //             PurchRcptHeader.Modify();


    //         end;
    //     end;
    // end;

    // procedure OnAfterWorkflowEvent(Rec: Record "Workflow Event"; var WorkflowStepInstance: Record "Workflow Step Instance")
    // var
    //     ApprovalEntry: Record "Approval Entry";
    //     BankAccLedgEntry: Record "Bank Account Ledger Entry";
    //     VendLedgEntry: Record "Vendor Ledger Entry";
    //     WHTEntry: Record "WHT Entry";
    //     GenJnlLine: Record "Gen. Journal Line";
    // begin
    //     ApprovalEntry.SetRange("Workflow Step Instance ID", WorkflowStepInstance.ID);
    //     if ApprovalEntry.FindFirst() then begin
    //         if ApprovalEntry.Status = ApprovalEntry.Status::Approved then begin
    //             case ApprovalEntry."Table ID" of
    //                 DATABASE::"Bank Account Ledger Entry":
    //                     begin
    //                         if BankAccLedgEntry.Get(ApprovalEntry."Record ID to Approve") then
    //                             SetApprovalDateB(BankAccLedgEntry);
    //                     end;
    //                 DATABASE::"Vendor Ledger Entry":
    //                     begin
    //                         if VendLedgEntry.Get(ApprovalEntry."Record ID to Approve") then
    //                             SetApprovalDateV(VendLedgEntry);
    //                     end;
    //                 DATABASE::"WHT Entry":
    //                     begin
    //                         if WHTEntry.Get(ApprovalEntry."Record ID to Approve") then
    //                             SetApprovalDateW(WHTEntry);
    //                     end;
    //                 DATABASE::"Gen. Journal Line":
    //                     begin
    //                         if GenJnlLine.Get(ApprovalEntry."Record ID to Approve") then
    //                             SetApprovalDateForPayment(GenJnlLine);
    //                     end;
    //             end;
    //         end;
    //     end;
    // end;


    // procedure SetApprovalDateB(var Rec: Record "Bank Account Ledger Entry")
    // begin
    //     Rec."Approval Date" := Today;
    //     Rec.Modify();
    // end;

    // procedure SetApprovalDateV(var Rec: Record "Vendor Ledger Entry")
    // begin
    //     Rec."Approval Date" := Today;
    //     Rec.Modify();
    // end;

    // procedure SetApprovalDateW(var Rec: Record "WHT Entry")
    // begin
    //     Rec."Approval Date" := Today;
    //     Rec.Modify();
    // end;

    // procedure SetApprovalDateForPayment(var GenJnlLine: Record "Gen. Journal Line")
    // begin
    //     if GenJnlLine."Document Type" = GenJnlLine."Document Type"::Payment then begin
    //         case GenJnlLine."Account Type" of
    //             GenJnlLine."Account Type"::"Bank Account":
    //                 begin
    //                     GenJnlLine."Approval Date" := Today;
    //                     GenJnlLine.Modify();
    //                 end;
    //             GenJnlLine."Account Type"::Vendor:
    //                 begin
    //                     GenJnlLine."Approval Date" := Today;
    //                     GenJnlLine.Modify();
    //                 end;
    //         end;
    //     end;
    // end;

    // //events
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnPostBankAccOnBeforeBankAccLedgEntryInsert', '', false, false)]
    local procedure OnPostBankAccOnBeforeBankAccLedgEntryInsert(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry"; var GenJournalLine: Record "Gen. Journal Line"; BankAccount: Record "Bank Account"; var TempGLEntryBuf: Record "G/L Entry" temporary; var NextTransactionNo: Integer)
    begin
        BankAccountLedgerEntry."Document Narration" := GenJournalLine.Description;
    end;


    [EventSubscriber(ObjectType::Codeunit, 5604, 'OnAfterCopyFromFAJnlLine', '', false, false)]

    procedure OnAfterCopyFromFAJnlLine(VAR FALedgerEntry: Record "FA Ledger Entry"; FAJournalLine: Record "FA Journal Line")
    var

    begin

        FALedgerEntry."Document Narration" := FAJournalLine.Description;

    end;


    [EventSubscriber(ObjectType::Codeunit, 5604, 'OnAfterCopyFromGenJnlLine', '', false, false)]
    procedure OnAfterCopyFromGenJnlLine(VAR FALedgerEntry: Record "FA Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")

    var

        FAJnlLine: Record "FA Journal Line";
    begin
        FAJnlLine."Documnet Narration" := GenJournalLine."Document Narration";
    end;



    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromPurchHeader', '', false, false)]
    local procedure OnAfterCopyGenJnlLineFromPurchHeader(PurchaseHeader: Record "Purchase Header"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        GenJournalLine."Document Narration" := PurchaseHeader."Subject of Procurement";
        // GenJournalLine.pon
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'OnAfterCopyItemJnlLineFromPurchLine', '', false, false)]

    local procedure OnAfterCopyItemJnlLineFromPurchLine(var ItemJnlLine: Record "Item Journal Line"; PurchLine: Record "Purchase Line")
    var
        ph: record "Purchase Header";
    begin
        ph.Reset();
        ph.SetRange("Document Type", PurchLine."Document Type");
        ph.SetRange("No.", PurchLine."Document No.");
        if ph.findfirst then begin

            ItemJnlLine."Document Narration" := ph."Subject of Procurement";
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Ledger Entry", 'OnAfterCopyTrackingFromItemJnlLine', '', false, false)]

    local procedure OnAfterCopyTrackingFromItemJnlLine(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJnlLine: Record "Item Journal Line")
    begin
        ItemLedgerEntry."Document Narration" := ItemJnlLine."Document Narration";
    end;



    // [EventSubscriber(ObjectType::Table, Database::"Item Journal Line", 'Copyfromitemjournallines', '', false, false)]
    // local procedure Copyfromitemjournallines(PurchLine: Record "Purchase Line"; var ItemJnlLine: Record "Item Journal Line")
    // begin
    //     // ItemJnlLine."unit od specification" := PurchLine."unit od specification";
    // end;

    local procedure UpdateVendorLedgerEntries(var PurchaseHeader: Record "Purchase Header")
    var
        VendLedgEntry: Record "Vendor Ledger Entry";
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        VendLedgEntry.SetRange("Document No.", PurchaseHeader."No.");
        if VendLedgEntry.FindFirst() then begin
            VendLedgEntry."Order No." := PurchaseHeader."No.";

            // Find and set GRN number from purchase receipt
            PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
            if PurchRcptLine.FindFirst() then
                VendLedgEntry."GRN No." := PurchRcptLine."Document No.";
            VendLedgEntry.Modify();
        end;
    end;

    local procedure UpdateBankLedgerEntries(var PurchaseHeader: Record "Purchase Header")
    var
        BankLedgEntry: Record "Bank Account Ledger Entry";
        GenJnlLine: Record "Gen. Journal Line";
    begin
        BankLedgEntry.SetRange("Document No.", PurchaseHeader."No.");
        if BankLedgEntry.FindSet() then
            repeat
                BankLedgEntry."Document Narration" := PurchaseHeader."Subject of Procurement";

                // BankLedgEntry."Order No." := PurchaseHeader."No.";
                // BankLedgEntry."GRN No." := GetGRNNoFromPurchaseHeader(PurchaseHeader);
                BankLedgEntry.Modify();
            until BankLedgEntry.Next() = 0;
    end;



    local procedure UpdateFALedgerEntries(var PurchaseHeader: Record "Purchase Header")
    var
        FALedgEntry: Record "FA Ledger Entry";
    // FAAllocation: Record "FA Allocation";
    begin
        FALedgEntry.Reset();
        FALedgEntry.SetRange("Document No.", PurchaseHeader."No.");
        if FALedgEntry.FindSet() then
            repeat
                FALedgEntry."Document Narration" := PurchaseHeader."Subject of Procurement";
                FALedgEntry.Modify();
            until FALedgEntry.Next() = 0;

    end;

    procedure ShowPostedPurchaseInvoices(var PurchaseHeader: Record "Purchase Header")
    var
        PurchInvHeader: Record "Purch. Inv. Header";
        PagePurchaseInvoice: Page "Posted Purchase Invoice";
        TempPurchInvHeader: Record "Purch. Inv. Header" temporary;
    begin
        // Get all posted purchase invoices for this order
        PurchInvHeader.SetRange("Order No.", PurchaseHeader."No.");
        if PurchInvHeader.FindSet() then
            repeat
                TempPurchInvHeader := PurchInvHeader;
                TempPurchInvHeader.Insert();
            until PurchInvHeader.Next() = 0;

        // Show the invoices in a list page
        PagePurchaseInvoice.SetTableView(TempPurchInvHeader);
        PagePurchaseInvoice.RunModal();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforePostGenJnlLine', '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnBeforePostGenJnlLine"(var Sender: Codeunit "Gen. Jnl.-Post Line"; var GenJournalLine: Record "Gen. Journal Line"; Balancing: Boolean)
    var
        VendLedgEntry: Record "Vendor Ledger Entry";
        BankLedgEntry: Record "Bank Account Ledger Entry";
        EmpLedgEntry: Record "Employee Ledger Entry";
        NarrationText: Text;
        NarrationCode: Code[10];
    begin
        clear(NarrationText);
        if GenJournalLine."Document Type" = GenJournalLine."Document Type"::Payment then begin
            // Get narration from payment journal
            NarrationText := GenJournalLine.Description;

            // Update vendor ledger entries
            VendLedgEntry.SetRange("Document No.", GenJournalLine."Document No.");
            if VendLedgEntry.FindSet() then
                repeat
                    VendLedgEntry."Document Narration" := NarrationText;
                    VendLedgEntry.Modify();
                until VendLedgEntry.Next() = 0;

            // Update bank ledger entries
            BankLedgEntry.SetRange("Document No.", GenJournalLine."Document No.");
            if BankLedgEntry.FindSet() then
                repeat
                    BankLedgEntry."Document Narration" := NarrationText;
                    BankLedgEntry.Modify();
                until BankLedgEntry.Next() = 0;

            // Update employee ledger entries (if any)
            EmpLedgEntry.SetRange("Document No.", GenJournalLine."Document No.");
            if EmpLedgEntry.FindSet() then
                repeat
                    EmpLedgEntry."Document Narration" := NarrationText;
                    EmpLedgEntry.Modify();
                until EmpLedgEntry.Next() = 0;
        end;
    end;


    procedure UpdateOrderNoOnPostedInvoice(var PurchaseHeader: Record "Purchase Header")
    var
        PurchInvHeader: Record "Purch. Inv. Header";
    begin
        // Update all posted invoices with the order number
        PurchInvHeader.SetRange("Order No.", PurchaseHeader."No.");
        if PurchInvHeader.FindSet() then
            repeat
                PurchInvHeader."Order No." := PurchaseHeader."No.";
                PurchInvHeader.Modify();
            until PurchInvHeader.Next() = 0;
    end;








}