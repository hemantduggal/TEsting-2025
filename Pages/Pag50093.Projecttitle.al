page 50093 "Project title"
{
    Caption = 'Project title';
    PageType = List;
    SourceTable = "Project Title";
    UsageCategory = Lists;
    ApplicationArea = all;
    AutoSplitKey = true;
    SaveValues = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Trust Fund Code"; Rec."Trust Fund Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trust Fund Code field.', Comment = '%';
                }
                field("Total Project Budget"; Rec."Total Project Budget")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Project Budget field.', Comment = '%';
                }
                field("Funds allocated to Department/Office"; Rec."Funds allocated to Department/Office")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Funds allocated to Department/Office field.', Comment = '%';
                }
                field("Sub-project number and title (if applicable)"; Rec."Sub-project number and title (if applicable)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sub-project number and title (if applicable) field.', Comment = '%';
                }
                field("Implementation period"; Rec."Implementation period")
                {
                    ApplicationArea = All;

                    ToolTip = 'Specifies the value of the Implementation period field.', Comment = '%';
                }
                field("Region/Country"; Rec."Region/Country")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Region/Country field.', Comment = '%';
                }
                field("Donor(s)"; Rec."Donor(s)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Donor(s) field.', Comment = '%';
                }
            }
        }
    }
}
