page 50109 "Reallocation Batch"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "Reallocation Batch";
    UsageCategory = Lists;
    // Editable=
    InsertAllowed = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Name; Rec.BatchName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                // field(Status; Rec.Status)
                // {
                //     ApplicationArea = all;
                // }
            }
        }
    }
}
