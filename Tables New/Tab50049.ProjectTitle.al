table 50049 "Project Title"
{
    Caption = 'Project Title';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No"; integer)
        {
            DataClassification = ToBeClassified;
        }

        field(2; "Trust Fund Code"; Code[20])
        {
            Caption = 'Trust Fund Code';
            DataClassification = ToBeClassified;
        }
        field(3; "Total Project Budget"; Decimal)
        {
            Caption = 'Total Project Budget';
            DataClassification = ToBeClassified;
        }
        field(4; "Funds allocated to Department/Office"; Decimal)
        {
            Caption = 'Funds allocated to Department/Office';
            DataClassification = ToBeClassified;
        }
        field(5; "Sub-project number and title (if applicable)"; Code[20])
        {
            Caption = 'Sub-project number and title (if applicable)';
            DataClassification = ToBeClassified;
        }
        field(6; "Implementation period"; Code[20])
        {
            Caption = 'Implementation period';
            DataClassification = ToBeClassified;

        }
        field(7; "Region/Country"; Code[20])
        {
            Caption = 'Region/Country';
            DataClassification = ToBeClassified;
        }
        field(8; "Donor(s)"; Code[20])
        {
            Caption = 'Donor(s)';
            DataClassification = ToBeClassified;
        }
        field(9; "line no"; integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Entry No", "line no")
        {
            Clustered = true;
        }
    }
}
