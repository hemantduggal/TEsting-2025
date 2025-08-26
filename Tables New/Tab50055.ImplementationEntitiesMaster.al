table 50055 "Implementation Entities Master"
{
    Caption = 'Implementation Entities Master';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Project code"; Code[20])
        {
            Caption = 'Project code';
            DataClassification = ToBeClassified;
        }
        field(2; "Vendor Code"; Code[20])
        {
            Caption = 'Vendor Code';
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";
            trigger OnValidate()
            var
                vend: record Vendor;
            begin
                if "Vendor Code" <> '' then begin
                    if vend.get(vend."No.") then;
                    rec."Vendor Name" := vend.Name;
                    rec.Modify();
                end;
                if rec."Vendor Code" <> xRec."Vendor Code" then begin
                    if vend.get(vend."No.") then;
                    rec."Vendor Name" := vend.Name;
                    rec.Modify();
                end;

            end;
        }
        field(3; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(4; "lineno"; integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Project code")
        {
            Clustered = true;
        }
    }
}
