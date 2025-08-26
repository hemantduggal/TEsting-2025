pageextension 50130 BankAccReconciliationLinesExt extends "Bank Acc. Reconciliation Lines"
{

    layout
    {
        addafter(Difference)

        {
            field("EFT/Document No."; Rec."EFT/Document No.")
            {
                ApplicationArea = all;
            }
        }        // Add changes to page layout here
    }
    actions
    {
        addafter(ApplyEntries)
        {
            action(delete)
            {
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    rec.DeleteAll();
                end;
            }
            action("&Import")
            {
                Caption = '&Import';
                Image = ImportExcel;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                ToolTip = 'Import data from excel.';
                RunObject = codeunit BankaccreconsillationLine;

                trigger OnAction()
                var
                begin

                end;
            }
        }
    }
}