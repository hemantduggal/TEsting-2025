page 50092 "Cost Elements"
{
    Caption = 'Cost Elements';
    // AutoSplitKey = true;
    // DelayedInsert = true;
    // LinksAllowed = false;
    // MultipleNewLines = true;

    SourceTable = "Cost Elements";
    PageType = Worksheet;
    UsageCategory = Documents;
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

                field(Outputs; Rec.Outputs)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Outputs field.', Comment = '%';
                }
                field("Cost Elements"; Rec."Cost Elements")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cost Elements field.', Comment = '%';
                }
                // field("Year 1"; Rec."Year 1")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the Year 1 field.', Comment = '%';
                //     trigger OnValidate()
                //     begin
                //         if rec."Year 1" = true then
                //             edi1 := true
                //     end;
                // }
                field("Year 1 Amount"; Rec."Year 1 Amount")
                {
                    ApplicationArea = all;
                    // Visible = edi1;
                    trigger OnValidate()
                    begin
                        rec."Total Cost" := rec."Year 1 amount";
                    end;
                }
                // field("Year 2"; Rec."Year 2")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the Year 2 field.', Comment = '%';
                //     Visible = edi1;
                //     trigger OnValidate()
                //     begin
                //         if rec."Year 2" = true then
                //             edi2 := true;
                //     end;
                // }
                field("Year 2 Amount"; Rec."Year 2 Amount")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        rec."Total Cost" := rec."Year 1 amount" + rec."Year 2 Amount";
                    end;
                    // Visible = edi2;

                }
                // field("Year 3"; Rec."Year 3")
                // {
                //     ApplicationArea = All;
                //     Visible = edi2;
                //     ToolTip = 'Specifies the value of the Year 3 field.', Comment = '%';
                //     trigger OnValidate()
                //     begin
                //         if rec."Year 3" = true then
                //             edi3 := true;
                //     end;
                // }
                field("Year 3 Amount"; Rec."Year 3 Amount")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        rec."Total Cost" := rec."Year 1 amount" + rec."Year 2 Amount" + rec."Year 3 Amount";
                    end;
                    // Visible = edi3;
                }
                // field("Year 4"; Rec."Year 4")
                // {
                //     ApplicationArea = All;
                //     // Visible = edi3;
                //     ToolTip = 'Specifies the value of the Year 4 field.', Comment = '%';
                //     trigger OnValidate()
                //     begin
                //         if rec."Year 4" = true then
                //             edi4 := true;
                //     end;
                // }
                field("Year 4 Amount"; Rec."Year 4 Amount")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        rec."Total Cost" := rec."Year 1 amount" + rec."Year 2 Amount" + rec."Year 3 Amount" + rec."Year 4 Amount";
                    end;
                    // Visible = edi4;
                }
                // field("Year 5"; Rec."Year 5")
                // {
                //     ApplicationArea = All;
                //     Visible = edi4;

                //     ToolTip = 'Specifies the value of the Year 5 field.', Comment = '%';
                //     trigger OnValidate()
                //     begin
                //         if rec."Year 5" = true then
                //             edi5 := true;
                //     end;
                // }
                field("Year 5 Amount"; Rec."Year 5 Amount")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        rec."Total Cost" := rec."Year 1 amount" + rec."Year 2 Amount" + rec."Year 3 Amount" + rec."Year 4 Amount" + rec."Year 5 Amount";
                    end;
                    // Visible = edi5;
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Cost field.', Comment = '%';
                    // Visible = edi11;
                }
            }
        }
    }
    var
        edi1: Boolean;
        edi2: Boolean;
        edi3: Boolean;
        edi4: Boolean;
        edi5: Boolean;


}
