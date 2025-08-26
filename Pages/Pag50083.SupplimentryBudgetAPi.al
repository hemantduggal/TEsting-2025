page 50083 "Supplimentry Budget APi"
{
    Caption = 'Supplimentry Budget APi';
    PageType = List;
    SourceTable = BudgetQuater;
    SourceTableView = where(Is_Supplementry = filter(true));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field(BudgetName; Rec.BudgetName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BudgetName field.', Comment = '%';
                }
                field(BudgetStatus; Rec.BudgetStatus)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BudgetStatus field.', Comment = '%';
                }
                field(glacc; Rec.glacc)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the glacc field.', Comment = '%';
                }
                field(Is_Supplementry; Rec.Is_Supplementry)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Is_Supplementry field.', Comment = '%';
                }
                field(Quater; Rec.Quater)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quater field.', Comment = '%';
                }
                field(amount; Rec.amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the amount field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field(sd1; Rec.sd1)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the programcode field.';
                }
                field(sd2; Rec.sd2)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the directorate field.';
                }
                field(sd3; Rec.sd3)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the projectfilter field.';
                }
                field(sd4; Rec.sd4)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the budgetoutput field.';
                }
                field(sd5; Rec.sd5)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the auditentities field.';
                }
                field(sd6; Rec.sd6)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the funding field.';
                }
                field(sd7; Rec.sd7)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the budget5 field.';
                }
                field(isreallocated; Rec.isreallocated)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the isreallocated field.', Comment = '%';
                }
                field(sd8; Rec.sd8)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the auditsegment field.';
                }
                field(sd9; Rec.sd9)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the budgetcategory field.';
                }
                field(sd10; Rec.sd10)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Audit Type field.';
                }
                field(DimSetId; Rec.DimSetId)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DimSetId field.', Comment = '%';
                }
            }
        }
    }
}
