page 50074 "Log Entry"
{
    ApplicationArea = All;
    Caption = 'Log Entry';
    PageType = List;
    SourceTable = "Log entry";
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
                field("Input Otp"; Rec."Input Otp")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Input Otp field.', Comment = '%';
                }
                field("Log Out"; Rec."Log Out")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Log Out field.', Comment = '%';
                }
                field("Login In"; Rec."Login In")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Login In field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
            }
        }
    }
}
