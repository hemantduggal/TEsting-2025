table 50040 "Fleet Log"
{
    Caption = 'Fleet Log';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(4; "Created By"; Code[20])
        {
            Caption = 'Created By';
        }
        field(5; "Created At"; DateTime)
        {
            Caption = 'Created At';
        }
        field(6; "User ID"; Code[20])
        {
            Caption = 'User ID';
        }
        field(7; "Sent Status"; Option)
        {
            Caption = 'Sent Status';
            OptionMembers = Open,Pending,Completed;
        }
        field(8; "Recieved Status"; Option)
        {
            Caption = 'Recieved Status';
            OptionMembers = Open,Pending,Completed;
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
