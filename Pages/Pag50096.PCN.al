page 50096 PCN
{
    ApplicationArea = All;
    Caption = 'Project Concept Notes';
    PageType = List;
    SourceTable = PCN;
    UsageCategory = Lists;
    CardPageId = 50097;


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

                field("Project No."; Rec."Project No")
                {
                    ApplicationArea = all;
                }
                field(Descriptions; Rec."Project Description")
                {
                    ApplicationArea = all;
                }
                field("Project Identification"; Rec."Project Identification")
                {
                    ApplicationArea = all;
                }
                field("Project Preparation"; Rec."Project Preparation")
                {
                    ApplicationArea = all;
                }
                field("Project Implementation"; Rec."Project Implementation")
                {
                    ApplicationArea = all;
                }
                field("Project Completion"; Rec."Project Completion")
                {
                    ApplicationArea = all;
                }
                field("Project Justification"; Rec."Project Justification")
                {
                    ApplicationArea = all;
                }
                field("Project Arrangement"; Rec."Project Arrangement")
                {
                    ApplicationArea = all;
                }
                field("Sustainability Mechanisms"; Rec."Sustainability Mechanisms")
                {
                    ApplicationArea = all;
                }
                field("Recruitment Requirements"; Rec."Recruitment Requirements")
                {
                    ApplicationArea = all;
                    Width = 50;
                    MultiLine = true;
                }
                field("Procurement Requirements"; Rec."Procurement Requirements")
                {
                    ApplicationArea = all;
                    Width = 50;
                    MultiLine = true;
                }
            }
        }
    }
}
