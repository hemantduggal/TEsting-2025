page 50099 "Project Lifecycle"
{
    Caption = 'Project Lifecycle';
    AutoSplitKey = true;
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Lifecycle Project";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                Caption = 'Project Life Cycle';

                field("Document No"; Rec."Document No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No field.', Comment = '%';
                }
                field("Project No"; Rec."Project No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project No field.', Comment = '%';
                }
                field("Project Identification"; Rec."Project Identification")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Identification field.', Comment = '%';
                }
                field("Project Preparation"; Rec."Project Preparation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Preparation field.', Comment = '%';
                }
                field("Project Implementation"; Rec."Project Implementation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Implementation field.', Comment = '%';
                }
                field("Project Completion"; Rec."Project Completion")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Completion field.', Comment = '%';
                }
                field("Project Description"; Rec."Project Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project Description field.', Comment = '%';
                }
            }
        }
    }
}
