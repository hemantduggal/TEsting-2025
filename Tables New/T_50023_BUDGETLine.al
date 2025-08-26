table 50023 BudgetLines
{
    DataClassification = ToBeClassified;
    Caption = 'Budget Lines';

    fields
    {
        field(1; BudgetStatus; Option)
        {
            OptionMembers = "Approved Budget","Revised Budget";
            DataClassification = ToBeClassified;
        }
        field(2; "Budget name"; code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "OAG Budget Header"."Budget Name" WHERE(BudgetStatus = FIELD(BudgetStatus));
        }
        field(3; code; code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Name; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(5; annualbudget; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; supplementry; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; warrents; Decimal)
        {
        }
        field(8; year; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = Lookup("OAG Budget Header".FinancialYear where("Budget Name" = field("Budget name")));
        }
        field(9; encumb; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; payments; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; fundavailable; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; programe; code[30])
        {
            FieldClass = FlowField;
            CalcFormula = Lookup("OAG Budget Header".programcode where("Budget Name" = field("Budget name")));
        }
        field(13; directorate; code[30])
        {
            FieldClass = FlowField;
            CalcFormula = Lookup("OAG Budget Header".directorate where("Budget Name" = field("Budget name")));
        }
        field(14; revisedbudget; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Reallocated Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Filter"; text[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(key1; code, "Budget name")
        {
            Clustered = true;
        }
        key(key2; "Budget name", code)
        { }
    }
    var
        line: Record "Prod. Order Line";
}