tableextension 50026 fareclassjournal extends "FA Reclass. Journal Line"
{
    fields
    {
        field(50000; "Status"; Option)
        {
            // DataClassification = ToBeClassified;
            Editable = false;
            OptionMembers = Open,Approved,Rejected,"Pending For Approval";
            Caption = 'Status';
            FieldClass = FlowField;
            CalcFormula = lookup("FA Reclass. Journal Batch".Status where("Journal Template Name" = field("Journal Template Name"),
                                                Name = field("Journal Batch Name")));
        }
    }
}
