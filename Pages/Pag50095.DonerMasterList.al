page 50095 "Doner Master List"
{
    ApplicationArea = All;
    Caption = 'Doner Master List';
    PageType = List;
    CardPageId = 50091;
    SourceTable = "Doner Master";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Doner Code"; Rec."Doner Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Doner Code field.', Comment = '%';
                }
                field("Doner Name"; Rec."Doner Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Doner Name field.', Comment = '%';
                }
                field("Doner's Project Description"; Rec."Doner's Project Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Doner''s Project Description field.', Comment = '%';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Blocked field.', Comment = '%';
                }
            }
        }
    }
}
