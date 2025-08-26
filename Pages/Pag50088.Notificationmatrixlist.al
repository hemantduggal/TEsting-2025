page 50088 "Notification Matrix list"
{
    // ApplicationArea = All;
    Caption = 'Notification Matrix list';
    PageType = List;
    SourceTable = "Notification Matrix";
    UsageCategory = Lists;
    CardPageId = "Notification Matrix";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
            }
        }
    }
}
