page 50073 "Encumberance Buffer List"
{
    ApplicationArea = all;
    UsageCategory = Lists;
    Caption = 'Encumberance Buffer List';
    PageType = List;
    Editable = false;
    SourceTable = "Encumerance Buffer Table";
    SourceTableView = sorting("Posting Date") order(ascending);

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = all;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = all;
                }
                field("RecordID"; Rec."RecordID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RecordID field.', Comment = '%';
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
            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.Calc();
    end;


}
