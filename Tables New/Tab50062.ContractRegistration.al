table 50062 "Contract Registration"
{
    Caption = 'Contract Registration';
    DataClassification = ToBeClassified;

    fields
    {
        field(50000; "Contract Identification"; Boolean)
        {
            Caption = 'Contract Identification';
            DataClassification = ToBeClassified;
        }
        field(50001; "Contract Preparation"; Boolean)
        {
            Caption = 'Contract Preparation';
            DataClassification = ToBeClassified;
        }
        field(50002; "Contract Implementation"; Boolean)
        {
            Caption = 'Contract Implementation';
            DataClassification = ToBeClassified;
        }
        field(50003; "Contract Completion"; Boolean)
        {
            Caption = 'Contract Completion';
            DataClassification = ToBeClassified;
        }
        // field(50004; "Prepared By"; Code[20])
        // {
        //     Caption = 'Prepared By';
        //     DataClassification = ToBeClassified;
        //     TableRelation = "User Setup"."User ID";
        // }
        // field(50025; "Contract Code"; code[20])
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(50026; "Contract Description"; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "Contract Code"; code[20])
        {
            Caption = 'Contract Code';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Contract Code" <> xRec."Contract Code" then begin
                    inventorysetup.Get();
                    NoSeriesMgt.TestManual(inventorysetup."Contract Concept Nos");
                    "No. Series" := '';
                end;
            end;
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
        // field(50010; "Contract Concept No."; Code[20])
        // {
        //     Caption = 'Contract Concept No.';
        //     DataClassification = ToBeClassified;
        //     trigger OnValidate()
        //     begin
        //         if "Contract Concept No." <> xRec."Contract Concept No." then begin
        //             inventorysetup.Get();
        //             NoSeriesMgt.TestManual(inventorysetup."Contract Concept Nos");
        //             "No. Series" := '';
        //         end;
        //     end;

        // }
        field(50011; "Currency Codes"; Code[20])
        {
            Caption = 'Currency Code';
            DataClassification = ToBeClassified;
            TableRelation = Currency.Code;
        }
        field(50012; "Related Contract Code"; Code[20])
        {
            Caption = 'Related Contract Code';
            DataClassification = ToBeClassified;
            TableRelation = Job."No.";
        }
        field(50013; Status; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = Open,Approved,"Contract Created","Pending Approval";
        }
        field(50014; "Converted to Contract Code"; Boolean)
        {
            Caption = 'Converted to Contract Code';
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
        field(50018; "Contract Manager - if already identified"; Code[20])
        {
            Caption = 'Contract Manager - if already identified';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50019; "Contract Executive - if already identified"; Code[20])
        {
            Caption = 'Contract Executive - if already identified';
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
        field(50024; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(50027; "Trust Fund Code"; Code[20])
        {
            Caption = 'Trust Fund Code';
            DataClassification = ToBeClassified;
        }
        field(50028; "Total Contract Budget"; Decimal)
        {
            Caption = 'Total Contract Budget';
            DataClassification = ToBeClassified;
        }
        field(50029; "Funds allocated to Department/Office"; Decimal)
        {
            Caption = 'Funds allocated to Department/Office';
            DataClassification = ToBeClassified;
        }
        field(50030; "Sub-Contract number and title (if applicable)"; Code[20])
        {
            Caption = 'Sub-Contract number and title (if applicable)';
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
        field(50034; "Contract Justification"; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50035; "Contract Arrangement"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50036; "Sustainability Mechanisms"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50037; "Recruitment Requirements"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50038; "Procurement Requirements"; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50039; "Contract Name"; Text[100])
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
        // field(50055; "Contract Code"; code[20])
        // {
        //     DataClassification = ToBeClassified;
        // }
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


    }
    keys
    {
        key(PK; "Contract Code")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
    begin
        if "Contract Code" = '' then begin
            inventorysetup.Get();
            inventorysetup.TestField("Contract Concept Nos");
            NoSeriesMgt.InitSeries(inventorysetup."Contract Concept Nos", xRec."No. Series", 0D, "Contract Code", "No. Series");
        end;
    end;

    var
        inventorysetup: Record "Jobs Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
