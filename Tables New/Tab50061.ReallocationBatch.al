table 50061 "Reallocation Batch"
{

    DataClassification = ToBeClassified;

    fields
    {
        field(1; BatchName; Code[20])
        {
            Caption = 'Batch Name';
            NotBlank = true;
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(3; Status; Option)
        {
            OptionMembers = Open,Released,"Pending For Approval",Approved;
            DataClassification = ToBeClassified;
        }

    }
    keys
    {
        key(PK; BatchName)
        {
            Clustered = true;
        }
    }
}
