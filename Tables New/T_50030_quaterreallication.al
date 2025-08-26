table 50030 reallocationquater
{
    DataClassification = ToBeClassified;
    Caption = 'Reallocation Journal quater';
    fields
    {
        field(1; "line No."; Integer)
        {
            DataClassification = ToBeClassified;
            // AutoIncrement = true;
        }
        field(2; BudgetName; Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "OAG Budget Header"."Budget Name";
            trigger OnValidate()
            var
                bud: Record "OAG Budget Header";

            begin
                bud.Reset();
                bud.SetRange("Budget Name", Rec.BudgetName);
                if bud.FindFirst() then begin
                    rec.BudgetStatus := bud.BudgetStatus;
                end;
            end;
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
        field(16; newglacc; code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(17; newquater; Option)
        {
            OptionMembers = ,Q1,Q2,Q3,Q4;
            DataClassification = ToBeClassified;
        }
        field(21; NewSd1; code[30])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,1';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1), Blocked = filter(false));
        }
        field(22; NewSd2; code[30])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,2';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2), Blocked = filter(false));
        }
        field(23; NewSd3; code[30])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,3';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3), Blocked = filter(false));
        }
        field(24; NewSd4; code[20])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,4';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4), Blocked = filter(false));
        }
        field(25; NewSd5; code[20])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,5';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5), Blocked = filter(false));
        }
        field(26; NewSd6; code[30])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,6';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(6), Blocked = filter(false));
        }
        field(27; NewSd7; code[20])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,7';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(7), Blocked = filter(false));
        }
        field(28; NewSd8; code[30])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,8';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(8), Blocked = filter(false));
        }
        field(29; NewSd9; Code[30])
        {
            DataClassification = ToBeClassified;
            //CaptionClass = '1,2,9';
            Caption = '09 AUDIT ENTITIES';
            TableRelation = "Dimension Value".code where("Dimension Code" = filter('09 AUDIT ENTITIES'));
            //TableRelation = "Dimension Value".Code where("Global Dimension No." = const(9), Blocked = filter(false));


        }
        field(30; NewSd10; code[20])
        {
            DataClassification = ToBeClassified;
            //CaptionClass = '1,2,10';
            Caption = 'AUDIT TYPES';
            TableRelation = "Dimension Value".code where("Dimension Code" = filter('10 AUDIT TYPES'));
        }
        field(31; OldSd1; code[30])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,1';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1), Blocked = filter(false));
        }
        field(32; OldSd2; code[30])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,2';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2), Blocked = filter(false));
        }
        field(33; OldSd3; code[30])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,3';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3), Blocked = filter(false));
        }
        field(34; OldSd4; code[20])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,4';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4), Blocked = filter(false));
        }
        field(35; OldSd5; code[20])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,5';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5), Blocked = filter(false));
        }
        field(36; OldSd6; code[30])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,6';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(6), Blocked = filter(false));
        }
        field(37; OldSd7; code[20])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,7';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(7), Blocked = filter(false));
        }
        field(38; OldSd8; code[30])
        {
            DataClassification = ToBeClassified;
            CaptionClass = '1,2,8';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(8), Blocked = filter(false));
        }
        field(39; OldSd9; Code[30])
        {
            DataClassification = ToBeClassified;
            // CaptionClass = '1,2,9';
            Caption = 'Audit Entity';
            TableRelation = "Dimension Value".code where("Dimension Code" = filter('09 AUDIT ENTITIES'));
            //TableRelation = "Dimension Value".Code where("Global Dimension No." = const(9), Blocked = filter(false));

            // trigger OnValidate()
            // var
            //     genled: Record "General Ledger Setup";
            //     dim: Record "Dimension Value";
            // begin
            //     genled.get();
            //     dim.Get(genled."Shortcut Dimension 9", OldSd9);
            // end;
        }
        field(40; OldSd10; code[20])
        {
            DataClassification = ToBeClassified;
            // CaptionClass = '1,2,10'
            Caption = 'AUDIT TYPES';
            TableRelation = "Dimension Value".code where("Dimension Code" = filter('10 AUDIT TYPES'));
            //TableRelation = "Dimension Value".Code where("Global Dimension No." = const(10), Blocked = filter(false));

        }
        field(41; "Approval Status"; Option)
        {
            OptionMembers = "",Open,"Pending for approval",Rejected,Approved;
            DataClassification = ToBeClassified;
        }
        field(42; "Batch Name"; code[20])
        {
            DataClassification = ToBeClassified;
            tablerelation = "Reallocation Batch";

        }
        field(50004; "Status"; Option)
        {
            // DataClassification = ToBeClassified;
            Editable = false;
            OptionMembers = Open,Released,"Pending For Approval",Approved;
            Caption = 'Status';
            FieldClass = FlowField;
            CalcFormula = lookup("Reallocation Batch".Status where(BatchName = field("Batch Name")));
        }
    }
    keys
    {
        key(key1; "line No.")
        {
            Clustered = true;
        }
    }
}