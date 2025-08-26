tableextension 50038 PurInvLineExt extends "Purch. Inv. Line"
{
    fields
    {
        field(50012; "WHT Business Posting Group"; Code[20])
        {
            Caption = 'WHT Business Posting Group';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
            TableRelation = "WHT Business Posting Group";
        }
        field(50013; "WHT Product Posting Group"; Code[20])
        {
            Caption = 'WHT Product Posting Group';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
            TableRelation = "WHT Product Posting Group";
        }
        field(50014; "WHT Absorb Base"; Decimal)
        {
            Caption = 'WHT Absorb Base';
            DataClassification = ToBeClassified;
            Description = 'PRU_RPG WHT_0.1';
        }
        field(50015; "Budgeted GL"; code[40])
        {
            DataClassification = ToBeClassified;
        }
        field(50020; postingaccountno; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50021; "vend entry no"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Vendor Ledger Entry"."Entry No." where("Document No." = field("Document No.")));
        }
        field(50022; "Rem. Amt."; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = Sum("Detailed Vendor Ledg. Entry".Amount WHERE("Vendor Ledger Entry No." = FIELD("vend entry no")));
        }
        field(50016; "Shortcut dimension 9"; code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Dimension Value".code where("Dimension Code" = field(SD9));
        }
        field(50017; "Shortcut dimension 10"; code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Dimension Value".code where("Dimension Code" = field(SD10));
        }
        field(50024; "WHT Amount"; Decimal)
        {
        }
        field(50025; "Amount Incl. WHT"; Decimal)
        {

        }
        field(50026; "WHT Paid"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("WHT Entry" where("Document No." = field("Document No."), Closed = filter(true)));
        }
        field(50028; "Task No"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Job Task"."Job Task No.";
        }
        field(50029; "Project No"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Job Task"."Job No.";
        }
        field(50030; "Subject of Procurement"; text[500])
        {
            DataClassification = ToBeClassified;
            // Caption = 'Subject of Procurement';
            caption = 'Document Narration';
            //h.d batch1
        }
    }
}