page 50108 "Eft setup list"
{
    ApplicationArea = All;
    Caption = 'Eft setup list';
    PageType = List;
    SourceTable = "EFT Setup";
    UsageCategory = Lists;
    CardPageId = "EFT Setup";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(PK; Rec.PK)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PK field.', Comment = '%';
                }
            }
        }
    }
}
