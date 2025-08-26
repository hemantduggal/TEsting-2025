pageextension 50048 PurchInvoiceSubformExt extends "Purch. Invoice Subform"
{
    layout
    {

        modify("Total VAT Amount")
        {
            Visible = hide;
            Editable = hide;
        }
        modify("VAT Prod. Posting Group")
        {
            Visible = hide;
            Editable = hide;
        }
        addafter("Total VAT Amount")
        {
            field(WHTAmount; WHTAmount)
            {
                Visible = hide;
                Editable = hide;
                Caption = 'WHT Amount';
                ApplicationArea = all;
            }

        }
        modify("Total Amount Incl. VAT")
        {
            Visible = hide;
            Editable = hide;
        }
        modify("Shortcut Dimension 1 Code")
        {
            Editable = Rec."Receipt No." = '';
        }
        modify("Shortcut Dimension 2 Code")
        {
            Editable = Rec."Receipt No." = '';
        }
        modify(ShortcutDimCode3)
        {
            Editable = Rec."Receipt No." = '';
        }
        modify(ShortcutDimCode4)
        {
            Editable = Rec."Receipt No." = '';
        }
        modify(ShortcutDimCode5)
        {
            Editable = Rec."Receipt No." = '';
        }
        modify(ShortcutDimCode6)
        {
            Editable = Rec."Receipt No." = '';
        }
        modify(ShortcutDimCode8)
        {
            Editable = Rec."Receipt No." = '';
        }
        modify(ShortcutDimCode7)
        {
            Editable = Rec."Receipt No." = '';
        }

        modify(Quantity)
        {
            trigger OnAfterValidate()
            begin
                if Rec.Quantity <> 0 then
                    Rec.checkbudget();
            end;
        }
        modify("Direct Unit Cost")
        {
            trigger OnAfterValidate()
            begin
                if Rec.Quantity <> 0 then
                    Rec.checkbudget();
            end;
        }
        modify("Line Amount")
        {
            trigger OnAfterValidate()
            begin
                if Rec.Quantity <> 0 then
                    Rec.checkbudget();
            end;
        }
        modify("No.")
        {

            trigger OnAfterValidate()
            var
                head: Record "Purchase Header";
                glacc: Record "G/L Account";
            begin
                head.reset();
                head.SetRange("No.", Rec."Document No.");
                if head.FindFirst() then;
                if head.Direct = true then begin
                    Rec.TestField(Type, Rec.Type::"G/L Account");
                    glacc.get(Rec."No.");
                    glacc.TestField("Direct Invoice", true);
                end;
                glsetup.get();

            end;
        }
        addbefore("Qty. to Assign")
        {
            field("Amount Inc VAT"; Rec."Amount Inc VAT")
            {
                Visible = hide;
            }
        }
        addafter("Line No.")
        {
            field("Shortcut dimension 9"; Rec."Shortcut dimension 9")
            {
                ApplicationArea = all;
                Caption = 'Audit Entity';
                Editable = Rec."Receipt No." = '';
            }
            field("Shortcut dimension 10"; Rec."Shortcut dimension 10")
            {
                ApplicationArea = all;
                Caption = 'Audit Type';
                Editable = Rec."Receipt No." = '';
            }
            field("WHT Business Posting Group"; Rec."WHT Business Posting Group")
            {
                ApplicationArea = all;
                Visible = hide;
                Editable = hide;
            }
            field("WHT Product Posting Group"; Rec."WHT Product Posting Group")
            {
                ApplicationArea = all;
                Visible = false;
                Editable = hide;
            }
            field("WHT Absorb Base"; Rec."WHT Absorb Base")
            {
                ApplicationArea = all;
                Visible = false;
                Editable = hide;
            }
            field("Available Amount"; Rec."Available Amount")
            {
                Caption = 'Funds Available';
                ApplicationArea = all;
                Editable = false;
            }
        }
        addafter("Line Amount")
        {
            field("WHT Amount"; Rec."WHT Amount")
            {
                ApplicationArea = all;
                Editable = false;
                Visible = hide;
            }
            field("Amount Incl. WHT"; Rec."Amount Incl. WHT")
            {
                ApplicationArea = all;
                Editable = false;
                Visible = hide;
            }
        }
        // modify("Total VAT Amount")
        // {
        //     Visible = hide;
        // }

    }
    actions

    {
        // modify(GetReceiptLines)
        // {
        //     trigger OnAfterAction()
        //     var
        //         myInt: Integer;
        //     begin
        //         rec."Subject of Procurement" := 
        //     end;
        // }
    }



    procedure new(v: Boolean)
    begin
        hide := v;
    end;

    procedure new2(v: Boolean)
    begin
        edit := v;
    end;

    trigger OnAfterGetRecord()
    var
        purhead: Record "Purchase Header";
        Dim: Record Dimension;
        Dim2: Record Dimension;
    begin


        rec.SD9 := glsetup."Shortcut Dimension 9";
        rec.SD10 := glsetup."Shortcut Dimension 10";
        // rec.Modify();
        // purhead.SetRange("No.", Rec."Document No.");
        // if purhead.FindFirst() then
        //     if purhead."Vendor Type" = purhead."Vendor Type"::Staff then
        //         hide := false
        //     else
        //         hide := true;
        // glsetup.get();
        // if dim.get(glsetup."Shortcut Dimension 9") then begin
        //     rec.SD9 := dim.Name;
        //     rec."Shortcut dimension 9" := glsetup."Shortcut Dimension 9";
        // end;
        // if dim2.get(glsetup."Shortcut Dimension 9") then begin
        //     rec.SD10 := dim2.Name;
        //     // rec.SD10 := glsetup."Shortcut Dimension 10";

        //     rec."Shortcut dimension 10" := glsetup."Shortcut Dimension 10";
        // end;
        if rec.Modify() then;
        if edit = false then
            CurrPage.Editable := false;


        // rec.Modify();
        CalculateWHT();
        // Rec.updatepostingacc;
    end;

    trigger OnOpenPage()
    begin
        glsetup.get();
    end;

    trigger OnAfterGetCurrRecord()
    var
        dim: record Dimension;
        dim2: record Dimension;
    begin
        // glsetup.get();

        rec.SD9 := glsetup."Shortcut Dimension 9";
        rec.SD10 := glsetup."Shortcut Dimension 10";
        rec.Modify();
        // rec.Modify();
        CalculateWHT();
        // Rec.updatepostingacc;
    end;

    procedure isDirect(var Pline: Record "Purchase Line"; var isDirect: boolean)
    var
        head: Record "Purchase Header";
    begin
        head.Reset();
        head.SetRange("No.", Pline."Document No.");
        if head.FindFirst() then
            isDirect := head.Direct;
    end;

    procedure CalculateWHT()
    var
        purchline: Record "Purchase Line";
    begin
        Clear(WHTAmount);
        purchline.Reset();
        purchline.SetRange("Document Type", Rec."Document Type");
        purchline.SetRange("Document No.", Rec."Document No.");
        if purchline.FindFirst() then
            purchline.CalcSums("WHT Amount");
        WHTAmount := purchline."WHT Amount";
        DocumentTotals.RefreshPurchaseLine(Rec);
    end;

    procedure rfrsh(DocNo: code[20])
    var
        myInt: Integer;
        line: Record "Purchase Line";
        Head: Record "Purchase Header";
    begin
        Head.reset();
        Head.SetRange("No.", DocNo);
        if Head.FindFirst() then begin
            Head."Dimension Set ID" := Rec."Dimension Set ID";
            Head.Modify(true);
        end;
    end;

    trigger OnDeleteRecord(): Boolean
    var

    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Invoice", '%1', UserSetup."Access Purchase Invoice"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to delete Purchase Invoice');
        CalculateWHT();
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        head: Record "Purchase Header";
    begin
        glsetup.Get();


        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Invoice", '%1', UserSetup."Access Purchase Invoice"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to insert Purchase Invoice');
        CalculateWHT();
        head.Reset();
        head.SetRange("No.", Rec."Document No.");
        if head.FindFirst() then begin
            If (head."Vendor Type" <> head."Vendor Type"::Staff) then
                if head.Direct = false then
                    if head.Cash = false then
                        Error('No Manual Entry Allowed');
        end;

        rfrsh(Rec."Document No.");

    end;

    trigger OnModifyRecord(): Boolean
    var
        head: Record "Purchase Header";
        PurHea: Record "Purchase Header";
    begin
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Invoice", '%1', UserSetup."Access Purchase Invoice"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to modify Purchase Invoice');
        CalculateWHT();
        head.Reset();
        head.SetRange("Document Type", Rec."Document Type");
        head.SetRange("No.", Rec."Document No.");
        if head.FindFirst() then begin
            head."Dimension Set ID" := Rec."Dimension Set ID";
            head."Preview 1" := false;

            head."Preview FA" := false;
            head.Modify();
        end;

        rfrsh(Rec."Document No.");
    end;

    procedure updatefilter()
    begin
        Rec.SetRange(Type, rec.Type::"G/L Account");
    end;

    procedure openvalidation()
    var
        dimval: record "Dimension Value";
        genledset: Record "General Ledger Setup";
    begin
        if genledset.get() then;
        dim9 := genledset."Shortcut Dimension 9";
        dim10 := genledset."Shortcut Dimension 10";
    end;

    var
        hide, edit : Boolean;
        myInt: Integer;
        UserSetup: Record 91;
        glsetup: Record "General Ledger Setup";
        dim9, dim10 : text[50];
        WHTAmount: Decimal;


    trigger OnNewRecord(BelowxRec: Boolean)
    begin

        CalculateWHT();
    end;
}