page 50103 "RIsk/Issues"
{
    Caption = 'RIsk/Issues';
    AutoSplitKey = true;
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Risk/issues";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No field.', Comment = '%';
                }
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Mitigation Strategies"; Rec."Mitigation Strategies")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Mitigation Strategies field.', Comment = '%';
                }
            }
        }
    }
}
