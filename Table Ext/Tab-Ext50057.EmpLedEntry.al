tableextension 50057 EmpLedEntry extends "Employee Ledger Entry"
{
    fields
    {
        field(50000; "Shortcut Dimension 9"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Shortcut Dimension 10"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "HCM Document No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Document Narration"; code[500])
        {
            DataClassification = ToBeClassified;
        }
    }
}