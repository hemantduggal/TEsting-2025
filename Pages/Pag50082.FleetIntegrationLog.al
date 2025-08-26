page 50082 "Fleet Integration Log"
{
    ApplicationArea = All;
    Caption = 'Fleet Integration Log';
    PageType = List;
    SourceTable = "Fleet Log";
    UsageCategory = Lists;
    Editable = false;
    DeleteAllowed = false;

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
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Created By field.', Comment = '%';
                }
                field("Created At"; Rec."Created At")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Created At field.', Comment = '%';
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User ID field.', Comment = '%';
                }
                field("Sent Status"; Rec."Sent Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sent Status field.', Comment = '%';
                }
                field("Recieved Status"; Rec."Recieved Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Recieved Status field.', Comment = '%';
                }
            }
        }
    }
}
