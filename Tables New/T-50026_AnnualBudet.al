table 50026 AnnualBudget
{
    DataClassification = ToBeClassified;
    Caption = 'Budget Annual';
    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; BudgetName; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; BudgetStatus; Option)
        {
            OptionMembers = "Approved Budget","Revised Budget";
            DataClassification = ToBeClassified;
        }
        field(4; glacc; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5; amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Description; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(9; programcode; code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(10; directorate; code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(11; projectfilter; code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(12; budgetoutput; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(13; auditentities; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(14; funding; code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(15; fundcode; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(16; newglacc; Code[30])
        {
            DataClassification = ToBeClassified;
            trigger OnLookup()
            var
                line: Record BudgetLines;
            begin
                line.Reset();
                line.SetRange("Budget name", rec.BudgetName);
                if line.FindFirst() then
                    if page.RunModal(page::oagbudgetsubform, line) = Action::LookupOK then
                        rec.glacc := line.code;
            end;
        }
        field(17; reallocated; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(18; auditsegment; code[30])
        {

        }
        field(19; budgetcategory; Code[30])
        {

        }
        field(20; "Audit Type"; Code[20])
        {
        }
        field(21; "DimSetId"; Integer)
        {

        }
        field(22; sd1; code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1), Blocked = filter(false));
        }
        field(23; sd2; code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2), Blocked = filter(false));
        }
        field(24; sd3; code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3), Blocked = filter(false));
        }
        field(25; sd4; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4), Blocked = filter(false));
        }
        field(26; sd5; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5), Blocked = filter(false));
        }
        field(27; sd6; code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(6), Blocked = filter(false));
        }
        field(28; sd7; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(7), Blocked = filter(false));
        }
        field(29; sd8; code[30])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(8), Blocked = filter(false));
        }
        field(30; sd9; Code[30])
        {
            trigger OnValidate()
            var
                genled: Record "General Ledger Setup";
                dim: Record "Dimension Value";
            begin
                genled.get();
                dim.Get(genled."Shortcut Dimension 9", sd9);
            end;
        }
        field(31; sd10; Code[20])
        {
            trigger OnValidate()
            var
                genled: Record "General Ledger Setup";
                dim: Record "Dimension Value";
            begin
                genled.get();
                dim.Get(genled."Shortcut Dimension 9", sd9);
            end;
        }
    }
    keys
    {
        key(key1; "Entry No.")
        {
            Clustered = true;
        }
    }
    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        IsHandled: Boolean;
    begin
        DimMgt.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, rec.DimSetId);
    end;

    var
        DimMgt: Codeunit DimensionManagement;
}