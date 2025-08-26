page 50101 "Project Idea"
{
    ApplicationArea = All;
    Caption = 'Project Idea';
    PageType = List;
    Editable = false;
    CardPageId = 50102;
    SourceTable = "Project Idea";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Project No"; Rec."Project No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project No field.', Comment = '%';
                }
                field("Project Name"; Rec."Project Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Name field.', Comment = '%';
                }
                field("Project Type"; Rec."Project Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Type field.', Comment = '%';
                }
                field("Project Description"; Rec."Project Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Description field.', Comment = '%';
                    Width = 10;
                }
            }
        }
    }
}
