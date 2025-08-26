page 50094 "Pm Stakeholders"
{
    Caption = 'Pm Stakeholders';
    PageType = List;
    SourceTable = "PM Stakeholders";
    UsageCategory = Lists;
    ApplicationArea = all;
    AutoSplitKey = true;
    SaveValues = true;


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

                // }
                // field("Document No"; Rec."Document No")
                // {
                //     ApplicationArea = all;
                // }

                field(Designation; Rec.Designation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Designation field.', Comment = '%';
                }
                field("Responsibility Users"; Rec."Responsibility Users")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Responsibility Users field.', Comment = '%';
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Remarks field.', Comment = '%';
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        Pm: record "PM Stakeholders";
        Pm1: record "PM Stakeholders";
    begin


    end;
}
