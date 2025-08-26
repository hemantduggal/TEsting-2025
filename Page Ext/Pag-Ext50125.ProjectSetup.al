pageextension 50129 "Project Setup" extends "Jobs Setup"
{
    Caption = 'Project Setup';
    layout
    {
        addafter("Job WIP Nos.")
        {
            field("Doner Code nos"; Rec."Doner Code nos")
            {
                ApplicationArea = all;
            }
            field("Project Concept Nos"; Rec."Project Concept Nos")
            {
                ApplicationArea = all;
            }
            field("Contract Concept Nos"; Rec."Contract Concept Nos")
            {
                ApplicationArea = all;
            }
        }
    }
}
