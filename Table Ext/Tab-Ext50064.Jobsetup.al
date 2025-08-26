tableextension 50064 "Job setup" extends "Jobs Setup"
{
    fields
    {
        field(50000; "Project Concept Nos"; Code[20])
        {
            Caption = 'Project Concept No.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;
        }
        field(50001; "Doner Code nos"; Code[20])
        {
            Caption = 'Doner Code';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;
        }
        field(50002; "Contract Concept Nos"; Code[20])
        {

            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;
        }
    }
}
