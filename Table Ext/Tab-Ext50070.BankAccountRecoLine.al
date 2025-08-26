tableextension 50070 BankRecLine extends "Bank Acc. Reconciliation Line"
{
    fields
    {
        field(50000; "EFT/Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'EFT/Document No.';
        }
    }
}