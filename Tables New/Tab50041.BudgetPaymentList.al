table 50041 "Budget Payment List"
{
    Caption = 'Budget Payment List';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Payment Type"; Option)
        {
            Caption = 'Payment Type';
            OptionMembers = ,Vendor,Employee;
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(5; "Account No."; Code[20])
        {
            Caption = 'Account No.';
        }
        field(6; "Account Name"; Text[100])
        {
            Caption = 'Account Name';
        }
        field(7; Amount; Decimal)
        {
            Caption = 'Amount';
        }
        field(8; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
        }
        field(9; SD9; Code[20])
        {
            Caption = 'SD9';
        }
        field(10; SD10; Code[20])
        {
            Caption = 'SD10';
        }
        field(11; "Refrence Entry No."; Integer)
        {
            Caption = 'Refrence Entry No.';
        }
        field(12; "Posting G/L"; Code[20])
        {
            Caption = 'Posting G/L';
        }
        field(13; "Document Narration"; text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "GRN No"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "PO No"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Invoice number"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Description"; text[100])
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
