table 50051 "PM Stakeholders"
{
    Caption = 'PM Stakeholders';

    DataClassification = ToBeClassified;

    fields
    {
        field(6; "Entry No"; Integer)
        {
            Caption = 'Entry No';
            DataClassification = ToBeClassified;
            // AutoIncrement = true;
        }
        field(2; Designation; Code[200])
        {
            Caption = 'Designation';
            DataClassification = ToBeClassified;
        }
        field(3; "Responsibility Users"; Code[20])
        {
            Caption = 'Responsibility Users';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(4; Remarks; Text[100])
        {
            Caption = 'Remarks';
            DataClassification = ToBeClassified;
        }
        field(5; "line No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(1; "Document No"; code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Document No", "line No")
        {
            Clustered = true;
        }
    }
}
