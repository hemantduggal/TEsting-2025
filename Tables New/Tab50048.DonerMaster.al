table 50048 "Doner Master"
{
    Caption = 'Doner Master';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Doner Code"; Code[10])
        {
            Caption = 'Doner Code';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if "Doner Code" <> xRec."Doner Code" then begin
                    inventorysetup.Get();
                    NoSeriesMgt.TestManual(inventorysetup."Doner Code Nos");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Doner Name"; Text[100])
        {
            Caption = 'Doner Name';
            DataClassification = ToBeClassified;
        }
        field(3; "Doner's Project Description"; Text[400])
        {
            Caption = 'Doner''s Project Description';
            DataClassification = ToBeClassified;
        }
        field(4; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = ToBeClassified;
        }
        field(5; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }

    }
    keys
    {
        key(PK; "Doner Code")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
    begin
        if "Doner Code" = '' then begin
            inventorysetup.Get();
            inventorysetup.TestField("Doner Code Nos");
            NoSeriesMgt.InitSeries(inventorysetup."Doner Code Nos", xRec."No. Series", 0D, "Doner Code", "No. Series");
        end;
    end;

    var
        inventorysetup: Record "Jobs Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
