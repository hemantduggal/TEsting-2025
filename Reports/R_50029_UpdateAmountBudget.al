report 50031 "Update Amount Budget"
{
    UsageCategory = Administration;
    ApplicationArea = All;
    ProcessingOnly = true;
    Permissions = tabledata "Budget Payment List" = RM;
    dataset
    {
        dataitem("Budget Payment List"; "Budget Payment List")
        {
            RequestFilterFields = "Document No.", "Account No.";
            trigger OnAfterGetRecord()
            var
                genled: Record "G/L Entry";
            begin
                "Budget Payment List".Amount := AMT;
                "Budget Payment List".Modify();
            end;

            trigger OnPreDataItem()
            var
                DocNo: Code[20];
            begin
                DocNo := "Budget Payment List".GetFilter("Document No.");
                if DocNo = '' then
                    Error('Pls select the document no.');
                if AMT = 0 then
                    Error('Pls select the Amount');
            end;

        }

    }


    requestpage
    {
        layout
        {
            area(Content)
            {
                field(AMT; AMT)
                {
                    Caption = 'Amount';
                    ApplicationArea = All;

                }
            }
        }
    }
    var
        AMT: Decimal;

}