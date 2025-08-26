table 50059 "Risk/issues"
{
    Caption = 'Risk/issues';
    DataClassification = ToBeClassified;

    fields
    {
        // field(1; No; Integer)
        // {
        //     Caption = 'No';
        //     DataClassification = ToBeClassified;
        // }
        field(2; "Type"; Option)
        {
            Caption = 'Type';
            OptionMembers = "",Risk,Issues;
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(4; "Mitigation Strategies"; Text[500])
        {
            Caption = 'Mitigation Strategies';
            DataClassification = ToBeClassified;
        }

        field(5; "Document No"; code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(6; "line no"; integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Document No", "line no")
        {
            Clustered = true;
        }
    }
}
