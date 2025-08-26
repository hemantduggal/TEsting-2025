page 50104 "Annual Budget Quater"
{

    PageType = List;
    caption = 'Reallocated Budget Amount';
    Editable = false;
    DeleteAllowed = false;
    UsageCategory = Administration;
    ApplicationArea = all;
    // ApplicationArea = all;
    SourceTable = annualBudgetQuater;
    // SourceTableView = sorting("No.") order(descending) where(Status = filter(Open | "Pending for Approval"));

    layout
    {
        area(Content)
        {

            repeater(GroupName)
            {
                Caption = 'General';
                field("Budget Name"; Rec.BudgetName)
                {
                    ApplicationArea = all;
                }
                field(BudgetStatus; Rec.BudgetStatus)
                {
                    Caption = 'Budget Status';
                    ApplicationArea = all;
                }
                field(glacc; Rec.glacc)
                {
                    Caption = 'G/L Account';
                    ApplicationArea = all;
                }
                field(Quater; Rec.Quater)
                {
                    ApplicationArea = all;
                }
                field(amount; Rec.amount)
                {
                    ApplicationArea = all;
                }
                field(Is_Supplementry; Rec.Is_Supplementry)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(sd1; Rec.sd1)
                {
                    CaptionClass = dim1;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the programcode field.';
                }
                field(sd2; Rec.sd2)
                {
                    ApplicationArea = All;
                    CaptionClass = dim2;
                    ToolTip = 'Specifies the value of the directorate field.';
                }
                field(sd3; Rec.sd3)
                {
                    ApplicationArea = All;
                    CaptionClass = dim3;
                    ToolTip = 'Specifies the value of the projectfilter field.';
                }
                field(sd4; Rec.sd4)
                {
                    ApplicationArea = All;
                    CaptionClass = dim4;
                    ToolTip = 'Specifies the value of the budgetoutput field.';
                }
                field(sd5; Rec.sd5)
                {
                    ApplicationArea = All;
                    CaptionClass = dim5;
                    ToolTip = 'Specifies the value of the auditentities field.';
                }
                field(sd6; Rec.sd6)
                {
                    ApplicationArea = All;
                    CaptionClass = dim6;
                    ToolTip = 'Specifies the value of the funding field.';
                }
                field(sd7; Rec.sd7)
                {
                    ApplicationArea = All;
                    CaptionClass = dim7;
                    ToolTip = 'Specifies the value of the budget5 field.';
                }
                field(sd8; Rec.sd8)
                {
                    ApplicationArea = All;
                    CaptionClass = dim8;
                    ToolTip = 'Specifies the value of the auditsegment field.';
                }
                field(sd9; Rec.sd9)
                {
                    ApplicationArea = All;
                    CaptionClass = dim9;
                    ToolTip = 'Specifies the value of the budgetcategory field.';
                }
                field(sd10; Rec.sd10)
                {
                    ApplicationArea = All;
                    CaptionClass = dim10;
                    ToolTip = 'Specifies the value of the Audit Type field.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group("Import Data")
            {
                action(ImportLines)
                {
                    ApplicationArea = All;
                    Caption = 'Import Budget';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = XmlPort "Import Quater Budget";
                    Visible = false;

                    trigger OnAction()
                    var
                        ImportworkOrderLines: XmlPort "Import Quater Budget";
                        budhead: Record "OAG Budget Header";
                    begin
                        // Clear(ImportworkOrderLines);
                        // Xmlport.run(Xmlport::"Import Quater Budget")
                    end;
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        dimval: record "Dimension Value";
        genledset: Record "General Ledger Setup";
    begin
        dimval.Reset();
        dimval.SetRange("Global Dimension No.", 1);
        dimval.SetRange(Blocked, false);
        if dimval.FindFirst() then
            dim1 := dimval."Dimension Code";
        dimval.Reset();
        dimval.SetRange("Global Dimension No.", 2);
        dimval.SetRange(Blocked, false);
        if dimval.FindFirst() then
            dim2 := dimval."Dimension Code";
        dimval.Reset();
        dimval.SetRange("Global Dimension No.", 3);
        dimval.SetRange(Blocked, false);
        if dimval.FindFirst() then
            dim3 := dimval."Dimension Code";
        dimval.Reset();
        dimval.SetRange("Global Dimension No.", 4);
        dimval.SetRange(Blocked, false);
        if dimval.FindFirst() then
            dim4 := dimval."Dimension Code";
        dimval.Reset();
        dimval.SetRange("Global Dimension No.", 5);
        dimval.SetRange(Blocked, false);
        if dimval.FindFirst() then
            dim5 := dimval."Dimension Code";
        dimval.Reset();
        dimval.SetRange("Global Dimension No.", 6);
        dimval.SetRange(Blocked, false);
        if dimval.FindFirst() then
            dim6 := dimval."Dimension Code";
        dimval.Reset();
        dimval.SetRange("Global Dimension No.", 7);
        dimval.SetRange(Blocked, false);
        if dimval.FindFirst() then
            dim7 := dimval."Dimension Code";
        dimval.Reset();
        dimval.SetRange("Global Dimension No.", 8);
        dimval.SetRange(Blocked, false);
        if dimval.FindFirst() then
            dim8 := dimval."Dimension Code";

        genledset.get();
        dim9 := genledset."Shortcut Dimension 9";
        dim10 := genledset."Shortcut Dimension 10";

    end;

    trigger OnAfterGetRecord()
    begin
        if rec.DimSetId = 0 then begin
            rec.ValidateShortcutDimCode(1, rec.sd1);
            rec.ValidateShortcutDimCode(2, rec.sd2);
            rec.ValidateShortcutDimCode(3, rec.sd3);
            rec.ValidateShortcutDimCode(4, rec.sd4);
            rec.ValidateShortcutDimCode(5, rec.sd5);
            rec.ValidateShortcutDimCode(6, rec.sd6);
            rec.ValidateShortcutDimCode(7, rec.sd7);
            rec.ValidateShortcutDimCode(8, rec.sd8);
            rec.Modify();
        end;
    end;

    trigger OnClosePage()
    var
        vudled: Record "OAG Budget Header";
        budlist: page "Oag approved test";
    begin
        vudled.Reset();
        vudled.SetRange(selected, true);
        budlist.SetTableView(vudled);
        budlist.refrsh();
        budlist.Update();
    end;

    var
        dim1, dim2, dim3, dim4, dim5, dim6, dim7, dim8, dim9, dim10 : text[50];
        purord: page "Purchase Order Subform";

}