tableextension 50010 GLEntryExt extends "G/L Entry"
{
    fields
    {
        field(50000; "EFT/Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'EFT/Document No.';
        }
        field(50001; "Fleet Payment"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Fleet Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
}