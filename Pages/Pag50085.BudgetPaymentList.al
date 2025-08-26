page 50085 "Budget Payment List"
{
    ApplicationArea = All;
    Caption = 'Budget Payment List';
    PageType = List;
    SourceTable = "Budget Payment List";
    UsageCategory = Lists;
    // Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field("Payment Type"; Rec."Payment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Type field.', Comment = '%';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Account No. field.', Comment = '%';
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Account Name field.', Comment = '%';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount field.', Comment = '%';
                }
                field("Dimension Set ID"; Rec."Dimension Set ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Dimension Set ID field.', Comment = '%';
                }
                field(SD9; Rec.SD9)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SD9 field.', Comment = '%';
                }
                field(SD10; Rec.SD10)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SD10 field.', Comment = '%';
                }
                field("Refrence Entry No."; Rec."Refrence Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Refrence Entry No. field.', Comment = '%';
                }
                field("Posting G/L"; Rec."Posting G/L")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting G/L field.', Comment = '%';
                }
                field("Document Narration"; Rec."Document Narration")
                {
                    ApplicationArea = all;
                }

                field("Invoice number"; Rec."Invoice number")
                {

                    ApplicationArea = all;
                }
                // field(Description; Rec.Description)
                // {
                //     ApplicationArea = all;
                // }

            }
        }
    }
}
