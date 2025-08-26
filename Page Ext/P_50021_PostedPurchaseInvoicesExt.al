pageextension 50021 PostedPurchaseInvoicesExt extends "Posted Purchase Invoices"
{
    // DeleteAllowed= false;

    layout
    {
        addafter("No.")
        {
            field("Subject of Procurement"; Rec."Subject of Procurement")
            {
                ApplicationArea = all;
                Caption = 'Document Narration';
                Editable = false;
            }

            field("GRN NO"; Rec."GRN NO")
            {
                ApplicationArea = all;
                Editable = false;
                visible = hide = true;
            }
            field("PO NO"; Rec."PO NO")
            {
                ApplicationArea = all;
                Editable = false;
                visible = hide = true;
            }

        }
    }
    trigger OnAfterGetRecord()
    begin
        rec."Order No." := rec."PO NO";
        rec.Modify();
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        ERROR('You can not delete the  Order');
    end;

    trigger OnOpenPage()
    begin
        if Rec."Vendor Type" = rec."Vendor Type"::Staff then begin
            // captiontext := 'Staff Invoice';
            hide := false;
            ventype := 'Staff';
            edit := true;
        end
        else begin
            edit := false;
            hide := true;
            // captiontext := 'Purchase Invoice';
        end;

        if Rec.Direct = true then begin
            direct := true;
            edit := true;
            hide := false;
            // captiontext := 'Direct Invoice';
        end
        else
            direct := false;
        rec.SetRange("No. Series", 'P-INV+');//uncommnet after pravriti suggest what
        // Rec.SetFilter("Vendor Type", '<>%1', Rec."Vendor Type"::Staff);
    end;


    /*   trigger OnOpenPage()
   begin

          //<<PRU_RC
          UserSetup.GET(USERID);
          //FILTERGROUP(2);
          Rec.SETFILTER("Shortcut Dimension 1 Code", UserSetup."Global Dimension 1 Code");
          Rec.SETFILTER("Shortcut Dimension 1 Code", UserSetup."Global Dimension 1 Code");
          Rec.SETFILTER("Shortcut Dimension 2 Code", UserSetup."Global Dimension 2 Code");
          //// IF NOT UserSetup."HO Users" THEN
          //// Rec.SETFILTER("Shortcut Dimension 3 Code", UserSetup."Shortcut Dimension 3 Code");
          //FILTERGROUP(0);
      end;
  */
    var
        UserSetup: Record 91;
        // captiontext: Text;
        ventype: text;
        direct, edit, hide : Boolean;
}