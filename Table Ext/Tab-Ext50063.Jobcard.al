tableextension 50063 "Job card" extends job
{
    fields
    {
        modify("No.")
        {
            trigger OnAfterValidate()
            begin
                if "Project Concept No." <> xRec."Project Concept No." then begin
                    inventorysetup.Get();
                    NoSeriesMgt.TestManual(inventorysetup."Project Concept Nos");
                    "No. Series" := '';
                end;
            end;
        }
        field(50000; "Project Identification"; Boolean)
        {
            Caption = 'Project Identification';
            DataClassification = ToBeClassified;
        }
        field(50001; "Project Preparation"; Boolean)
        {
            Caption = 'Project Preparation';
            DataClassification = ToBeClassified;
        }
        field(50002; "Project Implementation"; Boolean)
        {
            Caption = 'Project Implementation';
            DataClassification = ToBeClassified;
        }
        field(50003; "Project Completion"; Boolean)
        {
            Caption = 'Project Completion';
            DataClassification = ToBeClassified;
        }
        field(50004; "Prepared By"; Code[20])
        {
            Caption = 'Prepared By';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50005; "Approved By"; Code[20])
        {
            Caption = 'Approved By';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50006; "Prepared(Month)"; Integer)
        {
            Caption = 'Prepared(Month)';
            DataClassification = ToBeClassified;
            // TableRelation = "Accounting Period";

            // trigger OnValidate()
            // var
            //     month: Integer;
            // begin
            //     rec."Prepared By" := Date2DMY("Prepared(Month)", 2);

            // end;


        }
        field(50007; "Prepared(Year)"; Integer)
        {
            Caption = 'Prepared(Year)';
            DataClassification = ToBeClassified;
            // TableRelation = "Accounting Period";


        }
        field(50008; "Donor (if applicable)"; Code[20])
        {
            Caption = 'Donor (if applicable)';
            DataClassification = ToBeClassified;
            TableRelation = "Doner Master"."Doner Code";
        }
        field(50009; "Trust Fund (if applicable)"; Code[20])
        {
            Caption = 'Trust Fund (if applicable)';
            DataClassification = ToBeClassified;
            TableRelation = "Doner Master"."Doner Code";
        }
        field(50010; "Project Concept No."; Code[20])
        {
            Caption = 'Project Concept No.';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Project Concept No." <> xRec."Project Concept No." then begin
                    inventorysetup.Get();
                    NoSeriesMgt.TestManual(inventorysetup."Project Concept Nos");
                    "No. Series" := '';
                end;
            end;

        }
        // field(50011; "Currency Codes"; Code[20])
        // {
        //     Caption = 'Currency Code';
        //     DataClassification = ToBeClassified;
        //     TableRelation = Currency.Code;
        // }
        field(50012; "Related Project Code"; Code[20])
        {
            Caption = 'Related Project Code';
            DataClassification = ToBeClassified;
            TableRelation = Job."No.";
        }
        // field(50013; NStatus; Option)
        // {
        //     Caption = 'Status';
        //     DataClassification = ToBeClassified;
        //     OptionMembers = Open,Approved,"Project Created";
        // }
        field(50014; "Converted to Project Code"; Boolean)
        {
            Caption = 'Converted to Project Code';
            // DataClassification = ToBeClassified;
            // FieldClass = FlowField;
            // CalcFormula =where ()
        }
        field(50015; "Contributes to  OAG Strategic Goal"; Code[20])
        {
            Caption = 'Contributes to  OAG Strategic Goal';
            DataClassification = ToBeClassified;
        }
        field(50016; "Lead Department"; Code[20])
        {
            Caption = 'Lead Department';
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),
                                                          Blocked = CONST(false));
            // Editable = false;
            // FieldClass = FlowField;
            // CalcFormula = lookup("Dimension Set Entry"."Dimension Value Code" where("Global Dimension No." = const(3)));

        }
        field(50017; "Other concerned Department(s)"; Code[20])
        {
            Caption = 'Other concerned Department(s)';
            // DataClassification = ToBeClassified;
            // FieldClass = FlowField;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),
                                                          Blocked = CONST(false));
        }
        field(50018; "Project Manager - if already identified"; Code[20])
        {
            Caption = 'Project Manager - if already identified';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50019; "Project Executive - if already identified"; Code[20])
        {
            Caption = 'Project Executive - if already identified';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        // field(50020; Total; Integer)
        // {
        //     Caption = 'Total';
        //     // DataClassification = ToBeClassified;
        //     FieldClass = FlowField;
        //     // CalcFormula =where()s
        // }
        // field(50021; "Total  (LCY)"; Integer)
        // {
        //     Caption = 'Total  (LCY)';
        //     // DataClassification = ToBeClassified;
        //     FieldClass = FlowField;
        // }
        field(50022; "Vendor Code"; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";
            trigger OnValidate()
            var
                vend: record Vendor;
            begin
                if vend.get(rec."Vendor Code") then
                    rec."vendor Description" := vend.Name;

            end;
        }
        field(50023; "Vendor Description"; text[100])
        {
            DataClassification = ToBeClassified;

        }
        // field(50024; "No. Series"; Code[20])
        // {
        //     Caption = 'No. Series';
        //     Editable = false;
        //     TableRelation = "No. Series";
        // }
        field(50025; "Project No"; code[20])
        {
            DataClassification = ToBeClassified;
            // FieldClass = FlowField;
            // CalcFormula= lookup 
        }
        field(50026; "Project Description"; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50027; "Trust Fund Code"; Code[20])
        {
            Caption = 'Trust Fund Code';
            DataClassification = ToBeClassified;
        }
        field(50028; "Total Project Budget"; Decimal)
        {
            Caption = 'Total Project Budget';
            DataClassification = ToBeClassified;
        }
        field(50029; "Funds allocated to Department/Office"; Decimal)
        {
            Caption = 'Funds allocated to Department/Office';
            DataClassification = ToBeClassified;
        }
        field(50030; "Sub-project number and title (if applicable)"; Code[20])
        {
            Caption = 'Sub-project number and title (if applicable)';
            DataClassification = ToBeClassified;
        }
        field(50031; "Implementation period"; Code[20])
        {
            Caption = 'Implementation period';
            DataClassification = ToBeClassified;

        }
        field(50032; "Region/Country"; Code[20])
        {
            Caption = 'Region/Country';
            DataClassification = ToBeClassified;

        }
        field(50033; "Donor(s)"; Code[20])
        {
            Caption = 'Donor(s)';
            DataClassification = ToBeClassified;
        }
        field(50034; "Project Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "","Audit",IT,Others;
        }
        field(50035; "Preparatory work"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50036; "Project Performance tracker"; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50037; "Risks/ Issues"; code[50])
        {
            DataClassification = ToBeClassified;
            // TableRelation=
        }
        field(50038; " Project review schedules"; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50039; "Project plan"; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50049; "Contract Code"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50050; "Contract Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50040; "Reference Number"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50041; "Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50042; "Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "",Annual,"One-Time";
        }
        field(50043; "Start Date"; date)
        {
            DataClassification = ToBeClassified;
        }
        field(50044; "End Date"; date)
        {
            DataClassification = ToBeClassified;
        }
        field(50055; "Project Code"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50046; "Deliverables"; text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(50047; "Milestones"; text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(50048; "Associated Tasks"; text[300])
        {
            DataClassification = ToBeClassified;
        }
        modify("Person Responsible")
        {
            TableRelation = "User Setup"."User ID";//vishal 05082025
        }


    }
    trigger OnAfterInsert()
    var
    begin
        if "Project Concept No." = '' then begin
            inventorysetup.Get();
            inventorysetup.TestField("Project Concept Nos");
            NoSeriesMgt.InitSeries(inventorysetup."Project Concept Nos", xRec."No. Series", 0D, "Project Concept No.", "No. Series");
        end;
    end;

    var
        inventorysetup: Record "Jobs Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
