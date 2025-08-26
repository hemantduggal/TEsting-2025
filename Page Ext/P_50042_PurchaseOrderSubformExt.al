pageextension 50042 PurchaseOrderSubformExt extends "Purchase Order Subform"
{
    layout
    {
        addafter("No.")
        {
            field("Project No"; Rec."Project No")
            {
                ApplicationArea = all;

            }
            field("Task No"; Rec."Task No")
            {
                ApplicationArea = all;
            }
        }
        addafter("Total VAT Amount")
        {
            field(WHTAmount; WHTAmount)
            {
                Caption = 'WHT Amount';
                ApplicationArea = all;
                Editable = false;
            }
            field(AmtExclWHT; AmtExclWHT)
            {
                Caption = 'Amount Excl. WHT';
                ApplicationArea = all;
                Editable = false;
            }


        }
        modify("Direct Unit Cost")
        {
            trigger OnAfterValidate()
            begin
                if Rec.Quantity <> 0 then
                    Rec.checkbudget();
                CurrPage.SaveRecord();
                CurrPage.Update(false);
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
        addafter("Line Amount")
        {
            field("WHT Amount"; Rec."WHT Amount")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Amount Incl. WHT"; Rec."Amount Incl. WHT")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Available Amount"; Rec."Available Amount")
            {
                Caption = 'Funds Available';
                ApplicationArea = all;
                Editable = false;
            }
            field("Amount Including VAT"; Rec."Amount Including VAT")
            {
                ApplicationArea = all;
                Editable = false;
                trigger OnValidate()
                begin

                    Rec.checkbudget();
                end;
            }


        }


        addafter(Quantity)
        {
            field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
            {
                ApplicationArea = all;
            }
            // field("Project No"; Rec."Project No")
            // {
            //     ApplicationArea = all;

            // }
            // field("Task No"; Rec."Task No")
            // {
            //     ApplicationArea = all;
            // }
        }
        modify("Qty. to Invoice")
        {
            Visible = false;
        }
        modify("Quantity Invoiced")
        {
            Visible = false;
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            begin
                if Rec.Type = rec.Type::"Fixed Asset" then begin
                    Rec.validate(Quantity, 1);
                    Rec.Modify();
                end;
            end;
        }
        modify("Location Code")
        {
            ShowMandatory = true;
        }
        modify(Quantity)
        {
            trigger OnAfterValidate()
            begin
                if Rec.Quantity <> 0 then
                    Rec.checkbudget();
            end;
        }
        addbefore("Qty. to Receive")
        {
            field("Amount Inc VAT"; Rec."Amount Inc VAT")
            {
                ApplicationArea = all;
            }
        }
        addafter("Line No.")
        {
            field("Shortcut dimension 9"; Rec."Shortcut dimension 9")
            {
                ApplicationArea = all;
                Caption = 'Audit Entity';
            }
            field("Shortcut dimension 10"; Rec."Shortcut dimension 10")
            {
                ApplicationArea = all;
                Caption = 'Audit Type';
            }
            field("WHT Business Posting Group"; rec."WHT Business Posting Group")
            {
                Applicationarea = All;

            }
            field("WHT Product Posting Group"; rec."WHT Product Posting Group")
            {
                Applicationarea = All;
                Visible = false;
            }
            field("WHT Absorb Base"; rec."WHT Absorb Base")
            {
                // Applicationarea = All;
                Visible = false;
            }
        }
        modify("Bin Code")
        {
            Visible = false;
        }
        modify("Reserved Quantity")
        {
            Visible = false;
        }
        modify("Qty. to Assign")
        {
            Visible = false;
        }
        modify("Qty. Assigned")
        {
            Visible = false;
        }
        modify("Over-Receipt Code")
        {
            Visible = false;
        }
        modify("Over-Receipt Quantity")
        {
            Visible = false;
        }
    }
    trigger OnAfterGetRecord()
    begin
        rec.SD9 := glsetup."Shortcut Dimension 9";
        rec.SD10 := glsetup."Shortcut Dimension 10";
        rec.Modify();
        CalculateWHT();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        rec.SD9 := glsetup."Shortcut Dimension 9";
        rec.SD10 := glsetup."Shortcut Dimension 10";
        rec.Modify();
        CalculateWHT();
    end;

    trigger OnOpenPage()
    var
        ph: Record "Purchase Header";
    begin
        glsetup.get();
        ph.Reset();
        ph.SetRange("No.", Rec."Document No.");
        if ph.FindFirst() then
            if ph.Status = ph.Status::"Pending Approval" then
                CurrPage.Editable := false
            else
                CurrPage.Editable := True;
    end;

    trigger OnDeleteRecord(): Boolean
    var

    begin
        //PRU_DD 1.10
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to delete Purchase Order');
        CalculateWHT();
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        //PRU_DD 1.10
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to insert Purchase Order');
        CalculateWHT();
    end;

    trigger OnModifyRecord(): Boolean
    var
        head: Record "Purchase Header";
    begin
        //PRU_DD 1.10
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETFILTER(UserSetup."Access Purchase Order", '%1', UserSetup."Access Purchase Order"::View);
        IF UserSetup.FINDFIRST THEN
            ERROR('You do not have permission to modify Purchase Order');
        rec.SDevent();
        CalculateWHT();
        head.Reset();
        head.SetRange("Document Type", Rec."Document Type");
        head.SetRange("No.", Rec."Document No.");
        if head.FindFirst() then begin
            head."Dimension Set ID" := Rec."Dimension Set ID";
            head.Modify();
        end;
    end;

    procedure CalculateWHT()
    var
        purchline: Record "Purchase Line";
    begin
        Clear(WHTAmount);
        Clear(AmtExclWHT);
        purchline.Reset();
        purchline.SetRange("Document Type", Rec."Document Type");
        purchline.SetRange("Document No.", Rec."Document No.");
        if purchline.FindFirst() then begin
            purchline.CalcSums("WHT Amount");
            purchline.CalcSums("Amount Incl. WHT");
        end;
        WHTAmount := purchline."WHT Amount";
        AmtExclWHT := purchline."Amount Incl. WHT" - purchline."WHT Amount";
    end;


    var
        myInt: Integer;
        UserSetup: Record 91;
        edita: Boolean;
        glsetup: Record "General Ledger Setup";
        WHTAmount: Decimal;
        AmtExclWHT: Decimal;
}