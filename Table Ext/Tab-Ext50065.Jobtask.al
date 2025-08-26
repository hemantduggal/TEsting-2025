tableextension 50065 "Job task " extends "Job Task"
{
    fields
    {
        field(50000; "Send to PO"; Boolean)
        {
            Caption = 'Send to PO';
            DataClassification = ToBeClassified;
        }
        field(50001; "Cmpleted PO"; Boolean)
        {
            Caption = 'Cmpleted PO';
            DataClassification = ToBeClassified;
        }
        field(50002; "Project Evaluation"; text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Task extended closure Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Task completed"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}
