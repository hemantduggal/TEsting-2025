table 50091 AnnualBudgetQuater
{
    DataClassification = ToBeClassified;
    Caption = 'AnnualBudget Quater';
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
        field(5; Is_Supplementry; Option)
        {
            OptionMembers = ,Y,N;
            DataClassification = ToBeClassified;
        }
        field(6; Quater; Option)
        {
            OptionMembers = ,Q1,Q2,Q3,Q4;
            DataClassification = ToBeClassified;
        }
        field(7; amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; Description; text[100])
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
        field(15; budget5; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(16; isreallocated; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(17; auditsegment; code[30])
        {

        }
        field(18; budgetcategory; Code[30])
        {

        }
        field(19; "Audit Type"; code[20])
        {

        }
        field(20; DimSetId; Integer)
        {

        }
        field(21; sd1; code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1), Blocked = filter(false));
        }
        field(22; sd2; code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2), Blocked = filter(false));
        }
        field(23; sd3; code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3), Blocked = filter(false));
        }
        field(24; sd4; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4), Blocked = filter(false));
        }
        field(25; sd5; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5), Blocked = filter(false));
        }
        field(26; sd6; code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(6), Blocked = filter(false));
        }
        field(27; sd7; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(7), Blocked = filter(false));
        }
        field(28; sd8; code[30])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(8), Blocked = filter(false));
        }
        field(29; sd9; Code[30])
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
        field(30; sd10; code[20])
        {
            trigger OnValidate()
            var
                genled: Record "General Ledger Setup";
                dim: Record "Dimension Value";
            begin
                genled.get();
                dim.Get(genled."Shortcut Dimension 10", sd10);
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