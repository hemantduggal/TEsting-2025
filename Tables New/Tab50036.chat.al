table 50036 chat
{
    Caption = 'chat';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; fromuser; Code[20])
        {
            Caption = 'fromuser';
        }
        field(2; touser; Code[20])
        {
            Caption = 'touser';
        }
        field(3; message; Text[100])
        {
            Caption = 'message';
        }
    }
    keys
    {
        key(PK; fromuser)
        {
            Clustered = true;
        }
    }
}
