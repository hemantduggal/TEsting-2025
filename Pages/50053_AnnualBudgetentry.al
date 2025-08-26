page 50053 "Annual Budget Entry"
{
    Caption = 'Annual Budget Entry';
    PageType = List;
    Editable = false;
    DeleteAllowed = false;
    UsageCategory = Administration;
    // ApplicationArea = all;
    SourceTable = AnnualBudget;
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
                    ApplicationArea = all;
                }
                field(glacc; Rec.glacc)
                {
                    Caption = 'G/L Account';
                    ApplicationArea = all;
                }
                field(amount; Rec.amount)
                {
                    ApplicationArea = all;
                }
                field(sd1; Rec.sd1)
                {
                    ApplicationArea = all;
                    CaptionClass = dim1;
                }
                field(sd2; Rec.sd2)
                {
                    //Caption = 'Directorate Code';
                    ApplicationArea = all;
                    CaptionClass = dim2;
                }
                field(sd3; Rec.sd3)
                {
                    // Caption = 'Fund Code';
                    ApplicationArea = all;
                    CaptionClass = dim3;
                }
                field(sd4; Rec.sd4)
                {
                    // Caption = 'Funding Source';
                    ApplicationArea = all;
                    CaptionClass = dim4;
                }
                field(sd5; Rec.sd5)
                {
                    ApplicationArea = all;
                    // Caption = 'Project Code';
                    CaptionClass = dim5;
                }
                field(sd6; Rec.sd6)
                {
                    ApplicationArea = all;
                    // Caption = 'Budget Output';
                    CaptionClass = dim6;
                }
                field(sd7; Rec.sd7)
                {
                    // Caption = 'Audit Entities';
                    ApplicationArea = all;
                    CaptionClass = dim7;
                }
                field(sd8; Rec.sd8)
                {
                    // Caption = 'Vote/Cost Center';
                    ApplicationArea = all;
                    CaptionClass = dim8;
                }
                field(sd9; Rec.sd9)
                {
                    // Caption = 'Budget Category';
                    ApplicationArea = all;
                    CaptionClass = dim9;
                }
                field(sd10; Rec.sd10)
                {
                    ApplicationArea = all;
                    CaptionClass = dim10;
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
                    Visible = false;
                    // ApplicationArea = All;
                    Caption = 'Import Budget';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    // RunObject = xmlport "WO ImportData";

                    trigger OnAction()
                    var

                        ImportworkOrderLines: XmlPort 50002;
                    begin
                        Clear(ImportworkOrderLines);
                        ImportworkOrderLines.Run();
                    end;
                }
            }
        }
    }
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

    var
        dim1, dim2, dim3, dim4, dim5, dim6, dim7, dim8, dim9, dim10 : text[50];
}