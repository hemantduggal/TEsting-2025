report 50039 "Purchaseline delete"
{
    Caption = 'Purchaseline delete';
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    dataset
    {
        dataitem("Purchase Line"; "Purchase Line")
        {

            trigger OnAfterGetRecord()
            begin
                if "Purchase Line"."No." = '' then
                    "Purchase Line".Delete();
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
}
