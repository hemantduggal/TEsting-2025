pageextension 50004 GeneralLedgerEntriesExt extends "General Ledger Entries"
{
    layout
    {
        addbefore(Description)
        {
            field("EFT/Document No."; Rec."EFT/Document No.")
            {
                ApplicationArea = all;
            }
        }
        addfirst(factboxes)
        {
            part("Attached Documents Reversal"; "Document Attachment Factbox")
            {
                ApplicationArea = all;
                Caption = 'Reversal Attachment';
                SubPageLink = "Table ID" = const(17), "No." = field("Document No.");
            }
        }
    }
    actions
    {
        addfirst(processing)
        {
            action(EFTPaymentVoucher)
            {
                Caption = 'EFT Payment Voucher Report';
                Image = Report;
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    ph: Record "G/L Entry";
                begin
                    ph.Reset();
                    ph.SetRange("Document No.", Rec."Document No.");
                    if ph.FindFirst() then
                        Report.Run(50049, true, false, ph);
                end;
            }
        }
    }


    trigger OnOpenPage()
    begin

        UserSetup.GET(USERID);
        IF NOT UserSetup."HO Users" THEN BEGIN
            Rec.FILTERGROUP(2);
            //    Rec.SETFILTER("Global Dimension 1 Code", UserSetup."Global Dimension 1 Code");
            //    Rec.SETFILTER("Global Dimension 2 Code", UserSetup."Global Dimension 2 Code");
            //SETFILTER("Shortcut Dimension 3 Code",UserSetup."Shortcut Dimension 3 Code");
            Rec.FILTERGROUP(0);
        END;

        UserSetup.RESET;
        UserSetup.SETRANGE("User ID", USERID);
        UserSetup.SETRANGE("Reverse Transaction", TRUE);
        IF UserSetup.FINDFIRST THEN
            ReverseTransVisible := TRUE
        ELSE
            ReverseTransVisible := FALSE;
    end;

    var
        myInt: Integer;
        ReverseTransVisible: Boolean;
        UserSetup: Record 91;
}