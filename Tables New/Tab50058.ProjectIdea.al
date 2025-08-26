table 50058 "Project Idea"
{
    Caption = 'Project Idea';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Project No"; Code[20])
        {
            Caption = 'Project No';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Project No" <> xRec."Project No" then begin
                    inventorysetup.Get();
                    NoSeriesMgt.TestManual(inventorysetup."Project Concept Nos");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Project Name"; Text[100])
        {
            Caption = 'Project Name';
            DataClassification = ToBeClassified;
        }
        field(3; "Project Type"; Option)
        {
            Caption = 'Project Type';
            DataClassification = ToBeClassified;
            OptionMembers = "",Audit,IT,Others,Construction;
        }
        field(4; "Project Description"; Text[100])
        {
            Caption = 'Project Description';
            DataClassification = ToBeClassified;
        }
        field(5; Department; Code[20])
        {
            Caption = 'Department';
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),
                                                          Blocked = CONST(false));

        }
        field(6; "Possible Sponser"; Code[20])
        {
            Caption = 'Possible Sponser';
            DataClassification = ToBeClassified;
        }
        field(7; "Identified By"; Code[20])
        {
            Caption = 'Identified By';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(8; "Project location"; Code[20])
        {
            Caption = 'Project location';
            DataClassification = ToBeClassified;
            TableRelation = Location.Code;
        }
        field(9; "Project Objective"; Text[500])
        {
            Caption = 'Project Objective';
            DataClassification = ToBeClassified;
        }
        field(10; Status; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = "",Open,Release,"Pending for approval",Rejected;
        }
        field(11; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(12; Rationale; text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(13; Relevance; text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(14; Feasibility; Option)
        {
            OptionMembers = "",Yes,No;
            DataClassification = ToBeClassified;
        }
        field(15; "Feasibility Remarks"; text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Risk/issues"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(17; Issues; text[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Project No")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
    begin
        if "Project No" = '' then begin
            inventorysetup.Get();
            inventorysetup.TestField("Project Concept Nos");
            NoSeriesMgt.InitSeries(inventorysetup."Project Concept Nos", xRec."No. Series", 0D, "project no", "No. Series");
        end;
    end;

    var
        inventorysetup: Record "Jobs Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
