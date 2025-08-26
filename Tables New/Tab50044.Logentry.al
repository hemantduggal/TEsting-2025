table 50044 "Log entry"
{
    Caption = 'Log entry';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(2; "User Id"; Code[20])
        {
            Caption = 'User Id';
            DataClassification = ToBeClassified;
        }
        field(3; "Login In"; DateTime)
        {
            Caption = 'Login In';
            DataClassification = ToBeClassified;
        }
        field(4; "Log Out"; DateTime)
        {
            Caption = 'Log Out';
            DataClassification = ToBeClassified;
        }
        field(5; "Input Otp"; Text[50])
        {
            Caption = 'Input Otp';
            DataClassification = ToBeClassified;
        }
        field(6; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = "","Log In","Successfuly Log In";
            DataClassification = ToBeClassified;
        }
        field(7; Disable; Boolean)
        {
            DataClassification = ToBeClassified;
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
