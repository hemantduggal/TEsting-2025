codeunit 50001 PurchPost
{

    Permissions = tabledata "WHT Entry" = RIM;
    [EventSubscriber(ObjectType::Table, database::"Purchase Header", 'OnBeforeGetNoSeriesCode', '', true, true)]
    local procedure OnBeforeGetNoSeriesCode(PurchSetup: Record "Purchases & Payables Setup"; var NoSeriesCode: Code[20]; var IsHandled: Boolean; var PurchaseHeader: Record "Purchase Header")
    begin

    end;

    //Copy Fa ledger Entry Code
    procedure POSTFALedger(PurHe: Record "Purchase Header"; PurInvH: Record "Purch. Inv. Header")
    var
        FALedger: Record "FA Ledger Entry";
        FALedger1: Record "FA Ledger Entry";
        purchline: Record "Purchase Line";
        p: page "FA Ledger Entries";
        vatat: Decimal;
    begin
        purchline.Reset();
        purchline.SetRange("Document No.", PurHe."No.");
        purchline.SetRange(Type, purchline.Type::"Fixed Asset");
        if purchline.FindSet() then
            repeat
                vatat := 0;
                vatat := purchline."Amount Including VAT" - purchline."VAT Base Amount";
                if vatat <> 0 then begin
                    FALedger1.Reset();
                    if FALedger1.FindLast() then;
                    Clear(FALedger);
                    FALedger.Init();
                    FALedger."Entry No." := FALedger1."Entry No." + 1;
                    FALedger.Insert();
                    FALedger."Document Type" := FALedger."Document Type"::Invoice;
                    FALedger."Document No." := PurInvH."No.";
                    FALedger."FA Posting Date" := Purhe."Posting Date";
                    FALedger."FA Posting Type" := FALedger1."FA Posting Type";
                    FALedger."G/L Entry No." := FALedger1."G/L Entry No.";
                    FALedger."Posting Date" := FALedger1."Posting Date";
                    FALedger."Document Date" := FALedger1."Document Date";
                    FALedger."External Document No." := FALedger1."External Document No.";

                    FALedger.Description := FALedger1.Description;
                    FALedger."Depreciation Book Code" := FALedger1."Depreciation Book Code";
                    FALedger."Location Code" := Purhe."Location Code";
                    //part
                    FALedger."Part of Book Value" := true;

                    FALedger."FA Subclass Code" := FALedger1."FA Subclass Code";
                    FALedger."FA Posting Group" := FALedger1."FA Posting Group";
                    FALedger."Source Code" := FALedger1."Source Code";
                    FALedger."Transaction No." := FALedger1."Transaction No.";
                    FALedger."FA No." := purchline."No.";
                    FALedger."Gen. Posting Type" := FALedger1."Gen. Posting Type";
                    FALedger."Gen. Prod. Posting Group" := FALedger1."Gen. Prod. Posting Group";
                    FALedger."Gen. Bus. Posting Group" := FALedger1."Gen. Prod. Posting Group";
                    FALedger."Amount (LCY)" := vatat;
                    FALedger."VAT Bus. Posting Group" := FALedger1."VAT Bus. Posting Group";
                    FALedger."VAT Prod. Posting Group" := FALedger1."VAT Prod. Posting Group";
                    // FALedger."FA Posting Date" := purchline."FA Posting Date";
                    FALedger."Dimension Set ID" := purchline."Dimension Set ID";
                    FALedger."Shortcut Dimension 3 Code" := FALedger1."Shortcut Dimension 3 Code";
                    FALedger."Shortcut Dimension 4 Code" := FALedger1."Shortcut Dimension 4 Code";
                    FALedger."Shortcut Dimension 5 Code" := FALedger1."Shortcut Dimension 5 Code";
                    FALedger."Shortcut Dimension 6 Code" := FALedger1."Shortcut Dimension 6 Code";
                    FALedger."Shortcut Dimension 7 Code" := FALedger1."Shortcut Dimension 7 Code";
                    FALedger."Shortcut Dimension 8 Code" := FALedger1."Shortcut Dimension 8 Code";
                    FALedger."Global Dimension 1 Code" := FALedger1."Global Dimension 1 Code";
                    FALedger."Global Dimension 2 Code" := FALedger1."Global Dimension 2 Code";
                    FALedger.Amount := vatat;
                    FALedger."Debit Amount" := vatat;
                    FALedger."Document Narration" := PurHe."Subject of Procurement";
                    FALedger.Modify();
                    // Message('Hell');
                end;
            until purchline.Next() = 0;
    end;



    //Copy Fa Ledger entry Code
    procedure POSTFALedgerCopy(PurHe: Record "Purchase Header"; PurLine: Record "Purchase Line")
    var
        FALedger: Record "FA Ledger Entry Copy";
        FALedger1: Record "FA Ledger Entry Copy";
        purchline: Record "Purchase Line";
        vatat: Decimal;
        DimMgt: Codeunit DimensionManagement;
        ShortcutDimensionCode: array[8] of Code[20];
        Sd2: array[8] of Code[20];
    begin
        FALedger1.Reset();
        FALedger1.SetRange("Document No.", PurHe."No.");
        if FALedger1.FindFirst() then begin
            repeat
                FALedger1.Delete();
            until FALedger1.Next() = 0;
        end;
        purchline.Reset();
        purchline.SetRange("Document No.", PurHe."No.");
        purchline.SetRange(Type, purchline.Type::"Fixed Asset");
        if purchline.FindSet() then
            repeat
                vatat := 0;
                vatat := purchline."Amount Including VAT" - purchline."VAT Base Amount";

                //if vatat <> 0 then begin
                Clear(DimMgt);
                Clear(Sd2);
                DimMgt.GetShortcutDimensions(purchline."Dimension Set ID", Sd2);
                //delete cod
                //delete code
                FALedger1.Reset();
                if FALedger1.FindLast() then;
                Clear(FALedger);
                FALedger.Init();
                FALedger."Entry No." := FALedger1."Entry No." + 1;
                FALedger.Insert();
                // Message('%1', PurLine."No.");
                FALedger."Document Type" := FALedger."Document Type"::Invoice;
                FALedger."Document No." := PurHe."No.";
                FALedger."FA Posting Date" := Purhe."Posting Date";
                FALedger."FA Posting Type" := FALedger1."FA Posting Type";
                FALedger."G/L Entry No." := FALedger1."G/L Entry No.";
                FALedger."Posting Date" := FALedger1."Posting Date";
                FALedger."Document Date" := FALedger1."Document Date";
                FALedger."External Document No." := FALedger1."External Document No.";
                FALedger.Description := FALedger1.Description;
                FALedger."Depreciation Book Code" := FALedger1."Depreciation Book Code";
                FALedger."Location Code" := Purhe."Location Code";
                //part
                FALedger."Part of Book Value" := true;
                FALedger."FA Subclass Code" := FALedger1."FA Subclass Code";
                FALedger."FA Posting Group" := FALedger1."FA Posting Group";
                FALedger."Source Code" := FALedger1."Source Code";
                FALedger."Transaction No." := FALedger1."Transaction No.";
                FALedger."FA No." := purchline."No.";
                FALedger."Gen. Posting Type" := FALedger1."Gen. Posting Type";
                FALedger."Gen. Prod. Posting Group" := FALedger1."Gen. Prod. Posting Group";
                FALedger."Gen. Bus. Posting Group" := FALedger1."Gen. Prod. Posting Group";
                FALedger."Amount (LCY)" := vatat;
                FALedger."VAT Bus. Posting Group" := FALedger1."VAT Bus. Posting Group";
                FALedger."VAT Prod. Posting Group" := FALedger1."VAT Prod. Posting Group";
                // FALedger."FA Posting Date" := purchline."FA Posting Date";
                FALedger."Dimension Set ID" := purchline."Dimension Set ID";
                FALedger."Shortcut Dimension 3 Code" := SD2[3];
                FALedger."Shortcut Dimension 4 Code" := SD2[4];
                FALedger."Shortcut Dimension 5 Code" := SD2[5];
                FALedger."Shortcut Dimension 6 Code" := SD2[6];
                FALedger."Shortcut Dimension 7 Code" := SD2[7];
                FALedger."Shortcut Dimension 8 Code" := SD2[8];
                FALedger."Global Dimension 1 Code" := SD2[1];
                FALedger."Global Dimension 2 Code" := SD2[2];
                FALedger.Amount := vatat;
                FALedger."Debit Amount" := vatat;
                FALedger."FA Amount" := purchline."Line Amount" / PurHe."Currency Factor";//h.d batch1
                // Message('%1', purchline.Amount);
                FALedger."FA  VAT Amount" := vatat / PurHe."Currency Factor";//h.d batch1
                FALedger."VAT Prod. Posting Group" := purchline."VAT Prod. Posting Group";
                FALedger."VAT Amount" := purchline.Amount;
                FALedger."Total Acquisiton Amount" := purchline."Amount Including VAT" / PurHe."Currency Factor";//h.d batch1 
                FALedger.Modify();
            // Message('Hell');


            until purchline.Next() = 0;
    end;




    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnRunOnBeforeFinalizePosting', '', true, true)]
    local procedure OnRunOnBeforeFinalizePosting(var PurchaseHeader: Record "Purchase Header"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var ReturnShipmentHeader: Record "Return Shipment Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        CommitIsSuppressed: Boolean)
    var
        GlRec: Record 17;
        gen: Codeunit 12;
        GeneralPostingSetup: Record "VAT Posting Setup";
        PHRce: Record "Purchase Header";
        PLRec: Record "Purchase Line";
        GLAcc: Record "G/L Account";
        purpos: Codeunit 90;
        GenLedSet: Record "General Ledger Setup";

    begin
        if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Invoice then
            if PurchInvHeader."No." <> '***' then
                POSTFALedger(PurchaseHeader, PurchInvHeader);//S.M




        //   if PurchaseHeader."Document Type" = PurchaseHeader.doc
        GenLedSet.Get();
        GenLedSet.TestField("Vat Account");
        GlRec.Reset();
        GlRec.SetRange("Document No.", PurchInvHeader."No.");
        GlRec.SetRange("G/L Account No.", GenLedSet."Vat Account");
        if GlRec.FindFirst() then begin
            repeat
                //  Message('Hellp');
                PLRec.Reset();
                PLRec.SetRange("Document No.", PurchaseHeader."No.");
                PLRec.SetFilter("No.", '<>%1', '');
                if PLRec.FindFirst() then
                    //Message('%1..%2', PLRec."Gen. Bus. Posting Group", PLRec."Gen. Prod. Posting Group");
                    GeneralPostingSetup.Reset();
                GeneralPostingSetup.SetRange("VAT Bus. Posting Group", PLRec."Gen. Bus. Posting Group");
                GeneralPostingSetup.SetRange("VAT Prod. Posting Group", PLRec."Gen. Prod. Posting Group");
                if GeneralPostingSetup.FindFirst() then begin
                    GlRec."G/L Account No." := GeneralPostingSetup."Purchase VAT Account";
                    if GLAcc.Get(GeneralPostingSetup."Purchase VAT Account") then
                        GlRec."G/L Account Name" := GLAcc.Name;
                    GlRec.Modify();
                end;
            until GlRec.Next() = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Quote to Order", 'OnCreatePurchHeaderOnBeforePurchOrderHeaderModify', '', true, true)]
    local procedure "Purch.-Quote to Order_OnCreatePurchHeaderOnBeforePurchOrderHeaderModify"
    (
        var PurchOrderHeader: Record "Purchase Header";
        var PurchHeader: Record "Purchase Header"
    )
    begin
        PurchOrderHeader."Requisition Slip No." := PurchHeader."Requisition Slip No.";
        PurchOrderHeader."Reference No." := PurchHeader."Reference No.";
        PurchOrderHeader."Purchase Type" := PurchHeader."Purchase Type";
    end;



    [EventSubscriber(ObjectType::Table, Database::"Vendor Ledger Entry", 'OnAfterCopyVendLedgerEntryFromGenJnlLine', '', true, true)]
    local procedure "Vendor Ledger Entry_OnAfterCopyVendLedgerEntryFromGenJnlLine"
     (
         var VendorLedgerEntry: Record "Vendor Ledger Entry";
         GenJournalLine: Record "Gen. Journal Line"
     )
    begin
        VendorLedgerEntry."Vendor Type" := GenJournalLine."Vendor Type"; //PruRaj
        //VendorLedgerEntry."Line Narration1" := GenJournalLine."Line Narration1";//PRU_NEELESH
    END;



    //////WHT CODES
    var
        PurcPostVar: Codeunit 50001;
        WHTManagement: Codeunit WHTManagement;
        TempPurchLine: Record "Purchase Line" temporary;
        GLSetup: Record "General Ledger Setup";
        GLEntry: Record "G/L Entry";
        TempPurchLineGlobal: Record "Purchase Line" temporary;
        GenJnlPostLine: Codeunit GenJnlPostLine;//"Gen. Jnl.-Post Line";
        GenJnlPostLine1: Codeunit 12;
        GenJnlLineDocType: Enum "Gen. Journal Document Type";
        GenJnlLineDocNo: Code[20];
        CurrExchRate: Record "Currency Exchange Rate";
        GenJnlLineExtDocNo: Code[35];
        Text28000: Label 'You are not allowed to use payment method code when Manual Sales WHT Calc. is checked in General Ledger Setup.';

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterCheckPurchDoc', '', false, false)]
    Procedure OnAfterCheckPurchDoc(VAR PurchHeader: Record "Purchase Header"; PreviewMode: Boolean)
    begin
        // Message('chechwhtapplication');
        CheckWHTApplication(PurchHeader);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostGLAndVendor', '', false, false)]
    //local procedure OnBeforePostInvoice(var PurchHeader: Record "Purchase Header"; var vendLedgerEntry: Record "vendor Ledger Entry"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; var IsHandled: Boolean)
    local procedure OnBeforePostGLAndVendor(var PurchHeader: Record "Purchase Header"; var TempInvoicePostBuffer: Record "Invoice Post. Buffer" temporary; PreviewMode: Boolean; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; var IsHandled: Boolean)

    var
        d: Codeunit "Purch.-Post";
        TotalAmount: Decimal;
    begin


    end;

    procedure PostWHT(var PurchHeader: Record "Purchase Header"; TotalInvAmount: Decimal; TempPurchLineGlobal: Record "Purchase Line"; PurchInvHeader: Record 122)
    var
        GenJnlLine: Record "Gen. Journal Line";
        GLReg: Record "G/L Register";
        WHTPostingSetup: Record "WHT Posting Setup";
        WHTEntry: Record "WHT Entry";
        PurchCrMemoHeader: record "Purch. Cr. Memo Hdr.";
        purchline: Record "Purchase Line";
        vatat: Decimal;
        vatwht: Decimal;
        purinvline: Record "Purch. Inv. Line";
        totalmt: Decimal;
        chc: Decimal;
        PLRce: Record "Purchase Line";
        totalmt1: Decimal;
        totalamt2: decimal;
        totalamt3: decimal;
        totalamt4: decimal;
        totalamt5: decimal;
        plrec1: record "Purchase Line";

        PurRecipt: Record "Purch. Rcpt. Header";
        PHREC: Record "Purchase Header";
        amtinwht: Decimal;
        WhtAmt1: Decimal;
        VatWhtAmt1: Decimal;
        PRH: Record "Purch. Rcpt. Header";
    begin
        Clear(totalmt);
        Clear(totalmt1);
        Clear(totalamt2);
        clear(totalamt3);
        Clear(totalamt4);
        purinvline.Reset();
        purinvline.SetRange("Buy-from Vendor No.", TempPurchLineGlobal."Buy-from Vendor No.");
        if purinvline.FindFirst() then
            repeat
                totalmt += purinvline.Amount;
            until purinvline.Next() = 0;
        //  Message('%1', totalmt);
        // Message('%1..%2', TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group");
        with PurchHeader do begin
            WHTPostingSetup.Reset();
            WHTPostingSetup.SetRange("WHT Business Posting Group", TempPurchLineGlobal."WHT Business Posting Group");
            WHTPostingSetup.SetRange("WHT Product Posting Group", TempPurchLineGlobal."WHT Product Posting Group");
            if WHTPostingSetup.FindFirst() then begin
                //         Message('%1..%2', TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group");
                //       Message('hell');
                clear(vatat);
                Clear(vatwht);

                purchline.Reset();
                purchline.SetRange("Document No.", PurchHeader."No.");
                if purchline.FindSet() then
                    repeat
                        vatat += purchline."Amount Including VAT" - purchline."VAT Base Amount";
                    until purchline.Next() = 0;

                Clear(totalamt2);
                plrec1.Reset();
                plrec1.SetRange("Document No.", PurchHeader."No.");
                plrec1.SetRange("Prepayment Line", false);
                plrec1.SetFilter(plrec1."No.", '<>%1', '');
                if plrec1.FindFirst() then
                    repeat
                        PRH.Reset();
                        PRH.SetRange("No.", plrec1."Receipt No.");
                        if PRH.FindFirst() then begin
                            PHRec.Reset();
                            PHRec.SetRange("No.", PRH."Order No.");
                            if PHRec.FindFirst() then
                                totalamt2 := (vatat * PHRec."Prepayment %") / 100;
                        END;

                    until plrec1.Next() = 0;
                if totalamt2 <> 0 then
                    totalamt4 := vatat - totalamt2;

                //  Message('%1..%2', PurchInvHeader."No.", vatat);
                if (vatat <> 0) and (PurchInvHeader."No." <> '') then begin
                    //    Message('%1..%2', PurchInvHeader."No.", vatat);
                    vatwht := Round((vatat * 1) / 3, 0.01, '>');
                    //Prepay
                    if TempPurchLineGlobal."Prepayment %" <> 0 then
                        vatwht := Round((vatwht * (100 - TempPurchLineGlobal."Prepayment %")) / 100, 0.01, '>');

                    if totalamt4 <> 0 then
                        vatat := totalamt4;
                    Message('%1 VAT WHT ENTRY', vatat);

                    //Prepay
                    //Message('%1..%2..%3', vatat, vatwht, TempPurchLineGlobal."Prepayment %");
                    if "Document Type" = "Document Type"::Invoice then
                        insertvatwht(PurchInvHeader, TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group", vatwht, vatat, 'VATWHT');
                    // InsertGenJournalWHT(PurchHeader, PurchInvHeader, GenJnlLine, WHTPostingSetup.GetPrepaidWHTAccount, -vatat * 1 / 3);
                    // GenJnlPostLine.IncreaseWHTEntryNo;
                    // GenJnlPostLine1.RunWithCheck(GenJnlLine);
                end;

                if "Document Type" in ["Document Type"::Order, "Document Type"::Invoice] then begin
                    // Message('%1..%2', TotalInvAmount, WHTPostingSetup."WHT Minimum Invoice Amount");
                    if "Document Type" = "Document Type"::Invoice then begin
                        //  if totalmt >= WHTPostingSetup."WHT Minimum Invoice Amount" then begin
                        if (PurchInvHeader."No." <> '') then begin
                            Clear(vatwht);
                            PLRce.Reset();
                            PLRce.SetRange("Document No.", PurchHeader."No.");
                            PLRce.SetFilter("No.", '<>%1', '');
                            if PLRce.FindFirst() then
                                repeat
                                    totalmt1 += PLRce."Line Amount";
                                until PLRce.Next() = 0;

                            Clear(totalamt3);
                            plrec1.Reset();
                            plrec1.SetRange("Document No.", PurchHeader."No.");
                            plrec1.SetRange("Prepayment Line", false);
                            plrec1.SetFilter(plrec1."No.", '<>%1', '');
                            if plrec1.FindFirst() then
                                repeat
                                    PRH.Reset();
                                    PRH.SetRange("No.", plrec1."Receipt No.");
                                    if PRH.FindFirst() then begin
                                        PHRec.Reset();
                                        PHRec.SetRange("No.", PRH."Order No.");
                                        if PHRec.FindFirst() then
                                            totalamt3 := (totalmt1 * PHRec."Prepayment %") / 100;
                                    END;
                                until plrec1.Next() = 0;




                            vatwht := Round((totalmt1 * WHTPostingSetup."WHT %") / 100, 0.01, '>');

                            if totalamt3 <> 0 then
                                totalmt1 := totalmt1 - totalamt3;
                            Message('%1 Inv WHT ENTRY', totalmt1);
                            //Prepay
                            if TempPurchLineGlobal."Prepayment %" <> 0 then
                                vatwht := Round((vatwht * (100 - TempPurchLineGlobal."Prepayment %")) / 100, 0.01, '>');
                            //Prepay

                            insertvatwht(PurchInvHeader, TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group", vatwht, totalmt1, 'WHTENTRY');
                            //END;
                            //WHTManagement.InsertVendInvoiceWHT(PurchInvHeader);

                            //vatwht
                            WHTEntry.Reset();

                            WHTEntry.SetRange("Document Type", WHTEntry."Document Type"::Invoice);
                            WHTEntry.SetRange("Document No.", PurchInvHeader."No.");
                            WHTEntry.Setfilter("Transaction Type", '%1|%2', WHTEntry."Transaction Type"::"WHT entry", WHTEntry."Transaction Type"::"Vat-WHT");
                            if WHTEntry.Find('-') then
                                repeat
                                    //  chc += 1;

                                    WHTPostingSetup.Reset();
                                    WHTPostingSetup.SetRange("WHT Business Posting Group", WHTEntry."WHT Bus. Posting Group");
                                    WHTPostingSetup.SetRange("WHT Product Posting Group", WHTEntry."WHT Prod. Posting Group");
                                    if WHTPostingSetup.FindFirst() then;
                                    //     WHTPostingSetup.Get(WHTEntry."WHT Bus. Posting Group", WHTEntry."WHT Prod. Posting Group");
                                    if (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::Payment) and
                                       (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::" ")
                                    then
                                        if WHTEntry.Amount <> 0 then begin
                                            //          Message('hell');
                                            // PurchHeader."WHT Amount" := PurchHeader."WHT Avendormount" + WHTEntry.Amount;
                                            InsertGenJournalWHT(PurchHeader, PurchInvHeader, GenJnlLine, WHTPostingSetup.GetPrepaidWHTAccount, -WHTEntry.Amount);
                                            GenJnlPostLine.IncreaseWHTEntryNo;
                                            GenJnlPostLine1.RunWithCheck(GenJnlLine);
                                        end;
                                until WHTEntry.Next() = 0;

                            if WHTEntry.Find('+') then
                                if GLReg.FindLast() then begin
                                    GLReg."To WHT Entry No." := WHTEntry."Entry No.";
                                    GLReg.Modify();
                                end;
                        END;
                    END;
                end
                else begin
                    WHTManagement.InsertvendCreditWHT(purchCrMemoHeader, "Applies-to ID");
                    WHTEntry.Reset();
                    WHTEntry.SetRange("Document Type", WHTEntry."Document Type"::"Credit Memo");
                    WHTEntry.SetRange("Document No.", PurchCrMemoHeader."No.");
                    if WHTEntry.Find('-') then
                        repeat
                            // message('%1', WHTEntry);
                            WHTPostingSetup.Get(WHTEntry."WHT Bus. Posting Group", WHTEntry."WHT Prod. Posting Group");
                            if (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::Payment) and
                               (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::" ")
                            then
                                if WHTEntry.Amount <> 0 then begin

                                    //PurchHeader."WHT Amount" := PurchHeader."WHT Amount" + WHTEntry.Amount;
                                    InsertGenJournalWHT(PurchHeader, PurchInvHeader, GenJnlLine, WHTPostingSetup.GetPrepaidWHTAccount, -WHTEntry.Amount);
                                    GenJnlPostLine.IncreaseWHTEntryNo;
                                    GenJnlPostLine1.RunWithCheck(GenJnlLine);
                                end;
                        until WHTEntry.Next() = 0;

                    if WHTEntry.Find('+') then
                        if GLReg.FindLast() then begin
                            GLReg."To WHT Entry No." := WHTEntry."Entry No.";
                            GLReg.Modify();
                        end;
                end;

            end;
        end;

        // if (PurchHeader."WHT Amount" <> 0) then
        //   WHTManagement.PrintWHTSlips(GLReg, false);
    end;

    procedure insertvatwht(var purinvhead: Record "Purch. Inv. Header"; var genbus: code[30]; var genprod: code[30]; var amt: Decimal; var totalamt: decimal; TranType: text[50])
    var
        whtentry: Record "WHT Entry";
        lastno: Integer;
    begin

        whtentry.Reset();
        if whtentry.FindLast() then
            lastno := whtentry."Entry No.";
        //    Message('%1..%2..%3', amt, purinvhead."No.", lastno);
        whtentry.Reset();
        whtentry.Init();
        if TranType = 'VATWHT' then
            whtentry."Transaction Type" := whtentry."Transaction Type"::"Vat-WHT"
        else if TranType = 'WHTENTRY' then
            whtentry."Transaction Type" := whtentry."Transaction Type"::"WHT entry";
        whtentry."Entry No." := lastno + 1;
        whtentry."Gen. Bus. Posting Group" := purinvhead."Gen. Bus. Posting Group";
        whtentry."Gen. Prod. Posting Group" := '';
        whtentry."WHT Bus. Posting Group" := genbus;
        whtentry."WHT Prod. Posting Group" := genprod;
        whtentry."Document Type" := whtentry."Document Type"::Invoice;
        whtentry."Document No." := purinvhead."No.";
        whtentry."Document Narration" := purinvhead."Subject of Procurement";//h.d

        if purinvhead."Currency Code" = 'UGX' then begin
            whtentry.Amount := amt;
            whtentry."Amount (LCY)" := amt;
            whtentry.Base := totalamt;
            // message('%1..AMT 2nd  ..%2 ', totalamt, amt);

            whtentry."Base (LCY)" := totalamt;
            whtentry."Rem Realized Amount" := amt;
            whtentry."Rem Realized Amount (LCY)" := amt;
            whtentry."Rem Realized Base" := amt;
            whtentry."Rem Realized Base (LCY)" := amt;
        END ELSE begin
            whtentry.Amount := amt;
            whtentry."Amount (LCY)" := amt / purinvhead."Currency Factor";
            whtentry.Base := totalamt;

            whtentry."Base (LCY)" := totalamt;

            whtentry."Rem Realized Amount" := amt;
            whtentry."Rem Realized Amount (LCY)" := amt;
            whtentry."Rem Realized Base" := amt;
            whtentry."Rem Realized Base (LCY)" := amt;
        end;
        // Error('ok');
        whtentry.Insert();

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostBalancingEntry', '', false, false)]
    procedure OnBeforePostBalancingEntry(VAR GenJnlLine: Record "Gen. Journal Line";
    PurchHeader: Record "Purchase Header"; VAR TotalPurchLine: Record "Purchase Line";
    VAR TotalPurchLineLCY: Record "Purchase Line")
    var

        Text28000: label 'You are not allowed to use payment method code when Manual Sales WHT Calc. is checked in General Ledger Setup.';
        GLSetup: Record "General Ledger Setup";
        TotalPurchLine2: Record "Purchase Line";
        GenJnlTemplate: Record "Gen. Journal Template";
        GenJnlBatch: Record "Gen. Journal Batch";
        TempPurchLineGlobal: Record "Purchase Line";
    begin

        //>>PRU_RPG WHT_0.1
        IF GLSetup."Manual Sales WHT Calc." THEN
            ERROR(Text28000);

        GenJnlLine."WHT Business Posting Group" := TempPurchLineGlobal."WHT Business Posting Group";
        GenJnlLine."WHT Product Posting Group" := TempPurchLineGlobal."WHT Product Posting Group";
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterPostPurchLines', '', true, true)]
    local procedure "Purch.-Post_OnAfterPostPurchLines"
    (
        var PurchHeader: Record "Purchase Header";
        //var PurchReceiptHeader: Record "Purch. Rcpt. Header";
        var PurchInvHeader: Record "Purch. Inv. Header";
        // var PurchCrMemoHeader: Record "Purch. Cr. Memo Hdr.";
        //var ReturnReceiptHeader: Record "Return Receipt Header";
        WhseShip: Boolean;
        WhseReceive: Boolean;
        var PurchLinesProcessed: Boolean;
        CommitIsSuppressed: Boolean;
        EverythingInvoiced: Boolean;
        var TempPurchLineGlobal: Record "Purchase Line"
    )
    var
        TempPurchLineGlobal1: Record "Purchase Line";
    begin
        PurchHeader.CalcFields(Amount);

        // Message('%1..%2..%3', TempPurchLineGlobal."No.", TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group");
        TempPurchLineGlobal1.Reset();
        TempPurchLineGlobal1.SetRange("Document No.", PurchHeader."No.");
        TempPurchLineGlobal1.Setfilter("WHT Business Posting Group", '<>%1', '');
        TempPurchLineGlobal1.SetFilter("No.", '<>%1', '');
        if TempPurchLineGlobal1.FindFirst() then;
        GLSetup.Get();
        if PurchHeader."Vendor Type" <> PurchHeader."Vendor Type"::Staff then
            if GLSetup."Enable WHT" then //and (not GLSetup."Enable GST (Australia)")
                PostWHT(PurchHeader, PurchHeader.Amount, TempPurchLineGlobal1, PurchInvHeader);
    end;


    ///
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnPostBalancingEntryOnAfterInitNewLine', '', false, false)]
    local Procedure OnPostBalancingEntryOnAfterInitNewLine(purchHeader: Record "Purchase Header"; var GenJnlLine: Record "Gen. Journal Line")
    begin
        GenJnlLine."WHT Business Posting Group" := TempPurchLineGlobal."WHT Business Posting Group";
        GenJnlLine."WHT Product Posting Group" := TempPurchLineGlobal."WHT Product Posting Group";
    end;
    ////vat wht
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnDivideAmountOnBeforeTempVATAmountLineRemainderModify', '', false, false)]
    local procedure OnDivideAmountOnBeforeTempVATAmountLineRemainderModify(PurchHeader: Record "Purchase Header"; var PurchLine: Record "Purchase Line"; var TempVATAmountLine: Record "VAT Amount Line" temporary; var TempVATAmountLineRemainder: Record "VAT Amount Line" temporary; Currency: Record Currency);
    begin

    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforeCheckExtDocNo', '', false, false)]
    local procedure OnBeforeCheckExtDocNo(PurchaseHeader: Record "Purchase Header"; DocumentType: Enum "Gen. Journal Document Type"; ExtDocNo: Text[35]; var IsHandled: Boolean);
    begin
        IsHandled := true;
    end;



    /*
        [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnInsertPostedHeadersOnBeforeInsertInvoiceHeader', '', false, false)]
        local procedure OnInsertPostedHeadersOnBeforeInsertInvoiceHeader(purchHeader: Record "purchase Header"; var IsHandled: Boolean; purchInvHeader: Record 122; var GenJnlLineDocType: Enum "Gen. Journal Document Type"; var GenJnlLineDocNo: Code[20]; var GenJnlLineExtDocNo: Code[35])
        var
            GenJnlLine: Record "Gen. Journal Line";
           purchCrMemoHeader: Record "purch. Cr.Memo Header";
        begin
            if purchHeader.Invoice then begin
                if purchHeader."Document Type" in [purchHeader."Document Type"::Order, purchHeader."Document Type"::Invoice] then begin
                    GenJnlLineDocType := GenJnlLine."Document Type"::Invoice;
                    GenJnlLineDocNo := purchInvHeader."No.";
                    GenJnlLineExtDocNo := purchInvHeader."External Document No.";
                end else begin // Credit Memo
                    GenJnlLineDocType := GenJnlLine."Document Type"::"Credit Memo";
                    GenJnlLineDocNo := purchCrMemoHeader."No.";
                    GenJnlLineExtDocNo := purchCrMemoHeader."External Document No.";
                end;
            end;
        end;
    */



    procedure InsertGenJournalWHT(var PurchHeader: Record "Purchase Header"; PurchInvHeader: record 122; var GenJnlLine: Record "Gen. Journal Line"; AccountNo: Code[20]; AmountWHT: Decimal)
    begin
        with GenJnlLine do begin
            Init();
            "Posting Date" := PurchHeader."Posting Date";
            "Document Date" := PurchHeader."Document Date";
            Description := PurchHeader."Posting Description";
            "Shortcut Dimension 1 Code" := PurchHeader."Shortcut Dimension 1 Code";
            "Shortcut Dimension 2 Code" := PurchHeader."Shortcut Dimension 2 Code";
            "Dimension Set ID" := PurchHeader."Dimension Set ID";
            "Reason Code" := PurchHeader."Reason Code";
            "Account Type" := "Account Type"::"G/L Account";
            "Account No." := AccountNo;
            "Document Type" := "Document Type"::Invoice;
            "Document No." := PurchInvHeader."No.";
            "External Document No." := GenJnlLineExtDocNo;
            "Currency Code" := PurchHeader."Currency Code";
            Amount := AmountWHT;
            "Source Currency Code" := PurchHeader."Currency Code";
            "Source Currency Amount" := AmountWHT;
            if PurchHeader."Currency Code" <> '' then
                "Amount (LCY)" :=
                  Round(
                    CurrExchRate.ExchangeAmtFCYToLCY(
                      PurchHeader."Posting Date", PurchHeader."Currency Code", AmountWHT, PurchHeader."Currency Factor"));
            if PurchHeader."Currency Code" = '' then
                "Currency Factor" := 1
            else
                "Currency Factor" := PurchHeader."Currency Factor";
            //// "Sales/Purch. (LCY)" := -TotalPurchLineLCY.Amount;
            Correction := PurchHeader.Correction;
            // "Inv. Discount (LCY)" := -TotalPurchLineLCY."Inv. Discount Amount";
            "Sell-to/Buy-from No." := PurchHeader."Sell-to Customer No.";
            "Bill-to/Pay-to No." := PurchHeader."Buy-from Vendor No.";
            "System-Created Entry" := true;
            "On Hold" := PurchHeader."On Hold";
            "Allow Application" := PurchHeader."Bal. Account No." = '';
            "Due Date" := PurchHeader."Due Date";
            "Payment Terms Code" := PurchHeader."Payment Terms Code";
            "Source Type" := "Source Type"::Vendor;
            "Source No." := PurchHeader."Buy-from Vendor No.";
            // "Source Code" := SrcCode;
            "Posting No. Series" := PurchHeader."Posting No. Series";
            //"IC Partner Code" := PurchHeader."Sell-to IC Partner Code";
            //  Adjustment := PurchHeader.Adjustment;
            //  "BAS Adjustment" := PurchHeader."BAS Adjustment";
            //  "Adjustment Applies-to" := PurchHeader."Adjustment Applies-to";
            // Message('%1', "Source No.");
        end;
    end;


    procedure CheckWHTApplication(PurchHeader: Record "Purchase Header")
    begin
        with PurchHeader do begin
            if IsCreditDocType() then begin
                if ("Applies-to Doc. Type" = "Applies-to Doc. Type"::Invoice) and ("Applies-to Doc. No." <> '') then
                    WHTManagement.CheckApplicationPurchWHT(PurchHeader);
                if (("Applies-to Doc. Type" = "Applies-to Doc. Type"::Refund) and ("Applies-to Doc. No." <> '')) or
                   ("Applies-to ID" <> '')
                then
                    WHTManagement.CheckApplicationPurchWHT(PurchHeader);
            end;
            //  Message('chechwhtapplication...');
            if "Document Type" in ["Document Type"::Invoice] then begin
                if ("Applies-to Doc. Type" = "Applies-to Doc. Type"::"Credit Memo") and ("Applies-to Doc. No." <> '') then
                    WHTManagement.CheckApplicationPurchWHT(PurchHeader);

                if (("Applies-to Doc. Type" = "Applies-to Doc. Type"::Payment) and ("Applies-to Doc. No." <> '')) or
                   ("Applies-to ID" <> '')
                then
                    WHTManagement.CheckApplicationPurchWHT(PurchHeader);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostVendorEntry', '', true, true)]
    local procedure "Purch.-Post_OnBeforePostVendorEntry"
      (
           var GenJnlLine: Record "Gen. Journal Line";
     var PurchHeader: Record "Purchase Header";
     var TotalPurchLine: Record "Purchase Line";
     var TotalPurchLineLCY: Record "Purchase Line";
     //CommitIsSuppressed: Boolean;
     PreviewMode: Boolean;
     var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"
      )
    var
        WHTEntry: Record "WHT Entry";
        WHTPostingSetup: Record "WHT Posting Setup";
        vatamt: Decimal;

    begin
        // vatamt := TotalPurchLineLCY."Amount Including VAT" - TotalPurchLineLCY."VAT Base Amount";
        // // Message('%1..%2', GenJnlLine.Amount, vatamt / 3);
        // if vatamt <> 0 then begin
        //     GenJnlLine.Amount := GenJnlLine.Amount + (vatamt / 3) / 2;
        //     GenJnlLine."Amount (LCY)" := GenJnlLine.Amount + (vatamt / 3) / 2;
        // end;
        //   Message('%1', GenJnlLine.Amount);
        WHTEntry.Reset();
        WHTEntry.SetRange("Document Type", WHTEntry."Document Type"::Invoice);
        WHTEntry.SetRange("Document No.", GenJnlLine."Document No.");
        if WHTEntry.Find('-') then
            repeat

                WHTPostingSetup.Reset();
                WHTPostingSetup.SetRange("WHT Business Posting Group", WHTEntry."WHT Bus. Posting Group");
                WHTPostingSetup.SetRange("WHT Product Posting Group", WHTEntry."WHT Prod. Posting Group");
                if WHTPostingSetup.FindFirst() then;
                //  WHTPostingSetup.Get(WHTEntry."WHT Bus. Posting Group", WHTEntry."WHT Prod. Posting Group");
                if (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::Payment) and
                   (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::" ")
                then
                    if WHTEntry.Amount <> 0 then begin
                        // Message('%1..%2..%3', WHTEntry."Amount (LCY)", GenJnlLine.Amount, GenJnlLine."Amount (LCY)");
                        GenJnlLine.Amount := GenJnlLine.Amount + WHTEntry.Amount;
                        GenJnlLine."Amount (LCY)" := GenJnlLine."Amount (LCY)" + WHTEntry."Amount (LCY)";  //glwht
                                                                                                           // Message('%1', GenJnlLine.Amount);
                    END;
            //         Message('%1WHT', GenJnlLine.Amount);
            until WHTEntry.Next() = 0;
        //  Error('%1..%2', GenJnlLine.Amount, GenJnlLine."Amount (LCY)");
        //  Error('Hell');

        GenJnlLine."Vendor Type" := PurchHeader."Vendor Type"; //PruRaj
                                                               ///wht codes
        GenJnlLine."Document Narration" := PurchHeader."Subject of Procurement";
        GenJnlLine."WHT Business Posting Group" := TempPurchLineGlobal."WHT Business Posting Group";
        GenJnlLine."WHT Product Posting Group" := TempPurchLineGlobal."WHT Product Posting Group";
    END;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforeInsertGlobalGLEntry', '', true, true)]
    local procedure "Gen. Jnl.-Post Line_OnBeforeInsertGlobalGLEntry"
    (
        var GlobalGLEntry: Record "G/L Entry";
        GenJournalLine: Record "Gen. Journal Line";
        GLRegister: Record "G/L Register"
    )
    begin
        // Message('%1 --', GlobalGLEntry.Amount);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterSettingIsTransactionConsistent', '', true, true)]
    local procedure "Gen. Jnl.-Post Line_OnAfterSettingIsTransactionConsistent"
    (
        GenJournalLine: Record "Gen. Journal Line";
        var IsTransactionConsistent: Boolean
    )
    var
        WHTEntry: Record "WHT Entry";
        WHTPostingSetup: Record "WHT Posting Setup";
    begin
        if GenJournalLine."Document No." <> '***' then begin
            WHTEntry.Reset();
            WHTEntry.SetRange("Document Type", WHTEntry."Document Type"::Invoice);
            WHTEntry.SetRange("Document No.", GenJournalLine."Document No.");
            if WHTEntry.Find('-') then
                repeat
                    WHTPostingSetup.Reset();
                    WHTPostingSetup.SetRange("WHT Business Posting Group", WHTEntry."WHT Bus. Posting Group");
                    WHTPostingSetup.SetRange("WHT Product Posting Group", WHTEntry."WHT Prod. Posting Group");
                    if WHTPostingSetup.FindFirst() then;
                    //  WHTPostingSetup.Get(WHTEntry."WHT Bus. Posting Group", WHTEntry."WHT Prod. Posting Group");
                    if (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::Payment) and
                       (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::" ")
                    then
                        if WHTEntry.Amount <> 0 then begin
                            IsTransactionConsistent := true;
                        END;
                until WHTEntry.Next() = 0;
        END;
    end;


    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterGetNoSeriesCode', '', false, false)]
    local procedure OnAfterGetNoSeriesCode(var PurchHeader: Record "Purchase Header"; PurchSetup: Record "Purchases & Payables Setup"; var NoSeriesCode: Code[20]);
    var
        pursetup: Record "Purchases & Payables Setup";
    begin
        pursetup.Get();

        if PurchHeader.Direct = true then begin
            NoSeriesCode := PurchSetup."Direct Invoice";
        end else if (PurchHeader."Vendor Type" = PurchHeader."Vendor Type"::Staff) then begin
            NoSeriesCode := PurchSetup."Staff Invoice";
        end
        else if PurchHeader.Cash = true then begin
            NoSeriesCode := PurchSetup."Cash Invoice";

        end;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforeCheckExternalDocumentNumber', '', false, false)]
    local procedure "Purch.-Post_OnBeforeCheckExternalDocumentNumber"(VendorLedgerEntry: Record "Vendor Ledger Entry"; PurchaseHeader: Record "Purchase Header"; var Handled: Boolean; DocType: Option; ExtDocNo: Text[35]; SrcCode: Code[10]; GenJnlLineDocType: Enum "Gen. Journal Document Type"; GenJnlLineDocNo: Code[20]; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; var TotalPurchLine: Record "Purchase Line"; var TotalPurchLineLCY: Record "Purchase Line")
    begin
        Handled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforeCheckPurchExtDocNoProcedure', '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnBeforeCheckPurchExtDocNoProcedure"(var GenJnlLine: Record "Gen. Journal Line"; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchase-Post Prepayments", 'OnAfterCreateLinesOnBeforeGLPosting', '', true, true)]
    local procedure OnAfterCreateLinesOnBeforeGLPosting(var PurchaseHeader: Record "Purchase Header"; PurchInvHeader: Record "Purch. Inv. Header"; PurchCrMemoHeader: Record "Purch. Cr. Memo Hdr."; var TempPrepmtInvLineBuffer: Record "Prepayment Inv. Line Buffer" temporary; DocumentType: Option; var LastLineNo: Integer)
    var
        PurchHeader: Record "Purchase Header";
        TempPurchLineGlobal1: Record "Purchase Line";
    begin
        PurchHeader.get(PurchHeader."Document Type"::Order, PurchaseHeader."No.");
        PurchHeader.CalcFields(Amount);


        TempPurchLineGlobal1.Reset();
        TempPurchLineGlobal1.SetRange("Document No.", PurchHeader."No.");
        if TempPurchLineGlobal1.FindFirst() then;

        //Message('%1..%2', TempPurchLineGlobal1."Line No.", PurchHeader."No.");

        GLSetup.Get();
        if PurchHeader."Vendor Type" <> PurchHeader."Vendor Type"::Staff then
            if GLSetup."Enable WHT" then //and (not GLSetup."Enable GST (Australia)")
                PostPrepaymentWHT(PurchHeader, PurchHeader.Amount, TempPurchLineGlobal1, PurchInvHeader);
    end;


    //Prepay
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchase-Post Prepayments", 'OnAfterFillInvLineBuffer', '', true, true)]
    local procedure OnAfterFillInvLineBuffer(var PrepmtInvLineBuf: Record "Prepayment Inv. Line Buffer"; PurchLine: Record "Purchase Line"; CommitIsSuppressed: Boolean; PurchaseHeader: Record "Purchase Header")
    begin
        PrepmtInvLineBuf."Line No." := PurchLine."Line No.";
    end;

    //Prepay
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchase-Post Prepayments", 'OnBeforePurchInvLineInsert', '', true, true)]
    local procedure OnBeforePurchInvLineInsert(var PurchInvLine: Record "Purch. Inv. Line"; PurchInvHeader: Record "Purch. Inv. Header"; PrepmtInvLineBuffer: Record "Prepayment Inv. Line Buffer"; CommitIsSupressed: Boolean)
    var


        PLRec: Record "Purchase Line";
        itemrec: Record item;
        invepostset: Record "General Posting Setup";
        farec: Record "FA Depreciation Book";
        fapostset: Record "FA Posting Group";
        PH: Record "Purchase Header";
    begin
        //  Message('%1', PrepmtInvLineBuffer."Line No.");
        PLRec.Reset();
        PLRec.SetRange("Document No.", PurchInvHeader."Order No.");
        //    PLRec.SetRange("No.",PrepmtInvLineBuffer."G/L Account No.");
        PLRec.SetRange("Line No.", PrepmtInvLineBuffer."Line No.");
        if PLRec.FindFirst() then begin
            PurchInvLine."VAT Prod. Posting Group" := PLRec."VAT Prod. Posting Group";
            PurchInvLine."VAT Bus. Posting Group" := PLRec."VAT Bus. Posting Group";
            PurchInvLine."Shortcut dimension 9" := PLRec."Shortcut dimension 9";
            PurchInvLine."Shortcut dimension 10" := PLRec."Shortcut dimension 10";
            PurchInvLine."WHT Product Posting Group" := PLRec."WHT Product Posting Group";
            PurchInvLine."WHT Business Posting Group" := PLRec."WHT Business Posting Group";
            //    PurchInvLine.postingaccountno := PLRec.postingaccountno;
            if PLRec.Type = PLRec.Type::Item then begin
                if itemrec.get(PLRec."No.") then
                    if invepostset.get(PLRec."Gen. Bus. Posting Group", PLRec."Gen. Prod. Posting Group") then
                        PurchInvLine.postingaccountno := invepostset."Purch. Account";
            end else if PLRec.type = PLRec.type::"G/L Account" then
                    PurchInvLine.postingaccountno := PLRec."No."
            else
                if PLRec.Type = PLRec.Type::"Fixed Asset" then begin
                    farec.setrange("FA No.", PLRec."No.");
                    if farec.FindFirst() then begin
                        fapostset.SetRange(Code, FARec."FA Posting Group");
                        if fapostset.FindFirst() then
                            PurchInvLine.postingaccountno := fapostset."Acquisition Cost Account";
                    end;
                end;
            //Error('%1..%2', PurchInvLine.postingaccountno, PLRec.postingaccountno);
            PurchInvLine."WHT Amount" := PLRec."WHT Amount";
            PurchInvLine.Quantity := PLRec.Quantity;
            PurchInvLine."Quantity (Base)" := PLRec."Quantity (Base)";
            PH.Reset();
            if PH.get(PLRec."Document Type", PLRec."Document No.") then;
            PurchInvLine."Amount Including VAT" := (PLRec."Amount Including VAT" * PH."Prepayment %") / 100;
            PurchInvLine."Line Amount" := (PLRec."Line Amount" * PH."Prepayment %") / 100;
            PurchInvLine."Direct Unit Cost" := (PLRec."Direct Unit Cost" * PH."Prepayment %") / 100;
            PurchInvLine."Line No." := PrepmtInvLineBuffer."Line No.";
        end;
    end;
    //Prepay

    procedure updatepostingacc()
    var

    begin

    end;

    //Prepay
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchase-Post Prepayments", 'OnBeforePostVendorEntry', '', true, true)]
    local procedure OnBeforePostVendorEntry(var GenJnlLine: Record "Gen. Journal Line"; TotalPrepmtInvLineBuffer: Record "Prepayment Inv. Line Buffer"; TotalPrepmtInvLineBufferLCY: Record "Prepayment Inv. Line Buffer"; CommitIsSupressed: Boolean)
    var
        WHTEntry: Record "WHT Entry";
        WHTPostingSetup: Record "WHT Posting Setup";
        vatamt: Decimal;
        PurchHeader: Record "Purchase Header";
    begin
        WHTEntry.Reset();
        WHTEntry.SetRange("Document Type", WHTEntry."Document Type"::Invoice);
        WHTEntry.SetRange("Document No.", GenJnlLine."Document No.");
        if WHTEntry.Find('-') then
            repeat
                WHTPostingSetup.Reset();
                WHTPostingSetup.SetRange("WHT Business Posting Group", WHTEntry."WHT Bus. Posting Group");
                WHTPostingSetup.SetRange("WHT Product Posting Group", WHTEntry."WHT Prod. Posting Group");
                if WHTPostingSetup.FindFirst() then;
                //  WHTPostingSetup.Get(WHTEntry."WHT Bus. Posting Group", WHTEntry."WHT Prod. Posting Group");
                if (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::Payment) and
                   (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::" ")
                then
                    if WHTEntry.Amount <> 0 then begin
                        GenJnlLine.Amount := GenJnlLine.Amount + WHTEntry.Amount;
                        GenJnlLine."Amount (LCY)" := GenJnlLine."Amount (LCY)" + WHTEntry.Amount;  //glwht
                                                                                                   // Message('%1', GenJnlLine.Amount);
                    END;
            until WHTEntry.Next() = 0;

    end;

    procedure PostPrepaymentWHT(var PurchHeader: Record "Purchase Header"; TotalInvAmount: Decimal; TempPurchLineGlobal: Record "Purchase Line"; PurchInvHeader: Record 122)
    var
        GenJnlLine: Record "Gen. Journal Line";
        GLReg: Record "G/L Register";
        WHTPostingSetup: Record "WHT Posting Setup";
        WHTEntry: Record "WHT Entry";
        PurchCrMemoHeader: record "Purch. Cr. Memo Hdr.";
        purchline: Record "Purchase Line";
        vatat: Decimal;
        vatwht: Decimal;
        purinvline: Record "Purch. Inv. Line";
        totalmt: Decimal;
        chc: Decimal;
        PLRce: Record "Purchase Line";
        totalmt1: Decimal;
        totalmt3: Decimal;
        totalmt2: Decimal;
    begin
        Clear(totalmt);
        Clear(totalmt1);
        purinvline.Reset();
        purinvline.SetRange("Buy-from Vendor No.", TempPurchLineGlobal."Buy-from Vendor No.");
        if purinvline.FindFirst() then
            repeat
                totalmt += purinvline.Amount;
            until purinvline.Next() = 0;
        //   Message('%1..%2', TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group");
        with PurchHeader do begin
            WHTPostingSetup.Reset();
            WHTPostingSetup.SetRange("WHT Business Posting Group", TempPurchLineGlobal."WHT Business Posting Group");
            WHTPostingSetup.SetRange("WHT Product Posting Group", TempPurchLineGlobal."WHT Product Posting Group");
            if WHTPostingSetup.FindFirst() then begin
                //         Message('%1..%2', TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group");
                //       Message('hell');
                clear(vatat);
                Clear(totalmt2);
                Clear(vatwht);
                purchline.Reset();
                purchline.SetRange("Document No.", PurchHeader."No.");
                if purchline.FindSet() then
                    repeat
                        vatat += purchline."Amount Including VAT" - purchline."VAT Base Amount";
                        totalmt2 += purchline."Amount Including VAT" - purchline."VAT Base Amount";
                    until purchline.Next() = 0;
                //  Message('%1..%2', PurchInvHeader."No.", vatat);
                if (vatat <> 0) and (PurchInvHeader."No." <> '') then begin

                    vatwht := Round((vatat * 1) / 3, 0.01, '>');
                    vatwht := Round((vatwht * PurchHeader."Prepayment %") / 100, 0.01, '>');

                    if PurchHeader."Prepayment %" <> 0 then begin
                        Clear(vatat);
                        vatat := (totalmt2 * PurchHeader."Prepayment %") / 100;

                    end;
                    Message('%1 VAT WHT', vatat);

                    if "Document Type" = "Document Type"::Order then
                        insertvatwht(PurchInvHeader, TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group", vatwht, vatat, 'VATWHT');

                end;

                if "Document Type" in ["Document Type"::Order, "Document Type"::Order] then begin
                    // Message('%1..%2', TotalInvAmount, WHTPostingSetup."WHT Minimum Invoice Amount");
                    if "Document Type" = "Document Type"::Order then begin
                        //  if totalmt >= WHTPostingSetup."WHT Minimum Invoice Amount" then begin
                        if (PurchInvHeader."No." <> '') then begin
                            Clear(vatwht);
                            Clear(totalmt3);
                            PLRce.Reset();
                            PLRce.SetRange("Document No.", PurchHeader."No.");
                            PLRce.SetFilter("No.", '<>%1', '');
                            if PLRce.FindFirst() then
                                repeat
                                    totalmt1 += PLRce."Line Amount";
                                    totalmt3 += PLRce."Line Amount";

                                until PLRce.Next() = 0;

                            vatwht := Round((totalmt1 * WHTPostingSetup."WHT %") / 100, 0.01, '>');
                            vatwht := Round((vatwht * PurchHeader."Prepayment %") / 100, 0.01, '>');
                            if PurchHeader."Prepayment %" <> 0 then begin
                                Clear(totalmt1);
                                totalmt1 := (totalmt3 * PurchHeader."Prepayment %") / 100;
                                //  totalmt1 := totalmt3 - vatat;
                            end;
                            Message('%1 WHT ENTRY', totalmt1);
                            insertvatwht(PurchInvHeader, TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group", vatwht, totalmt1, 'WHTENTRY');
                            //END;
                            //WHTManagement.InsertVendInvoiceWHT(PurchInvHeader);
                            //    Message('%1..%2..%3..%4', TempPurchLineGlobal."Line No.", PurchInvHeader."No.", totalmt1, vatwht);
                            //vatwht
                            WHTEntry.Reset();

                            WHTEntry.SetRange("Document Type", WHTEntry."Document Type"::Invoice);
                            WHTEntry.SetRange("Document No.", PurchInvHeader."No.");
                            WHTEntry.Setfilter("Transaction Type", '%1|%2', WHTEntry."Transaction Type"::"WHT entry", WHTEntry."Transaction Type"::"Vat-WHT");
                            if WHTEntry.Find('-') then
                                repeat
                                    //  chc += 1;

                                    WHTPostingSetup.Reset();
                                    WHTPostingSetup.SetRange("WHT Business Posting Group", WHTEntry."WHT Bus. Posting Group");
                                    WHTPostingSetup.SetRange("WHT Product Posting Group", WHTEntry."WHT Prod. Posting Group");
                                    if WHTPostingSetup.FindFirst() then;
                                    //     WHTPostingSetup.Get(WHTEntry."WHT Bus. Posting Group", WHTEntry."WHT Prod. Posting Group");
                                    if (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::Payment) and
                                       (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::" ")
                                    then
                                        //          Message('%1', WHTEntry.Amount);
                                        if WHTEntry.Amount <> 0 then begin

                                            //          Message('hell');
                                            // PurchHeader."WHT Amount" := PurchHeader."WHT Avendormount" + WHTEntry.Amount;
                                            InsertGenJournalWHT(PurchHeader, PurchInvHeader, GenJnlLine, WHTPostingSetup.GetPrepaidWHTAccount, -WHTEntry.Amount);
                                            GenJnlPostLine.IncreaseWHTEntryNo;
                                            GenJnlPostLine1.RunWithCheck(GenJnlLine);
                                        end;
                                until WHTEntry.Next() = 0;

                            if WHTEntry.Find('+') then
                                if GLReg.FindLast() then begin
                                    GLReg."To WHT Entry No." := WHTEntry."Entry No.";
                                    GLReg.Modify();
                                end;
                        END;
                    END;
                end;

            end;
        end;

        // if (PurchHeader."WHT Amount" <> 0) then
        //   WHTManagement.PrintWHTSlips(GLReg, false);
    end;


    // procedure PostPrepaymentWHT(var PurchHeader: Record "Purchase Header"; TotalInvAmount: Decimal; TempPurchLineGlobal: Record "Purchase Line"; PurchInvHeader: Record 122)
    // var
    //     GenJnlLine: Record "Gen. Journal Line";
    //     GLReg: Record "G/L Register";
    //     WHTPostingSetup: Record "WHT Posting Setup";
    //     WHTEntry: Record "WHT Entry";
    //     PurchCrMemoHeader: record "Purch. Cr. Memo Hdr.";
    //     purchline: Record "Purchase Line";
    //     vatat: Decimal;
    //     vatwht: Decimal;
    //     purinvline: Record "Purch. Inv. Line";
    //     totalmt: Decimal;
    //     chc: Decimal;
    //     PLRce: Record "Purchase Line";
    //     totalmt1: Decimal;
    //     totalWHTAMT: Decimal;
    // begin
    //     Clear(totalmt);
    //     Clear(totalmt1);
    //     purinvline.Reset();
    //     purinvline.SetRange("Buy-from Vendor No.", TempPurchLineGlobal."Buy-from Vendor No.");
    //     if purinvline.FindFirst() then
    //         repeat
    //             totalmt += purinvline.Amount;
    //         until purinvline.Next() = 0;
    //     //   Message('%1..%2', TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group");
    //     with PurchHeader do begin
    //         WHTPostingSetup.Reset();
    //         WHTPostingSetup.SetRange("WHT Business Posting Group", TempPurchLineGlobal."WHT Business Posting Group");
    //         WHTPostingSetup.SetRange("WHT Product Posting Group", TempPurchLineGlobal."WHT Product Posting Group");
    //         if WHTPostingSetup.FindFirst() then begin
    //             //         Message('%1..%2', TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group");
    //             //       Message('hell');
    //             clear(vatat);
    //             Clear(vatwht);

    //             purchline.Reset();
    //             purchline.SetRange("Document No.", PurchHeader."No.");
    //             if purchline.FindSet() then
    //                 repeat
    //                     vatat += purchline."Amount Including VAT" - purchline."VAT Base Amount";//old one                                                                                   //      vatat += purchline."Prepmt. Amt. Incl. VAT" - purchline."Prepmt. VAT Base Amt.";//Prepay new one
    //                 until purchline.Next() = 0;

    //             // 236-200= 36
    //             //  Message('%1..%2', PurchInvHeader."No.", vatat);
    //             if (vatat <> 0) and (PurchInvHeader."No." <> '') then begin
    //                 vatwht := Round((vatat * 1) / 3, 0.01, '>');//1.2
    //                 vatwht := Round((vatwht * PurchHeader."Prepayment %") / 100, 0.01, '>');//old one prepay
    //                 if "Document Type" = "Document Type"::Order then
    //                     insertvatwht(PurchInvHeader, TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group", vatwht, vatat, 'VATWHT');
    //             end;

    //             if "Document Type" in ["Document Type"::Order, "Document Type"::Order] then begin
    //                 // Message('%1..%2', TotalInvAmount, WHTPostingSetup."WHT Minimum Invoice Amount");
    //                 if "Document Type" = "Document Type"::Order then begin
    //                     //  if totalmt >= WHTPostingSetup."WHT Minimum Invoice Amount" then begin
    //                     if (PurchInvHeader."No." <> '') then begin
    //                         Clear(vatwht);
    //                         PLRce.Reset();
    //                         PLRce.SetRange("Document No.", PurchHeader."No.");
    //                         PLRce.SetFilter("No.", '<>%1', '');
    //                         if PLRce.FindFirst() then
    //                             repeat
    //                                 totalmt1 += PLRce."Line Amount";//old one 
    //                                                                 // totalmt1 += PLRce."Prepmt. Line Amount";//prepay one 
    //                             until PLRce.Next() = 0;

    //                         vatwht := Round((totalmt1 * WHTPostingSetup."WHT %") / 100, 0.01, '>');//1.2
    //                         vatwht := Round((vatwht * PurchHeader."Prepayment %") / 100, 0.01, '>');//old one prepay
    //                         insertvatwht(PurchInvHeader, TempPurchLineGlobal."WHT Business Posting Group", TempPurchLineGlobal."WHT Product Posting Group", vatwht, totalmt1, 'WHTENTRY');
    //                         message('%1..AMT 4th  doc no..%2 ', totalmt1, TempPurchLineGlobal."Document No.");
    //                         //END;
    //                         //WHTManagement.InsertVendInvoiceWHT(PurchInvHeader);
    //                         //    Message('%1..%2..%3..%4', TempPurchLineGlobal."Line No.", PurchInvHeader."No.", totalmt1, vatwht);
    //                         //vatwht
    //                         WHTEntry.Reset();

    //                         WHTEntry.SetRange("Document Type", WHTEntry."Document Type"::Invoice);
    //                         WHTEntry.SetRange("Document No.", PurchInvHeader."No.");
    //                         WHTEntry.Setfilter("Transaction Type", '%1|%2', WHTEntry."Transaction Type"::"WHT entry", WHTEntry."Transaction Type"::"Vat-WHT");
    //                         if WHTEntry.Find('-') then
    //                             repeat
    //                                 //  chc += 1;

    //                                 WHTPostingSetup.Reset();
    //                                 WHTPostingSetup.SetRange("WHT Business Posting Group", WHTEntry."WHT Bus. Posting Group");
    //                                 WHTPostingSetup.SetRange("WHT Product Posting Group", WHTEntry."WHT Prod. Posting Group");
    //                                 if WHTPostingSetup.FindFirst() then;
    //                                 //     WHTPostingSetup.Get(WHTEntry."WHT Bus. Posting Group", WHTEntry."WHT Prod. Posting Group");
    //                                 if (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::Payment) and
    //                                    (WHTPostingSetup."Realized WHT Type" <> WHTPostingSetup."Realized WHT Type"::" ")
    //                                 then
    //                                     //          Message('%1', WHTEntry.Amount);
    //                                     if WHTEntry.Amount <> 0 then begin

    //                                         //          Message('hell');
    //                                         // PurchHeader."WHT Amount" := PurchHeader."WHT Avendormount" + WHTEntry.Amount;
    //                                         InsertGenJournalWHT(PurchHeader, PurchInvHeader, GenJnlLine, WHTPostingSetup.GetPrepaidWHTAccount, -WHTEntry.Amount);
    //                                         GenJnlPostLine.IncreaseWHTEntryNo;
    //                                         GenJnlPostLine1.RunWithCheck(GenJnlLine);
    //                                     end;
    //                             until WHTEntry.Next() = 0;

    //                         if WHTEntry.Find('+') then
    //                             if GLReg.FindLast() then begin
    //                                 GLReg."To WHT Entry No." := WHTEntry."Entry No.";
    //                                 GLReg.Modify();
    //                             end;
    //                     END;
    //                 END;
    //             end;

    //         end;
    //     end;

    //     // if (PurchHeader."WHT Amount" <> 0) then
    //     //   WHTManagement.PrintWHTSlips(GLReg, false);
    // end;

    //Prepay



}

