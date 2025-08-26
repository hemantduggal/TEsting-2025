page 50116 "Contract Lifecycle"
{
    Caption = 'Contract Lifecycle';
    AutoSplitKey = true;
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = " Contract Lifecycle Contract";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                Caption = 'Contract Life Cycle';

                field("Document No"; Rec."Document No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No field.', Comment = '%';
                }
                field("Contract No"; Rec."Contract No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract No field.', Comment = '%';
                }
                field("Contract Identification"; Rec."Contract Identification")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract Identification field.', Comment = '%';
                }
                field("Contract Preparation"; Rec."Contract Preparation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract Preparation field.', Comment = '%';
                }
                field("Contract Implementation"; Rec."Contract Implementation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract Implementation field.', Comment = '%';
                }
                field("Contract Completion"; Rec."Contract Completion")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract Completion field.', Comment = '%';
                }
                field("Contract Description"; Rec."Contract Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract Description field.', Comment = '%';
                }
            }
        }
    }
}
