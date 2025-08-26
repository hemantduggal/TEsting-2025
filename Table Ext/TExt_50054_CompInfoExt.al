tableextension 50054 compinfoExt extends "Company Information"
{
    fields
    {
        field(50000; "WHT Registration ID"; Text[30])
        {
            Caption = 'WHT Registration ID';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }
        field(50001; "Geographical Location"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Spares"; code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
}