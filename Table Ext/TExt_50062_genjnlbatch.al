Tableextension 50062 genjnlbatch extends "Gen. Journal Batch"

{
    fields
    {
        field(50000; "Status"; Option)
        {
            OptionMembers = Open,Approved,Rejected,"Pending For Approval";
            DataClassification = ToBeClassified;
            // FieldClass = FlowField;
            Description = 'Lomesh_0.1';
        }
        field(50001; "Fleet Payment"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "BOU Transaction Type"; option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ","INT","EXT","Pay",Cash;
        }
    }
}