tableextension 50055 apprvlentry extends "Approval Entry"
{
    fields
    {
        field(50000; startdate; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; Enddate; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Vat Amount"; Decimal)
        {
            Caption = 'Vat Amount';
            DataClassification = ToBeClassified;
        }
        field(50003; "Total Amount (Inc. Vat)"; Decimal)
        {
            Caption = 'Total Amount (Inc. Vat)';
            DataClassification = ToBeClassified;
        }
        field(50004; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            DataClassification = ToBeClassified;
        }
        field(50005; "Total Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(50006; "WHT Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Bou Transaction Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","INT","EXT","Pay",Cash;
        }
    }
}