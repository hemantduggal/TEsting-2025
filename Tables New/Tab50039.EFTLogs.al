table 50039 "EFT Logs"
{
    Caption = 'EFT Logs';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "File Name"; Text[500])
        {
            Caption = 'File Name';
        }
        field(3; Destination; Text[500])
        {
            Caption = 'Destination';
        }
        field(4; "Created At"; DateTime)
        {
            Caption = 'Created At';
        }
        field(5; content; text[2048])
        {
            DataClassification = ToBeClassified;
            ExtendedDatatype = Masked;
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
