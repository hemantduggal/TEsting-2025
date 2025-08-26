page 50113 "Contract"
{
    ApplicationArea = All;
    Caption = 'Contract Registration';
    PageType = List;
    SourceTable = "Contract Registration";
    UsageCategory = Lists;
    CardPageId = 50114;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Contract Code"; Rec."Contract Code")
                {
                    ApplicationArea = all;
                }
                field("Contract Name"; Rec."Contract Name")
                {
                    ApplicationArea = all;
                }
                field("Contract No"; Rec."Contract code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract No field.', Comment = '%';
                }


                field(Descriptions; Rec."Contract Description")
                {
                    ApplicationArea = all;
                }
                field("Contract Identification"; Rec."Contract Identification")
                {
                    ApplicationArea = all;
                }
                field("Contract Preparation"; Rec."Contract Preparation")
                {
                    ApplicationArea = all;
                }
                field("Contract Implementation"; Rec."Contract Implementation")
                {
                    ApplicationArea = all;
                }
                field("Contract Completion"; Rec."Contract Completion")
                {
                    ApplicationArea = all;
                }
                field("Contract Justification"; Rec."Contract Justification")
                {
                    ApplicationArea = all;
                }
                field("Contract Arrangement"; Rec."Contract Arrangement")
                {
                    ApplicationArea = all;
                }
                field("Sustainability Mechanisms"; Rec."Sustainability Mechanisms")
                {
                    ApplicationArea = all;
                }
                field("Recruitment Requirements"; Rec."Recruitment Requirements")
                {
                    ApplicationArea = all;
                    Width = 50;
                    MultiLine = true;
                }
                field("Procurement Requirements"; Rec."Procurement Requirements")
                {
                    ApplicationArea = all;
                    Width = 50;
                    MultiLine = true;
                }
            }
        }
    }
}
