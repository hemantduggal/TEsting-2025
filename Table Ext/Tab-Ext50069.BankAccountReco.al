tableextension 50069 bankaccReconsi extends "Bank Acc. Reconciliation"
{
    fields
    {
        field(50000; "Statement Line No."; Integer)
        {
            Caption = 'Statement Line No.';
        }
    }
    keys
    {
        key(pk; "Statement Line No.")
        {

        }
    }

}
