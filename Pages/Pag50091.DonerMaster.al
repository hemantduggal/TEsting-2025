page 50091 "Doner Master"
{
    Caption = 'Doner Master';
    PageType = Card;
    SourceTable = "Doner Master";
    // ApplicationArea = all;
    // UsageCategory = Administration;



    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
