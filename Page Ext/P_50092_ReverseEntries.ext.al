pageextension 50092 ReverseEntriesExt extends "Reverse Entries"
{
    layout
    {
        addfirst(factboxes)
        {
            part("Attached Documents Reversal"; "Document Attachment Factbox")
            {
                ApplicationArea = all;
                Caption = 'Reversal Attachment';
                SubPageLink = "Table ID" = const(17), "No." = field("Document No.");
            }
        }
    }
    actions
    {
        modify(Reverse)
        {
            trigger OnBeforeAction()
            var
                att: Record "Document Attachment";
            begin
                att.Reset();
                att.SetRange("Table ID", 17);
                att.SetRange("No.", Rec."Document No.");
                if not att.FindFirst() then
                    Error('Please Attach a Document');
            end;
        }
    }
}
