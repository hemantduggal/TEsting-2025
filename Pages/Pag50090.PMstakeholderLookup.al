page 50090 "Pm Stakeholders Lookup"
{

    PageType = List;
    SourceTable = "PM Stakeholders lookup";
    UsageCategory = Lists;
    ApplicationArea = all;
    InsertAllowed = false;
    DeleteAllowed = false;
    // AutoSplitKey = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                Caption = 'General';
                // field("Entry No"; Rec."Entry No")
                // {
                //     ApplicationArea = all;
                //     Editable = false;

                // }
                field("Document No"; Rec."Document No")
                {
                    ApplicationArea = all;
                }

                field(Designation; Rec.Designation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Designation field.', Comment = '%';
                    Editable = false;
                }
                field("Responsibility Users"; Rec."Responsibility Users")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Responsibility Users field.', Comment = '%';
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Remarks field.', Comment = '%';
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        Pm: record "PM Stakeholders lookup";
        Pm1: record "PM Stakeholders";
    // e: record entities
    begin

    end;
}
