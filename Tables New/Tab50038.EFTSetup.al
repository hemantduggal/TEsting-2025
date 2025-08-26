table 50038 "EFT Setup"
{
    Caption = 'EFT Setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Start Date';
        }
        field(2; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'End Date';
        }
        field(3; "BOU Public Key"; Text[2000])
        {
            DataClassification = ToBeClassified;
            Caption = 'BOU Public Key';
            trigger OnValidate()
            begin
                validation(Rec);
            end;
        }
        field(4; "BOU Private Key"; Text[2000])
        {
            DataClassification = ToBeClassified;
            Caption = 'BOU Private Key';
            trigger OnValidate()
            begin
                validation(Rec);
            end;
        }
        field(5; "OAG Public Key"; Text[2000])
        {
            DataClassification = ToBeClassified;
            Caption = 'OAG Public Key';
            trigger OnValidate()
            begin
                validation(Rec);
            end;
        }
        field(6; "OAG Private Key"; Text[2000])
        {
            DataClassification = ToBeClassified;
            Caption = 'OAG Private Key';
            trigger OnValidate()
            begin
                validation(Rec);
            end;
        }
        field(7; Submit; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Submit';
        }
        field(8; PK; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "tableID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "attchType"; code[20])
        {

        }
        field(11; "E-Mail"; Text[100])
        {
            DataClassification = ToBeClassified;
        }

        field(14; "EFT No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;
        }

        field(18; "Int No Series"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;

        }
        field(19; "EXT No Series"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".code;

        }
        field(20; "STAGing Server OUTPUT"; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Staging Server Path"; text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Archive Server Path"; text[500])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; PK)
        {
            Clustered = true;
        }
    }
    procedure validation(var RecVar: Record "EFT Setup")
    var
        eft: Record "EFT Setup";
        label: Label 'Same %1 Already Exists';
    begin

        if RecVar."BOU Private Key" <> '' then begin
            eft.Reset();
            eft.SetFilter("Start Date", '<>%1', RecVar."Start Date");
            eft.SetRange("BOU Private Key", RecVar."BOU Private Key");
            if eft.FindFirst() then
                Error(label, 'BOU Private Key');
        end;
        if RecVar."BOU Public Key" <> '' then begin
            eft.Reset();
            eft.SetFilter("Start Date", '<>%1', RecVar."Start Date");
            eft.SetRange("BOU Public Key", RecVar."BOU Public Key");
            if eft.FindFirst() then
                Error(label, 'BOU Public Key');
        end;
        if RecVar."OAG Private Key" <> '' then begin
            eft.Reset();
            eft.SetFilter("Start Date", '<>%1', RecVar."Start Date");
            eft.SetRange("OAG Private Key", RecVar."OAG Private Key");
            if eft.FindFirst() then
                Error(label, 'OAG Private Key');
        end;
        if RecVar."OAG Public Key" <> '' then begin
            eft.Reset();
            eft.SetFilter("Start Date", '<>%1', RecVar."Start Date");
            eft.SetRange("OAG Public Key", RecVar."OAG Public Key");
            if eft.FindFirst() then
                Error(label, 'OAG Public Key');
        end;
    end;
}
