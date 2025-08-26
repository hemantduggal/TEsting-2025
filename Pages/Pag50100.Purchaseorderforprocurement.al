page 50100 "Purchase order for procurement"
{
    ApplicationArea = All;
    Caption = 'Purchase order for procurement';
    PageType = List;
    SourceTable = "Purchase Order for E-Procureme";
    UsageCategory = Lists;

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
                field("Cycle No."; Rec."Cycle No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cycle No. field.', Comment = '%';
                }
                field("G/L Account No."; Rec."G/L Account No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the G/L Account No. field.', Comment = '%';
                }
                field("G/L Account Name"; Rec."G/L Account Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the G/L Account Name field.', Comment = '%';
                }
                field("Dimension Set ID"; Rec."Dimension Set ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Dimension Set ID field.', Comment = '%';
                }
                field("Shortcut Dimension 1"; Rec."Shortcut Dimension 1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shortcut Dimension 1 field.', Comment = '%';
                }
                field("Shortcut Dimension 2"; Rec."Shortcut Dimension 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shortcut Dimension 2 field.', Comment = '%';
                }
                field("Shortcut Dimension 3"; Rec."Shortcut Dimension 3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shortcut Dimension 3 field.', Comment = '%';
                }
                field("Shortcut Dimension 4"; Rec."Shortcut Dimension 4")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shortcut Dimension 4 field.', Comment = '%';
                }
                field("Shortcut Dimension 5"; Rec."Shortcut Dimension 5")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shortcut Dimension 5 field.', Comment = '%';
                }
                field("Shortcut Dimension 6"; Rec."Shortcut Dimension 6")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shortcut Dimension 6 field.', Comment = '%';
                }
                field("Shortcut Dimension 7"; Rec."Shortcut Dimension 7")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shortcut Dimension 7 field.', Comment = '%';
                }
                field("Shortcut Dimension 8"; Rec."Shortcut Dimension 8")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shortcut Dimension 8 field.', Comment = '%';
                }
                field("Fund Availability"; Rec."Fund Availability")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Fund Availability field.', Comment = '%';
                }
            }
        }
    }
}
