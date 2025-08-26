pageextension 50040 PurchaseOrderExt extends "Purchase Order"
{
    // DeleteAllowed = false;
    layout
    {
        moveafter(Status; "Location Code")
        // modify("Vendor Invoice No.")
        // {
        //     Visible = false;
        // }
        modify(PurchLines)
        {
            Enabled = rec.Status = Rec.Status::Open;
        }
        addafter("Buy-from Vendor Name")
        {
            field("SystemCreatedAt"; Rec.SystemCreatedAt)
            {
                ApplicationArea = all;
            }


        }


        modify("Buy-from Vendor No.")
        {
            Editable = edi;
            // LookupPageId = "Approved Vendor";
            trigger OnAfterValidate()
            var
                loc: Record Location;
                sn: page "General Posting Setup";
                recv: record vendor;
            begin
                if recv.get(rec."Buy-from Vendor No.") then begin
                    if recv."Currency Code" <> 'UGX' then
                        Error('Vendor can not be selected as its currency is not UGX');//h.d batch 1
                    loc.SetRange("Store location", true);
                    if loc.FindFirst() then begin
                        rec.Validate("Location Code", loc.Code);
                        rec.Modify();
                    end;
                end;
            end;

            trigger OnAfterAfterLookup(Selected: RecordRef)
            var
                recv: record vendor;
            begin
                if recv.get(rec."Buy-from Vendor No.") then begin
                    if recv."Currency Code" <> 'UGX' then
                        Error('Vendor can not be selected as its currency is not UGX');//h.d batch 1
                end;
            end;
        }
        modify("Buy-from Vendor Name")
        {
            Editable = edi;
            trigger OnAfterAfterLookup(Selected: RecordRef)
            var
                loc: Record Location;
                recv: record vendor;
            begin
                if recv.get(rec."Buy-from Vendor No.") then begin
                    if recv."Currency Code" <> 'UGX' then
                        Error('Vendor can not be selected as its currency is not UGX');//h.d batch 1
                    loc.Reset();
                    loc.SetRange("Store location", true);
                    if loc.FindFirst() then begin
                        Rec."Location Code" := loc.Code;
                        Rec.Modify();
                    end;
                end;
            end;

            trigger OnAfterValidate()
            var
                recv: record vendor;
            begin
                if recv.get(rec."Buy-from Vendor No.") then begin
                    if recv."Currency Code" <> 'UGX' then
                        Error('Vendor can not be selected as its currency is not UGX');//h.d batch 1
                end;
            end;
        }
        modify("Currency Code")
        {
            Editable = false;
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
        modify("Posting Date")
        {
            Editable = edi;
            trigger OnAfterValidate()
            begin
                if not curdate(Rec."Posting Date") then
                    Error('Posting Date Not Within Current Financial Year');
            end;
        }
        modify("Document Date")
        {
            Editable = edi;
            trigger OnAfterValidate()
            begin
                if not curdate(Rec."Document Date") then
                    Error('Posting Date Not Within Current Financial Year');
            end;
        }
        modify("Due Date")
        {
            Editable = edi;
        }
        modify("Vendor Invoice No.")
        {
            Editable = edi;
            // Visible = false;
        }
        modify("Purchaser Code")
        {
            Editable = edi;
        }
        modify("Order Date")
        {
            Editable = edi;
            trigger OnAfterValidate()
            begin
                if not curdate(Rec."Order Date") then
                    Error('Posting Date Not Within Current Financial Year');
            end;
        }
        modify("Vendor Order No.")
        {
            Visible = false;
        }
        modify("Vendor Shipment No.")
        {
            Visible = false;
        }
        addafter(Status)
        {
            field("Sender ID"; Rec."Sender ID")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Purchase Type"; Rec."Purchase Type")
            {
                ShowMandatory = true;
                Editable = edi;
                ApplicationArea = all;
            }
            field("Receiving No."; Rec."Receiving No.")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("Requisition Slip No."; Rec."Requisition Slip No.")
            {
                LookupPageId = 50048;
                Editable = edi;
                ApplicationArea = all;
            }
            field("Reference No."; Rec."Reference No.")
            {
                Editable = edi;
                ApplicationArea = all;
            }
            field("Reason Code"; Rec."Reason Code")
            {
                Editable = edi;
                ApplicationArea = all;
            }
            field("Short Close"; Rec."Short Close")
            {
                Editable = edi;
                ApplicationArea = all;
            }
            field("Subject of Procurement"; Rec."Subject of Procurement")
            {
                Editable = edi;
                ApplicationArea = all;
            }
            field("Vendor Type"; Rec."Vendor Type")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("WHT Business Posting Group"; rec."WHT Business Posting Group")
            {
                Editable = edi;
                ShowMandatory = true;
                Applicationarea = All;
                Visible = false;
            }
            field("approver's comment"; Rec."approver's comment")
            {
                ApplicationArea = all;
                Editable = editabl;
            }
        }
        modify("Shipment Method Code")
        {
            Visible = false;
        }
        modify("Creditor No.")
        {
            Visible = false;
        }
        modify("On Hold")
        {
            Visible = false;
        }
        modify("Inbound Whse. Handling Time")
        {
            Visible = false;
        }
        addafter("Invoice Details")
        {
            group("Terms and Conditions")
            {
                Caption = 'Purchase Terms & Conditions (OAG)';
                field("Details T&C (Attach)"; Rec."Details T&C (Attach)")
                {
                    Editable = edi;
                    ApplicationArea = all;
                }
                field("General T&C"; Rec."General T&C")
                {
                    Editable = edi;
                    ApplicationArea = all;
                }
                field("Special T&C "; Rec."Special T&C ")
                {
                    Editable = edi;
                    ApplicationArea = all;
                }
            }
        }
        addafter("Terms and Conditions")
        {
            group("Visual Inspection Details")
            {
                Caption = 'Goods, & Services Validation Comments';
                field(StoreApprover; Rec.StoreApprover)
                {
                    Editable = Rec.Status = Rec.Status::Open;
                    ShowMandatory = true;
                    ApplicationArea = all;
                    Caption = 'Inventory Officer';
                    trigger OnValidate()
                    var
                        line: Record "Purchase Line";
                        i: Integer;
                    begin
                        i := 0;
                        line.reset();
                        line.SetRange("Document No.", Rec."No.");
                        if line.FindSet() then
                            repeat
                                if (line.Type = line.Type::"Fixed Asset") or (line.Type = line.Type::Item) then
                                    i += 1;
                            until line.Next() = 0;
                        if i = 0 then
                            Error('It is not required as there are no Fixed Asset or Item Selected.');
                    end;
                }
                field("Store Admin Comment"; Rec."Store Admin Comment")
                {
                    Editable = edi;
                    ApplicationArea = all;
                    Caption = 'Inventory Officer Comment';
                    trigger OnValidate()
                    var
                        line: Record "Purchase Line";
                        i: Integer;
                    begin
                        Rec.TestField(StoreApprover, UserId);
                        i := 0;
                        line.reset();
                        line.SetRange("Document No.", Rec."No.");
                        if line.FindSet() then
                            repeat
                                if (line.Type = line.Type::"Fixed Asset") or (line.Type = line.Type::Item) then
                                    i += 1;
                            until line.Next() = 0;
                        if i = 0 then
                            Error('It is not required as there are no Fixed Asset or Item Selected.');
                    end;
                }
                field("Store_Visual Date"; Rec."Store_Visual Date")
                {
                    Caption = 'Inventory Officer Visual Date';
                    Editable = edi;
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        line: Record "Purchase Line";
                        i: Integer;
                    begin
                        i := 0;
                        line.reset();
                        line.SetRange("Document No.", Rec."No.");
                        if line.FindSet() then
                            repeat
                                if (line.Type = line.Type::"Fixed Asset") or (line.Type = line.Type::Item) then
                                    i += 1;
                            until line.Next() = 0;
                        if i = 0 then
                            Error('It is not required as there are no Fixed Asset or Item Selected.');
                    end;
                }
                field(Store_Accepted; Rec.Store_Accepted)
                {
                    Caption = 'Inventory Officer Accept';
                    Editable = edi;
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        line: Record "Purchase Line";
                        i: Integer;
                    begin
                        if Rec.Status <> Rec.Status::Released then
                            Error('Status ,ust be relased');
                        Rec.TestField(StoreApprover, UserId);
                        i := 0;
                        line.reset();
                        line.SetRange("Document No.", Rec."No.");
                        if line.FindSet() then
                            repeat
                                if (line.Type = line.Type::"Fixed Asset") or (line.Type = line.Type::Item) then
                                    i += 1;
                            until line.Next() = 0;
                        if i = 0 then
                            Error('It is not required as there are no Fixed Asset or Item Selected.');
                    end;
                }
                field(Store_Rejected; Rec.Store_Rejected)
                {
                    Caption = 'Inventory Officer Reject';
                    Editable = edi;
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        line: Record "Purchase Line";
                        i: Integer;
                    begin
                        Rec.TestField(StoreApprover, UserId);
                        i := 0;
                        line.reset();
                        line.SetRange("Document No.", Rec."No.");
                        if line.FindSet() then
                            repeat
                                if (line.Type = line.Type::"Fixed Asset") or (line.Type = line.Type::Item) then
                                    i += 1;
                            until line.Next() = 0;
                        if i = 0 then
                            Error('It is not required as there are no Fixed Asset or Item Selected.');
                    end;
                }
                field("Store_File Attachment Link"; Rec."Store_File Attachment Link")
                {
                    Caption = 'Inventory File Attachment Link';
                    Editable = edi;
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        line: Record "Purchase Line";
                        i: Integer;
                    begin
                        Rec.TestField(StoreApprover, UserId);
                        i := 0;
                        line.reset();
                        line.SetRange("Document No.", Rec."No.");
                        if line.FindSet() then
                            repeat
                                if (line.Type = line.Type::"Fixed Asset") or (line.Type = line.Type::Item) then
                                    i += 1;
                            until line.Next() = 0;
                        if i = 0 then
                            Error('It is not required as there are no Fixed Asset or Item Selected.');
                    end;
                }
                field(ContractorApprover; Rec.ContractorApprover)
                {
                    Caption = 'Contract Manager';
                    Editable = Rec.Status = Rec.Status::Open;
                    ShowMandatory = true;
                    ApplicationArea = all;
                }
                field("Contract Admin Comment"; Rec."Contract Admin Comment")
                {
                    Caption = 'Contract Managers Comment';
                    Editable = edi;
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        if rec.ContractorApprover <> UserId then
                            Error('Only selected contractor user can update this value');
                    end;
                }
                field("Contract_Visual Date"; Rec."Contract_Visual Date")
                {
                    Caption = 'Contract Manager Visual Date';
                    Editable = edi;
                    ApplicationArea = all;
                }
                field(Contract_Accepted; Rec.Contract_Accepted)
                {
                    Caption = 'Contract Manager Accept';
                    Editable = edi;
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin

                        if rec.ContractorApprover <> UserId then
                            Error('Only selected contractor user can update this value');
                        if Rec.Status <> Rec.Status::Released then
                            Error('Status must be released');
                    end;
                }
                field(Contract_Rejected; Rec.Contract_Rejected)
                {
                    Caption = 'Contract Manager Reject';
                    Editable = edi;
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        if rec.ContractorApprover <> UserId then
                            Error('Only selected contractor user can update this value');
                    end;
                }
                field("Contract_File Attachment Link"; Rec."Contract_File Attachment Link")
                {
                    Caption = 'Contract File Attachment Link';
                    Editable = edi;
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        if rec.ContractorApprover <> UserId then
                            Error('Only selected contractor user can update this value');
                    end;
                }
                // field(InternalApprover; Rec.InternalApprover)
                // {
                //     Caption = 'Internal Audit';
                //     Editable = edi;
                //     ShowMandatory = true;
                //     ApplicationArea = all;
                // }
                // field("Internal Admin Comment"; Rec."Internal Admin Comment")
                // {
                //     Caption = 'Internal Audit Comment';
                //     Editable = edi;
                //     ApplicationArea = all;
                //     trigger OnValidate()
                //     begin
                //         if rec.InternalApprover <> UserId then
                //             Error('Only selected internal auit user can update this value');
                //     end;
                // }
                // field("Internal_Visual Date"; Rec."Internal_Visual Date")
                // {
                //     Caption = 'Internal Audit Date';
                //     Editable = edi;
                //     ApplicationArea = all;
                // }
                // field(Internal_Accepted; Rec.Internal_Accepted)
                // {
                //     Caption = 'Internal Audit Accept';
                //     Editable = edi;
                //     ApplicationArea = all;
                //     trigger OnValidate()
                //     begin
                //         if rec.InternalApprover <> UserId then
                //             Error('Only selected internal auit user can update this value');
                //     end;
                // }
                // field(Internal_Rejected; Rec.Internal_Rejected)
                // {
                //     Caption = 'Internal Audit Reject';
                //     Editable = edi;
                //     ApplicationArea = all;
                //     trigger OnValidate()
                //     begin
                //         if rec.InternalApprover <> UserId then
                //             Error('Only selected internal auit user can update this value');
                //     end;
                // }
                // field("Internal_File Attachment Link"; Rec."Internal_File Attachment Link")
                // {
                //     Caption = 'Internal File Attachment Link';
                //     Editable = edi;
                //     ApplicationArea = all;
                //     trigger OnValidate()
                //     begin
                //         if rec.InternalApprover <> UserId then
                //             Error('Only selected internal auit user can update this value');
                //     end;
                // }
            }
        }
        addbefore("VAT Bus. Posting Group")
        {
            field("VAT Registration No."; Rec."VAT Registration No.")
            {
                Editable = edi;
                Caption = 'TIN';
                ApplicationArea = all;
            }
        }
        modify("Location Code")
        {
            ShowMandatory = true;
        }
    }
    actions
    {
        addafter(Invoices)
        {
            action("Posted Purchase Invoices")//Prepay
            {
                ApplicationArea = All;
                Caption = 'Posted Purchase Invoices';
                Image = PostedPurchaseInvoice;
                Promoted = true;
                PromotedCategory = Category11;
                PromotedIsBig = true;
                ToolTip = 'View all posted purchase invoices associated with this order';

                trigger OnAction()
                var
                    PurchaseInvoiceFetcher: Codeunit "Purchase Invoice Handler";
                begin
                    PurchaseInvoiceFetcher.ShowPostedPurchaseInvoices(Rec);
                end;
            }
            action(prepinvoice)
            {
                Caption = 'Prepmnt. Invoices';
                Image = PrepaymentInvoice;
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Category11;//Prepay
                PromotedIsBig = true;
                trigger OnAction()
                var
                    purchinv: Record "Purch. Inv. Header";

                begin
                    purchinv.Reset();
                    purchinv.SetFilter("Prepayment Order No.", Rec."No.");
                    if purchinv.FindFirst() then
                        page.run(50117, purchinv);
                    purchinv.Reset();
                    purchinv.SetFilter("Prepayment Order No.", Rec."No.");
                    if not purchinv.FindFirst() then
                        Message('There are no Prepaymnet invoice for this document');

                end;
            }
        }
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
                        line.TestField("Gen. Prod. Posting Group");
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
        addlast(processing)
        {
            group(ShortClose)
            {
                action("$Short Close")
                {
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;
                    Caption = 'Short Close';
                    Image = Close;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        rech: Record "Requisition Header";
                    begin
                        Rec."Short Close" := true;
                        rec.Modify();

                    end;
                }
            }
        }
        addafter(Preview)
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

        modify(Post)
        {
            trigger OnBeforeAction()
            var
                line: Record "Purchase Line";
            begin
                rec.TestField("Location Code");
                rec.TestField("Document Date");
                rec.TestField("Purchase Type");
                rec.TestField("Currency Code");
                UserSetup.RESET;
                UserSetup.SETRANGE("User ID", USERID);
                UserSetup.SETFILTER(UserSetup."Access Purchase Order", '<>%1', UserSetup."Access Purchase Order"::Post);
                IF UserSetup.FINDFIRST THEN
                    ERROR('You do not have permission to post Purchase Order');
                //Prepay
                if rec.Status <> rec.status::Released then
                    error('Status must be released first');
                if rec.Status = rec.Status::Released then begin
                    line.reset();
                    line.SetRange("Document No.", Rec."No.");
                    if line.FindSet() then
                        repeat
                            if line.Type = line.Type::Item then begin
                                if rec.Store_Accepted = false then
                                    Error('Inventory officer must accept this document');
                                rec.TestField(StoreApprover);
                            end;
                            line.TestField("Shortcut Dimension 1 Code");
                            line.TestField("Shortcut Dimension 2 Code");
                        // line.TestField();
                        until line.Next() = 0;
                    rec.TestField(ContractorApprover);
                    // rec.TestField(InternalApprover);
                    if rec.Contract_Accepted = false then
                        Error('Contract Manager must accept this document');


                end;

                line.reset();
                line.SetRange("Document No.", Rec."No.");
                if line.FindSet() then
                    repeat
                        if line.Type = line.Type::Item then begin
                            if rec.Store_Accepted = false then
                                Error('Inventory officer must accept this document');
                            rec.TestField(StoreApprover);
                        end;
                        line.TestField("Shortcut Dimension 1 Code");
                        line.TestField("Shortcut Dimension 2 Code");
                    // line.TestField();
                    until line.Next() = 0;
                rec.TestField(ContractorApprover);
                // rec.TestField(InternalApprover);
                if rec.Contract_Accepted = false then
                    Error('Contract Manager must accept this document');
                // if rec.Internal_Accepted = false then
                //     Error('Internal Audit must accept this document');

            end;

            trigger OnAfterAction()
            begin

            end;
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

    trigger OnDeleteRecord(): Boolean
    begin
        ERROR('You can not delete the Puchase Order');
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You can not delete the Puchase Order');

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::Post);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to open Purchase Order');
        //ERROR('You do not have Permission to Delete Purchase Quote');
        //PRU_DD 1.10
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //  ERROR('You do not have Permission to Change Purchase Quote Details');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);
        //    ERROR('You do not have Permission to Change Purchase Quote Details');
        //PRU_DD 1.10
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);


        //   ERROR('You do not have Permission to add new Purchase Quote Details');
        //PRU_DD 1.10
    end;

    trigger OnAfterGetRecord()
    var
        PurchaseInvoiceFetcher: Codeunit "Purchase Invoice Handler";
        purchinv: record "Purch. Inv. Header";
        wht: record "WHT Entry";
        c: integer;
        c1: integer;
    begin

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
            wht.SetFilter(Amount, '<>%1', 0);
            wht.SetRange(Closed, true);
            if wht.findset then begin
                repeat
                    c1 := wht.Count;
                until wht.Next() = 0;

            end;

            if c = c1 then begin
                rec.Status := rec.Status::Released;//Prepay
                // rec.Modify();
            END;
            // rec.modify;

        end;

        PurchaseInvoiceFetcher.UpdateOrderNoOnPostedInvoice(Rec);
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            CurrPage.EDITABLE(FALSE);

        if Rec.Status = Rec.Status::"Pending Approval" then
            edi := false
        else
            edi := true;


    end;


    trigger OnOpenPage()


    var
        genjnlpostline: codeunit "Gen. Jnl.-Post Line";
        reqtoapp: Record "Approval Entry";
        purchinv: record "Purch. Inv. Header";
        wht: record "WHT Entry";
        c: integer;
        c1: integer;
        c2: integer;
        c3: Integer;
    begin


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
        // rec.modify;

        if Rec.Status = Rec.Status::"Pending Approval" then
            edi := false
        else
            edi := true;

        reqtoapp.SetRange("Document No.", Rec."No.");
        if reqtoapp.FindFirst() then begin
            if reqtoapp."Approver ID" = UserId then
                editabl := true
            else
                editabl := false;
        end;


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
        storedi: Boolean;
        edi: Boolean;
        editabl: Boolean;
        myInt: Integer;
        TextPartial: Label 'Document Short Closed, If require create new order for remaining Qty.  ';
        UserSetup: Record 91;
        PLQty: Decimal;
        RPurchLine: Record 39;
        RecLocation: Record 14;
        TotalRemainingQty: Decimal;
        TotalRemainingQty1: Decimal;
        ILE: Record 32;
        GeneralLedgerSetup: Record 98;
        GSTLocRegNo: Boolean;
        IsRateChangeEnabled: Boolean;
        ReferenceInvoiceNoErr: Label 'You cannot select Non GST document to GST Docment.';
        ReferenceNoErr: Label 'Reference Invoice No is  required where Invoice Type is Debit Note and Supplementary.';
        PurchaseHeader: Record 38;
        PostingDate: Date;
        CheckApprovalEntry: Record 454;
        DeleteApprovalEntry: Record 454;
        BrokerageEdit: Boolean;
        Location: Record 14;
        c: Codeunit 444;
        store: Boolean;
}