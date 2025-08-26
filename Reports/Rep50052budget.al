report 50052 "Update Budget"
{
    UsageCategory = Administration;
    // ApplicationArea = All;
    ProcessingOnly = true;
    Permissions = tabledata BudgetQuater = RM;
    dataset
    {
        dataitem(BudgetQuater; BudgetQuater)
        {
            RequestFilterFields = "Entry No.";
            trigger OnAfterGetRecord()
            var

            begin
                BudgetQuater.Amount := AMT;
                BudgetQuater.Modify();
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