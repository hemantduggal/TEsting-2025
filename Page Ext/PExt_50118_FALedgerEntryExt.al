pageextension 50125 FALedgerENtry extends "FA Ledger Entries"
{
    layout
    {
        addafter(Description)
        {
            field("Document Narration"; Rec."Document Narration")
            {
                ApplicationArea = all;
            }
        }
    }
}