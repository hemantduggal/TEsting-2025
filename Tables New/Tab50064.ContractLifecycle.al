table 50064 " Contract Lifecycle Contract"
{
    Caption = 'Contract Lifecycle Contract';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Contract No"; code[20])
        {
            // Caption = '';
            DataClassification = ToBeClassified;
            // trigger OnValidate()
            // begin
            //     if "Contract No" <> xRec."Contract No" then begin
            //         inventorysetup.Get();
            //         NoSeriesMgt.TestManual(inventorysetup."Contract Concept Nos");
            //         "No. Series" := '';
            //     end;
            // end;
        }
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
        // field(50025; "Contract No"; code[20])
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(50026; "Contract Description"; text[200])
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
