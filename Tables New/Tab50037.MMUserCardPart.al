table 50037 "MM User CardPart"
{
    Caption = 'MM User CardPart';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; PK; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Pending Store Requisitions"; Integer)
        {
            Caption = 'Pending Store Requisitions';
            FieldClass = FlowField;
            CalcFormula = count("Requisition Header" where(Status = FILTER("Pending for Approval"), "Requested User ID" = field("User Id")));
        }
        field(3; "Pending Purchase Orders"; Integer)
        {
            Caption = 'Pending Purchase Orders';
            FieldClass = FlowField;
            CalcFormula = count("Purchase Header" where(Status = FILTER("Pending Approval")));
        }
        field(4; "Pending Vendor"; Integer)
        {
            Caption = 'Pending Vendor';
            FieldClass = FlowField;
            CalcFormula = count(Vendor where(Status = filter("pending for approval")));
        }
        // field(5; "Pending Items"; Integer)
        // {
        //     Caption = 'Pending Items';
        //     FieldClass = FlowField;
        //     CalcFormula = count(Item where(Status = filter("Pending for Approval")));
        // }
        field(6; "Request to Approve"; Integer)
        {
            Caption = 'Request to Approve';
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry" where("Approver ID" = field("User Id"), Status = filter(Open)));
        }
        field(7; "Requistion to Approve"; Integer)
        {
            Caption = 'Requistion to Approve';
            FieldClass = FlowField;
            CalcFormula = count("Approval Entry requistion" where("Approver ID 1" = field("User Id"), Status = filter('OPEN' | '2nd Approval Pending' | '3rd Approval Pending')));
        }
        field(8; "User Id"; code[64])
        {
            FieldClass = FlowField;
            CalcFormula = Lookup(Session."User ID" WHERE("My Session" = filter(true)));
        }
        field(9; "Pending Catering Requistions"; Integer)
        {
            Caption = 'Pending Catering Requistions';
            FieldClass = FlowField;
            CalcFormula = count("Catering Header" where(Status = FILTER("Pending for Approval"), user = field("User Id")));
        }
        field(10; Notifications; Integer)
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            Description = 'Lomesh_0.1';
            CalcFormula = Count(Notifications where("User ID" = field("User Id")));
        }
    }
    keys
    {
        key(PK1; PK)
        {
            Clustered = true;
        }
    }
}
