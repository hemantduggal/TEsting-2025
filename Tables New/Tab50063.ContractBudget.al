table 50063 "Contract Budget"
{
    Caption = 'Contract Budget';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Job No"; code[20])
        {
            Caption = 'Job No';
            DataClassification = ToBeClassified;
        }
        field(2; "No."; code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[500])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(4; "Description 2"; Text[500])
        {
            Caption = 'Description 2';
            DataClassification = ToBeClassified;
        }
        field(5; "Budget Amount"; Decimal)
        {
            Caption = 'Budget Amount';
            DataClassification = ToBeClassified;
        }
        field(6; Total; Integer)
        {
            Caption = 'Total';
            DataClassification = ToBeClassified;
            // FieldClass = FlowField;
            // CalcFormula = sum("Contract Budget"."Budget Amount");
        }
        field(7; "Total  (LCY)"; Integer)
        {
            Caption = 'Total  (LCY)';
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            // CalcFormula = sum("Contract Budget"."Budget Amount");
        }
        field(8; "Currency Code"; Code[20])
        {
            // FieldClass = FlowField;
            // CalcFormula = lookup(Job."Currency Code") where;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "line no"; integer)
        {
            DataClassification = ToBeClassified;
        }


    }
    keys
    {
        key(PK; "Job No", "line no")
        {
            Clustered = true;
        }
    }
}
