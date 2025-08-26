table 50043 PaymentJournalBuffer
{
    DataClassification = ToBeClassified;
    // Caption = 'Reallocation Journal quater';
    fields
    {
        field(1; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            DataClassification = ToBeClassified;
        }
        field(2; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            DataClassification = ToBeClassified;
        }
        field(3; "Document No."; Code[20])
        {

            DataClassification = ToBeClassified;
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(5; "Dimension Set ID"; Integer)
        {
            DataClassification = ToBeClassified;

        }
    }
    keys
    {
        key(Key1; "Journal Template Name", "Journal Batch Name", "Line No.")
        {
            Clustered = true;
        }

        key(Key2; "Dimension Set ID")
        { }
    }
}