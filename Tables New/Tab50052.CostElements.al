table 50052 "Cost Elements"
{
    Caption = 'Cost Elements';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No"; code[20])
        {

            DataClassification = ToBeClassified;

        }
        field(2; Outputs; Code[50])
        {
            Caption = 'Outputs';
            DataClassification = ToBeClassified;
        }
        field(3; "Cost Elements"; Text[200])
        {
            Caption = 'Cost Elements';
            DataClassification = ToBeClassified;
        }
        field(4; "Year 1"; Boolean)
        {
            Caption = 'Year 1';
            DataClassification = ToBeClassified;
        }
        field(5; "Year 2"; Boolean)
        {
            Caption = 'Year 2';
            DataClassification = ToBeClassified;
        }
        field(6; "Year 3"; Boolean)
        {
            Caption = 'Year 3';
            DataClassification = ToBeClassified;
        }
        field(7; "Year 4"; Boolean)
        {
            Caption = 'Year 4';
            DataClassification = ToBeClassified;
        }
        field(8; "Year 5"; Boolean)
        {
            Caption = 'Year 5';
            DataClassification = ToBeClassified;
        }
        field(9; "Total Cost"; Decimal)
        {
            Caption = 'Total Cost';
            DataClassification = ToBeClassified;
        }
        field(10; "Line No"; Integer)
        {
            Caption = 'Line No';
            DataClassification = ToBeClassified;
        }
        field(11; "Year 1 Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Year 2 Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Year 3 Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Year 4 Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Year 5 Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Document No", "Line No")
        {
            Clustered = true;
        }
    }
}
