table 50057 "Purchase Order for E-Procureme"
{
    Caption = 'Purchase Order for E-Procureme';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Cycle No."; Code[20])
        {
            Caption = 'Cycle No.';
            DataClassification = ToBeClassified;
        }
        field(3; "G/L Account No."; Code[20])
        {
            Caption = 'G/L Account No.';
            DataClassification = ToBeClassified;
        }
        field(4; "G/L Account Name"; Text[100])
        {
            Caption = 'G/L Account Name';
            DataClassification = ToBeClassified;
        }
        field(5; "Dimension Set ID"; Code[20])
        {
            Caption = 'Dimension Set ID';
            DataClassification = ToBeClassified;
        }
        field(6; "Shortcut Dimension 1"; Code[20])
        {
            Caption = 'Shortcut Dimension 1';
            DataClassification = ToBeClassified;
        }
        field(7; "Shortcut Dimension 2"; Code[20])
        {
            Caption = 'Shortcut Dimension 2';
            DataClassification = ToBeClassified;
        }
        field(8; "Shortcut Dimension 3"; Code[20])
        {
            Caption = 'Shortcut Dimension 3';
            DataClassification = ToBeClassified;
        }
        field(9; "Shortcut Dimension 4"; Code[20])
        {
            Caption = 'Shortcut Dimension 4';
            DataClassification = ToBeClassified;
        }
        field(10; "Shortcut Dimension 5"; Code[20])
        {
            Caption = 'Shortcut Dimension 5';
            DataClassification = ToBeClassified;
        }
        field(11; "Shortcut Dimension 6"; Code[20])
        {
            Caption = 'Shortcut Dimension 6';
            DataClassification = ToBeClassified;
        }
        field(12; "Shortcut Dimension 7"; Code[20])
        {
            Caption = 'Shortcut Dimension 7';
            DataClassification = ToBeClassified;
        }
        field(13; "Shortcut Dimension 8"; Code[20])
        {
            Caption = 'Shortcut Dimension 8';
            DataClassification = ToBeClassified;
        }
        field(14; "Fund Availability"; Decimal)
        {
            Caption = 'Fund Availability';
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
