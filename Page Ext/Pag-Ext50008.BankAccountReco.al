pageextension 50008 BankAccRecCard extends "Bank Acc. Reconciliation"
{
    actions
    {
        addafter(Post)
        {
            action("&Import")
            {
                Caption = '&Import XML';
                Image = ImportExcel;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                ToolTip = 'Import data from excel.';
                // RunObject = xmlport 50004;
                // /

                trigger OnAction()
                var
                    Bnarec: xmlport 50004;
                begin
                    Bnarec.BankAcc(rec."Bank Account No.");
                    Bnarec.Run();
                end;
            }
        }
    }
}
