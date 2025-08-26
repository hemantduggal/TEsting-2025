pageextension 50074 "gen journal batch" extends "General Journal Batches"
{
    layout
    {
        addafter("Bal. Account No.")
        {
            field(Status; Rec.Status)
            {
                ApplicationArea = all;
            }
            field("BOU Transaction Type"; Rec."BOU Transaction Type")
            {
                ApplicationArea = all;
            }
        }
    }
}
