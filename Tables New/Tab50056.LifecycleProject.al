table 50056 "Lifecycle Project"
{
    Caption = 'Lifecycle Project';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Project No"; code[20])
        {
            // Caption = '';
            DataClassification = ToBeClassified;
            // trigger OnValidate()
            // begin
            //     if "Project No" <> xRec."Project No" then begin
            //         inventorysetup.Get();
            //         NoSeriesMgt.TestManual(inventorysetup."Project Concept Nos");
            //         "No. Series" := '';
            //     end;
            // end;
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
        // field(50004; "Prepared By"; Code[20])
        // {
        //     Caption = 'Prepared By';
        //     DataClassification = ToBeClassified;
        //     TableRelation = "User Setup"."User ID";
        // }
        // field(50025; "Project No"; code[20])
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(50026; "Project Description"; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50027; "line no"; integer)
        {
            DataClassification = ToBeClassified;
        }

    }
    keys
    {
        key(PK; "Document No", "line no")
        {
            Clustered = true;
        }
    }
}
