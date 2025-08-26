table 50046 "OTP LOGIN"
{
    Caption = 'OTP LOGIN';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "ENtry No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Otp"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Userid"; code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "ENtry No.")
        {
            Clustered = true;
        }
    }
}
