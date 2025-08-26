tableextension 50089 itemjnlline extends "Item Journal Line"
{
    fields
    {
        field(50000; "Document Narration"; text[500])
        {
            DataClassification = ToBeClassified;
        }
        // Add changes to table fields here
    }

    keys
    {
        // Add changes to keys herea
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}