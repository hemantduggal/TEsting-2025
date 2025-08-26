page 50098 "Implementation Entities master"
{
    ApplicationArea = All;
    Caption = 'Implementation Entities master';
    PageType = List;
    SourceTable = "Implementation Entities Master";
    UsageCategory = Lists;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Project code"; Rec."Project code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Project code field.', Comment = '%';
                }
                field("Vendor Code"; Rec."Vendor Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Code field.', Comment = '%';
                    trigger OnValidate()
                    begin

                    end;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Name field.', Comment = '%';
                }
            }
        }
    }
}
