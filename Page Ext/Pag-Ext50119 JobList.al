pageextension 50119 "Project Management" extends "Job List"
{
    Caption = 'Project List';
    layout
    {
        addafter("No.")
        {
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
        }


    }
}
